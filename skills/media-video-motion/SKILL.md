---
name: media-video-motion
description: >-
  Programmatic video production, timeline NLE editing, screen-recording, and
  encoding workflow.
  USE WHEN creating Remotion video templates, programmatic product demos,
  FFmpeg compression/encoding pipelines, or timeline editing workflows in
  Premiere Pro (including premiere-pro-mcp).
  DO NOT USE WHEN building interactive web or desktop app UIs, landing pages,
  3D Blender modeling, or static marketing posters and OpenGraph images.
---

# Media Video & Motion

Produce crisp programmatic videos (Remotion), lossless-looking lightweight encodes (FFmpeg), and disciplined timeline edits (Premiere Pro / NLE).

## Non-Negotiable Constraints

- **Deterministic Remotion rendering:** Derive every visual value from `useCurrentFrame()`, `interpolate()`, and `spring()`. Never use CSS transitions, `setTimeout`, or `requestAnimationFrame`.
- **On-demand NLE MCP only:** Keep any NLE MCP server (such as `premiere-pro-mcp`) set to `"enabledByDefault": false` in `mcp/registry.json` until actively editing a timeline; disable it afterward to keep context lean.
- **Strict aspect & FPS lock:** Declare explicit resolution (`1920x1080`, `1080x1920`, or `1080x1080`) and frame rate (`30` or `60` fps) before authoring scenes or sequences.
- **Delivery-safe encoding:** Always output `yuv420p` pixel format and `+faststart` moov atom placement for web/social MP4 playback, preserving high-bitrate intermediates until final export.

## Reference Routing Table

Read files in `references/` **ONLY** when the current sub-task matches the condition below:

| Sub-Task | Reference File | Load Condition |
| :--- | :--- | :--- |
| Remotion scenes, screen recordings, FFmpeg presets & audio | [demo-video-pipeline.md](./references/demo-video-pipeline.md) | Authoring Remotion compositions, trimming/zooming recordings, or running FFmpeg commands |
| Timeline NLE editing & `premiere-pro-mcp` workflows | [nle-premiere-workflow.md](./references/nle-premiere-workflow.md) | Editing Premiere Pro sequences, tracks, markers, transitions, or using `premiere-pro-mcp` |

## Execution Workflow

1. **Choose the right track:** Use `demo-video-pipeline.md` for code-driven/FFmpeg video, or `nle-premiere-workflow.md` for timeline NLE edits.
2. **Lock format & safety:** Confirm aspect ratio, FPS, duration budget, and back up `.prproj` before batch NLE edits.
3. **Render & verify:** Inspect preview frames/cuts, verify audio sync (`-14 LUFS`), and validate final codec/pixel format metadata.
