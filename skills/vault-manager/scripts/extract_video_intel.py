#!/usr/bin/env python3
"""3-tier video intelligence extractor for agent-vault:
  Tier 1: Zero-download yt-dlp metadata, links, and existing en/hi captions.
  Tier 2: Multilingual audio transcription via faster-whisper (hi/en/mixed).
  Tier 3: Scene-change keyframe OCR via OpenCV + rapidocr-onnxruntime.
"""

from __future__ import annotations

import argparse
import io
import json
import os
import re
import sys
import tempfile
from difflib import SequenceMatcher
from pathlib import Path

os.environ.setdefault("HF_HUB_DISABLE_SYMLINKS_WARNING", "1")


def is_url(value: str) -> bool:
    return bool(re.match(r"^https?://", value.strip(), re.IGNORECASE))


def format_timestamp(seconds: float) -> str:
    mins, secs = divmod(max(0, int(seconds)), 60)
    hours, mins = divmod(mins, 60)
    return f"{hours:02d}:{mins:02d}:{secs:02d}" if hours else f"{mins:02d}:{secs:02d}"


def extract_urls(text: str) -> list[str]:
    if not text:
        return []
    found = re.findall(r"https?://[^\s\)\]>\"']+", text)
    deduped: list[str] = []
    for url in found:
        cleaned = url.rstrip(".,;:")
        if cleaned not in deduped:
            deduped.append(cleaned)
    return deduped


def similar(a: str, b: str, threshold: float = 0.85) -> bool:
    return SequenceMatcher(None, a.lower(), b.lower()).ratio() >= threshold


def parse_subtitle_file(sub_path: Path) -> str:
    raw = sub_path.read_text(encoding="utf-8", errors="replace")
    lines: list[str] = []
    for raw_line in raw.splitlines():
        line = raw_line.strip()
        if not line or line.startswith(("WEBVTT", "Kind:", "Language:", "NOTE")):
            continue
        if re.match(r"^\d+$", line) or "-->" in line:
            continue
        cleaned = re.sub(r"<[^>]+>", "", line).strip()
        if not cleaned:
            continue
        if lines and similar(cleaned, lines[-1], threshold=0.92):
            continue
        lines.append(cleaned)
    return "\n".join(lines)


def fetch_tier1_metadata_and_captions(url: str, tmp_dir: Path) -> dict:
    import yt_dlp

    meta_opts = {
        "skip_download": True,
        "quiet": True,
        "no_warnings": True,
        "noplaylist": True,
    }
    with yt_dlp.YoutubeDL(meta_opts) as ydl:
        info = ydl.extract_info(url, download=False) or {}

    sub_opts = {
        "skip_download": True,
        "writesubtitles": True,
        "writeautomaticsub": True,
        "subtitleslangs": ["en.*", "hi.*"],
        "subtitlesformat": "vtt/srt/best",
        "outtmpl": str(tmp_dir / "meta.%(ext)s"),
        "quiet": True,
        "no_warnings": True,
        "ignoreerrors": True,
        "noplaylist": True,
    }
    try:
        with yt_dlp.YoutubeDL(sub_opts) as ydl:
            ydl.extract_info(url, download=True)
    except Exception:
        # Subtitle endpoints (e.g., YouTube timedtext HTTP 429) can fail;
        # fall through cleanly to Tier 2 (Whisper) + Tier 3 (OCR).
        pass

    description = info.get("description") or ""
    sub_files = sorted(
        list(tmp_dir.glob("meta*.vtt")) + list(tmp_dir.glob("meta*.srt"))
    )

    caption_lang = None
    caption_text = ""
    for sub in sub_files:
        parsed = parse_subtitle_file(sub)
        if len(parsed) >= 30:
            # Prefer English or Hindi if multiple subtitle files exist
            parts = sub.stem.split(".")
            lang = parts[-1] if len(parts) > 1 else "unknown"
            caption_lang = lang
            caption_text = parsed
            if lang.startswith("en"):
                break

    return {
        "title": info.get("title") or "Untitled",
        "uploader": info.get("uploader") or info.get("channel") or "Unknown",
        "duration_sec": info.get("duration") or 0,
        "description": description.strip(),
        "links": extract_urls(description),
        "caption_lang": caption_lang,
        "caption_text": caption_text,
    }


