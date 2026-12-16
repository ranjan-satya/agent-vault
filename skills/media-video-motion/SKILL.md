---
name: media-video-motion
description: >-
  Programmatic video production, screen-recording, and encoding workflow.
  USE WHEN creating Remotion video templates, programmatic product demo
  videos, screen-recording post-production, or FFmpeg compression and encoding
  pipelines.
  DO NOT USE WHEN building interactive web or desktop app UIs, landing pages,
  or static marketing posters and OpenGraph images.
---

# Media Video & Motion

Produce crisp, deterministic programmatic videos (Remotion) and lossless-looking, lightweight delivery encodes (FFmpeg).

## Non-Negotiable Constraints

- **Deterministic frame rendering:** In Remotion, derive every visual value from `useCurrentFrame()`, `interpolate()`, and `spring()`. Never use CSS transitions, `setTimeout`, or `requestAnimationFrame`.
- **Strict aspect & FPS lock:** Declare explicit resolution (`1920x1080`, `1080x1920`, or `1080x1080`) and frame rate (`30` or `60` fps) before authoring scenes.
- **Delivery-safe encoding:** Always output `yuv420p` pixel format and `+faststart` moov atom placement for web/social MP4 playback.
- **Preserve source fidelity:** Never re-encode intermediate clips lossily; keep lossless/high-bitrate intermediates until the final delivery pass.

## Reference Routing Table

Read files in `references/` **ONLY** when the current sub-task matches the condition below:

| Sub-Task | Reference File | Load Condition |
| :--- | :--- | :--- |
| Remotion scenes, screen recordings, FFmpeg presets & audio | [demo-video-pipeline.md](./references/demo-video-pipeline.md) | Authoring Remotion compositions, trimming/zooming recordings, or running FFmpeg commands |

## Execution Workflow

1. **Lock target format:** Confirm aspect ratio, duration budget, frame rate, and target platform (web embed, YouTube, Reels/Shorts, X).
2. **Load the pipeline reference:** Read `demo-video-pipeline.md` for Remotion composition rules and exact FFmpeg encoding presets.
3. **Render & inspect:** Render a short frame range or preview first, verify audio-video sync and text legibility at 1x mobile scale, then run final encode.
4. **Verify output metadata:** Inspect resulting codec, pixel format, bitrate, and file size before delivering.
