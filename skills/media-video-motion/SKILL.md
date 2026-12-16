---
name: media-video-motion
description: >-
  Programmatic video production, timeline NLE editing, FFmpeg encoding, and
  on-demand 3D/Blender scene workflows.
  USE WHEN creating Remotion video templates, programmatic product demos,
  FFmpeg compression/encoding pipelines, Premiere Pro timeline edits
  (premiere-pro-mcp), or Blender 3D bpy/mcp-for-blender scenes.
  DO NOT USE WHEN building interactive web or desktop app UIs, landing pages,
  or static 2D marketing posters and OpenGraph images.
---

# Media, Video & 3D Production

Produce deterministic programmatic videos (Remotion), lightweight delivery encodes (FFmpeg), timeline NLE edits (Premiere Pro), and on-demand 3D/Blender assets—strictly isolated from web and app UIs.

## Non-Negotiable Constraints

- **Deterministic Remotion rendering:** Derive every visual value from `useCurrentFrame()`, `interpolate()`, and `spring()`. Never use CSS transitions, `setTimeout`, or `requestAnimationFrame`.
- **On-demand specialized MCPs only:** Keep heavy MCP servers (`premiere-pro-mcp`, `mcp-for-blender`) set to `"enabledByDefault": false` in `mcp/registry.json` until actively needed; disable them afterward to keep context lean.
- **Strict aspect & FPS lock (Video):** Declare explicit resolution (`1920x1080`, `1080x1920`, or `1080x1080`) and frame rate (`30`/`60` fps) before authoring scenes; output `yuv420p` + `+faststart` for web/social MP4s.
- **Scale & hygiene (3D/Blender):** Never inject 3D/WebGL bloat into web UIs; use metric scale (`1 BU = 1m`) and apply scale before modifiers when scripting `bpy`.

## Reference Routing Table

Read files in `references/` **ONLY** when the current sub-task matches the condition below:

| Sub-Task | Reference File | Load Condition |
| :--- | :--- | :--- |
| Remotion scenes, screen recordings, FFmpeg presets | [demo-video-pipeline.md](./references/demo-video-pipeline.md) | Authoring Remotion compositions, trimming recordings, or running FFmpeg commands |
| Timeline NLE editing & `premiere-pro-mcp` workflows | [nle-premiere-workflow.md](./references/nle-premiere-workflow.md) | Editing Premiere Pro sequences, tracks, markers, or using `premiere-pro-mcp` |
| Blender `bpy` scenes, renders & `mcp-for-blender` | [blender-scene-workflow.md](./references/blender-scene-workflow.md) | Explicitly working on 3D scenes, Blender `bpy` scripts, or `mcp-for-blender` |

## Execution Workflow

1. **Select one track:** Load only the matching reference (`demo-video-pipeline.md`, `nle-premiere-workflow.md`, or `blender-scene-workflow.md`).
2. **Lock format & safety:** Confirm resolution/FPS (or metric scale for 3D) and back up `.prproj`/`.blend` before batch mutations.
3. **Preview & verify:** Inspect preview frames/renders first, verify audio (`-14 LUFS`) or clean mesh/export orientation, then run final output.
