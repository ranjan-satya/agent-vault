#!/usr/bin/env python3
"""Extract burned-in on-screen text (repos, URLs, skill names, prompts) from
YouTube videos or local video files using yt-dlp, OpenCV, and RapidOCR.
"""

from __future__ import annotations

import argparse
import json
import re
import sys
import tempfile
from difflib import SequenceMatcher
from pathlib import Path


def is_url(value: str) -> bool:
    return bool(re.match(r"^https?://", value.strip(), re.IGNORECASE))


def download_video(url: str, out_dir: Path) -> Path:
    import yt_dlp

    out_tmpl = str(out_dir / "video.%(ext)s")
    ydl_opts = {
        "format": "bv*[height<=720][ext=mp4]/b[height<=720][ext=mp4]/bv*[height<=720]/b",
        "outtmpl": out_tmpl,
        "quiet": True,
        "no_warnings": True,
        "noplaylist": True,
        "merge_output_format": "mp4",
    }
    with yt_dlp.YoutubeDL(ydl_opts) as ydl:
        ydl.download([url])

    files = sorted(out_dir.glob("video.*"))
    if not files:
        raise RuntimeError(f"yt-dlp completed but no output file found in {out_dir}")
    return files[0]


def format_timestamp(seconds: float) -> str:
    mins, secs = divmod(int(seconds), 60)
    hours, mins = divmod(mins, 60)
    return f"{hours:02d}:{mins:02d}:{secs:02d}" if hours else f"{mins:02d}:{secs:02d}"


def similar(a: str, b: str) -> bool:
    return SequenceMatcher(None, a.lower(), b.lower()).ratio() >= 0.85


def extract_overlays(
    video_path: Path,
    interval_sec: float = 2.0,
    max_frames: int = 90,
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
    frame_idx = 0
    sampled = 0

    try:
        while sampled < max_frames:
            cap.set(cv2.CAP_PROP_POS_FRAMES, frame_idx)
            ok, frame = cap.read()
            if not ok or frame is None:
                break

            timestamp_sec = frame_idx / fps
            result, _ = ocr(frame)
            lines: list[str] = []

            if result:
                for item in result:
                    if len(item) < 3:
                        continue
                    _, text, score = item[0], str(item[1]).strip(), float(item[2])
                    if score < min_confidence or len(text) < 2:
                        continue
                    if any(similar(text, prev) for prev in seen_recent[-15:]):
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

            sampled += 1
            frame_idx += step_frames
    finally:
        cap.release()

    return entries


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Extract burned-in overlay text from YouTube URLs or local video files."
    )
    parser.add_argument("source", help="YouTube/Reel URL or path to a local video file")
    parser.add_argument(
        "--interval",
        type=float,
        default=2.0,
        help="Sampling interval in seconds (default: 2.0)",
    )
    parser.add_argument(
        "--max-frames",
        type=int,
        default=90,
        help="Maximum number of frames to OCR (default: 90)",
    )
    parser.add_argument(
        "--min-confidence",
        type=float,
        default=0.55,
        help="Minimum OCR confidence 0-1 (default: 0.55)",
    )
    parser.add_argument(
        "--json",
        action="store_true",
        help="Output structured JSON instead of plain text",
    )
    args = parser.parse_args()

    if is_url(args.source):
        with tempfile.TemporaryDirectory(prefix="vault_ocr_") as tmp_dir:
            video_path = download_video(args.source, Path(tmp_dir))
            entries = extract_overlays(
                video_path,
                interval_sec=args.interval,
                max_frames=args.max_frames,
                min_confidence=args.min_confidence,
            )
    else:
        video_path = Path(args.source).expanduser().resolve()
        if not video_path.is_file():
            print(f"Error: video file not found: {video_path}", file=sys.stderr)
            return 1
        entries = extract_overlays(
            video_path,
            interval_sec=args.interval,
            max_frames=args.max_frames,
            min_confidence=args.min_confidence,
        )

    if args.json:
        print(json.dumps({"source": args.source, "overlays": entries}, indent=2))
    else:
        if not entries:
            print("No overlay text detected.")
        for entry in entries:
            print(f"[{entry['timestamp']}] " + " | ".join(entry["lines"]))

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