def download_lowres_media(url: str, tmp_dir: Path) -> Path:
    import yt_dlp

    ydl_opts = {
        "format": "b[height<=720][ext=mp4]/b[height<=720]/bv*[height<=720]+ba/b",
        "outtmpl": str(tmp_dir / "media.%(ext)s"),
        "quiet": True,
        "no_warnings": True,
        "noplaylist": True,
        "merge_output_format": "mp4",
    }
    with yt_dlp.YoutubeDL(ydl_opts) as ydl:
        ydl.download([url])

    files = [p for p in sorted(tmp_dir.glob("media.*")) if p.suffix.lower() not in {".vtt", ".srt", ".part"}]
    if not files:
        raise RuntimeError(f"yt-dlp completed but no media file found in {tmp_dir}")
    return files[0]


def decode_audio_16k(video_path: Path):
    import av
    import numpy as np

    resampler = av.audio.resampler.AudioResampler(format="s16", layout="mono", rate=16000)
    raw = io.BytesIO()
    with av.open(str(video_path), mode="r") as container:
        if not container.streams.audio:
            return np.zeros(0, dtype=np.float32)
        for frame in container.decode(audio=0):
            frame.pts = None
            for resampled in resampler.resample(frame):
                raw.write(resampled.to_ndarray().tobytes())
        for resampled in resampler.resample(None):
            raw.write(resampled.to_ndarray().tobytes())

    if raw.tell() == 0:
        return np.zeros(0, dtype=np.float32)
    return np.frombuffer(raw.getbuffer(), dtype=np.int16).astype(np.float32) / 32768.0


def transcribe_audio_whisper(video_path: Path, model_size: str = "small") -> tuple[str, float, list[dict]]:
    from faster_whisper import WhisperModel

    audio = decode_audio_16k(video_path)
    if audio.size == 0:
        return "none", 0.0, []

    model = WhisperModel(model_size, device="cpu", compute_type="int8")
    segments_iter, info = model.transcribe(
        audio,
        beam_size=5,
        vad_filter=True,
    )
    segments = []
    for seg in segments_iter:
        text = seg.text.strip()
        if text:
            segments.append(
                {
                    "timestamp": format_timestamp(seg.start),
                    "start": round(seg.start, 2),
                    "end": round(seg.end, 2),
                    "text": text,
                }
            )
    lang = info.language or "unknown"
    prob = round(float(info.language_probability or 0.0), 3)
    return lang, prob, segments


def extract_scene_ocr(
    video_path: Path,
    interval_sec: float = 1.5,
    max_frames: int = 120,
    scene_threshold: float = 3.5,
    min_confidence: float = 0.55,
) -> list[dict]:
    import cv2
    from rapidocr_onnxruntime import RapidOCR

    cap = cv2.VideoCapture(str(video_path))
    if not cap.isOpened():
        raise RuntimeError(f"Failed to open video: {video_path}")

    fps = cap.get(cv2.CAP_PROP_FPS) or 30.0
    step_frames = max(1, int(round(fps * interval_sec)))
    ocr = RapidOCR()

    entries: list[dict] = []
    seen_recent: list[str] = []
    prev_thumb = None
    frame_idx = 0
    sampled = 0

    try:
        while sampled < max_frames:
            cap.set(cv2.CAP_PROP_POS_FRAMES, frame_idx)
            ok, frame = cap.read()
            if not ok or frame is None:
                break

            gray = cv2.cvtColor(frame, cv2.COLOR_BGR2GRAY)
            thumb = cv2.resize(gray, (96, 54), interpolation=cv2.INTER_AREA)
            is_scene_change = prev_thumb is None or float(cv2.absdiff(prev_thumb, thumb).mean()) >= scene_threshold
            sampled += 1
            timestamp_sec = frame_idx / fps
            frame_idx += step_frames

            if not is_scene_change:
                continue
            prev_thumb = thumb

            result, _ = ocr(frame)
            lines: list[str] = []
            if result:
                for item in result:
                    if len(item) < 3:
                        continue
                    text, score = str(item[1]).strip(), float(item[2])
                    if score < min_confidence or len(text) < 2:
                        continue
                    if any(similar(text, prev) for prev in seen_recent[-20:]):
                        continue
                    lines.append(text)
                    seen_recent.append(text)

            if lines:
                entries.append(
                    {
                        "timestamp": format_timestamp(timestamp_sec),
                        "seconds": round(timestamp_sec, 2),
                        "lines": lines,
                    }
                )
    finally:
        cap.release()

    return entries


def parse_timestamp_seconds(ts: str) -> float:
    parts = [float(p) for p in ts.strip().split(":")]
    if len(parts) == 1:
        return parts[0]
    if len(parts) == 2:
        return parts[0] * 60 + parts[1]
    if len(parts) == 3:
        return parts[0] * 3600 + parts[1] * 60 + parts[2]
    raise ValueError(f"Invalid timestamp: {ts}")


def save_frames_at_timestamps(video_path: Path, timestamps: list[str], out_dir: Path) -> list[str]:
    import cv2

    out_dir.mkdir(parents=True, exist_ok=True)
    cap = cv2.VideoCapture(str(video_path))
    if not cap.isOpened():
        raise RuntimeError(f"Failed to open video: {video_path}")

    fps = cap.get(cv2.CAP_PROP_FPS) or 30.0
    total_frames = int(cap.get(cv2.CAP_PROP_FRAME_COUNT) or 0)
    saved: list[str] = []

    try:
        for raw_ts in timestamps:
            sec = max(0.0, parse_timestamp_seconds(raw_ts))
            tag = raw_ts.strip().replace(":", "-")
            for suffix, offset in (("a", 0.0), ("b", 0.8)):
                target_frame = int(round((sec + offset) * fps))
                if total_frames > 0:
                    target_frame = min(target_frame, total_frames - 1)
                cap.set(cv2.CAP_PROP_POS_FRAMES, target_frame)
                ok, frame = cap.read()
                if ok and frame is not None:
                    dest = out_dir / f"frame_{tag}_{suffix}.jpg"
                    cv2.imwrite(str(dest), frame)
                    saved.append(str(dest))
    finally:
        cap.release()

    return saved


def render_markdown_report(report: dict) -> str:
    meta = report["metadata"]
    tr = report["transcript"]
    overlays = report["overlays"]

    parts = [
        f"# Video Intelligence Report: {meta.get('title', 'Local Video')}",
        "",
        "## Metadata & Links",
        f"- **Source:** {report['source']}",
        f"- **Uploader:** {meta.get('uploader', 'Local File')}",
        f"- **Duration:** {format_timestamp(meta.get('duration_sec', 0)) if meta.get('duration_sec') else 'N/A'}",
    ]
    if meta.get("links"):
        parts.append("- **Links in Description:**")
        for link in meta["links"]:
            parts.append(f"  - {link}")
    else:
        parts.append("- **Links in Description:** None detected")

    if meta.get("description"):
        snippet = meta["description"][:600].replace("\r\n", "\n").strip()
        parts.extend(["", "### Description Snippet", snippet])

    lang_label = tr.get("language") or "none"
    tier_label = tr.get("tier") or "none"
    parts.extend(["", f"## Spoken Transcript (Detected Language: `{lang_label}`, via {tier_label})"])
    if tr.get("segments"):
        for seg in tr["segments"]:
            parts.append(f"- **[{seg['timestamp']}]** {seg['text']}")
    elif tr.get("text"):
        parts.append(tr["text"])
    else:
        parts.append("_No spoken transcript extracted._")

    parts.extend(["", "## On-Screen Overlay Text"])
    if overlays:
        for ov in overlays:
            parts.append(f"- **[{ov['timestamp']}]** " + " | ".join(ov["lines"]))
    else:
        parts.append("_No on-screen overlay text extracted (either Tier 1 captions sufficed or no text frames met threshold)._")

    if report.get("saved_frames"):
        parts.extend(["", "## Saved Inspection Frames"])
        for fp in report["saved_frames"]:
            parts.append(f"- {fp}")

    return "\n".join(parts) + "\n"


def main() -> int:
    parser = argparse.ArgumentParser(
        description="3-tier video intelligence extractor (captions, multilingual Whisper, scene-change OCR)."
    )
    parser.add_argument("source", help="YouTube/Reel URL or path to a local video file")
    parser.add_argument("--model", default="small", help="faster-whisper model (default: small; e.g. large-v3-turbo)")
    parser.add_argument("--force-media", action="store_true", help="Run Whisper + OCR even if Tier 1 captions exist")
    parser.add_argument("--skip-whisper", action="store_true", help="Skip Tier 2 audio transcription")
    parser.add_argument("--skip-ocr", action="store_true", help="Skip Tier 3 visual frame OCR")
    parser.add_argument("--interval", type=float, default=1.5, help="Keyframe check interval in seconds (default: 1.5)")
    parser.add_argument("--max-frames", type=int, default=120, help="Max sampled frames (default: 120)")
    parser.add_argument("--scene-threshold", type=float, default=3.5, help="Mean pixel diff for scene change (default: 3.5)")
    parser.add_argument("--min-confidence", type=float, default=0.55, help="Min OCR confidence 0-1 (default: 0.55)")
    parser.add_argument("--frames-at", default="", help="Comma-separated timestamps (e.g. 00:12,00:39) to dump 1s frame pairs")
    parser.add_argument("--frames-dir", default=".", help="Directory for --frames-at output images")
    parser.add_argument("--json", action="store_true", help="Output structured JSON instead of Markdown")
    args = parser.parse_args()

    frame_targets = [t.strip() for t in args.frames_at.split(",") if t.strip()]

    report: dict = {
        "source": args.source,
        "metadata": {},
        "transcript": {"tier": "none", "language": None, "text": "", "segments": []},
        "overlays": [],
        "saved_frames": [],
    }

    if is_url(args.source):
        with tempfile.TemporaryDirectory(prefix="vault_intel_") as tmp:
            tmp_dir = Path(tmp)
            meta = fetch_tier1_metadata_and_captions(args.source, tmp_dir)
            report["metadata"] = {
                "title": meta["title"],
                "uploader": meta["uploader"],
                "duration_sec": meta["duration_sec"],
                "description": meta["description"],
                "links": meta["links"],
            }

            has_usable_captions = bool(meta["caption_text"])
            if has_usable_captions and not args.force_media and not frame_targets:
                report["transcript"] = {
                    "tier": "Tier 1 (Captions)",
                    "language": meta["caption_lang"],
                    "text": meta["caption_text"],
                    "segments": [],
                }
            else:
                media_path = download_lowres_media(args.source, tmp_dir)
                if has_usable_captions and not args.force_media:
                    report["transcript"] = {
                        "tier": "Tier 1 (Captions)",
                        "language": meta["caption_lang"],
                        "text": meta["caption_text"],
                        "segments": [],
                    }
                elif not args.skip_whisper:
                    lang, prob, segments = transcribe_audio_whisper(media_path, model_size=args.model)
                    report["transcript"] = {
                        "tier": f"Tier 2 (faster-whisper:{args.model}, p={prob})",
                        "language": lang,
                        "text": "\n".join(s["text"] for s in segments),
                        "segments": segments,
                    }
                if not args.skip_ocr and not (has_usable_captions and not args.force_media):
                    report["overlays"] = extract_scene_ocr(
                        media_path,
                        interval_sec=args.interval,
                        max_frames=args.max_frames,
                        scene_threshold=args.scene_threshold,
                        min_confidence=args.min_confidence,
                    )
                if frame_targets:
                    report["saved_frames"] = save_frames_at_timestamps(
                        media_path, frame_targets, Path(args.frames_dir).expanduser().resolve()
                    )
    else:
        video_path = Path(args.source).expanduser().resolve()
        if not video_path.is_file():
            print(f"Error: video file not found: {video_path}", file=sys.stderr)
            return 1
        report["metadata"] = {
            "title": video_path.name,
            "uploader": "Local File",
            "duration_sec": 0,
            "description": "",
            "links": [],
        }
        if not args.skip_whisper:
            lang, prob, segments = transcribe_audio_whisper(video_path, model_size=args.model)
            report["transcript"] = {
                "tier": f"Tier 2 (faster-whisper:{args.model}, p={prob})",
                "language": lang,
                "text": "\n".join(s["text"] for s in segments),
                "segments": segments,
            }
        if not args.skip_ocr:
            report["overlays"] = extract_scene_ocr(
                video_path,
                interval_sec=args.interval,
                max_frames=args.max_frames,
                scene_threshold=args.scene_threshold,
                min_confidence=args.min_confidence,
            )
        if frame_targets:
            report["saved_frames"] = save_frames_at_timestamps(
                video_path, frame_targets, Path(args.frames_dir).expanduser().resolve()
            )

    if args.json:
        print(json.dumps(report, indent=2, ensure_ascii=False))
    else:
        print(render_markdown_report(report))

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
