---
name: 3d-modeling-blender
description: >-
  3D scene creation, Blender Python (bpy) scripting, procedural materials, and
  Blender MCP workflows.
  USE WHEN the user explicitly asks to build or edit 3D models, scenes,
  materials, lighting, camera rigs, or use mcp-for-blender / Blender bpy scripts.
  DO NOT USE WHEN building websites, web/desktop app UIs, Remotion/FFmpeg/NLE
  videos, or static 2D marketing posters.
---

# 3D Modeling & Blender

Construct clean, physically plausible 3D scenes and deterministic `bpy` scripts with zero leakage into web or 2D app contexts.

## Non-Negotiable Constraints

- **Isolated activation:** Only operate when the user explicitly requests 3D/Blender work. Never inject Three.js or Blender pipelines into `ui-editorial-web` or `ui-utilitarian-app`.
- **On-demand MCP only:** Keep any Blender MCP server (such as `mcp-for-blender`) set to `"enabledByDefault": false` in `mcp/registry.json` until actively needed for a Blender session.
- **Scale & scene hygiene:** Use real-world metric units (`1 Blender Unit = 1 meter`), apply transforms (`Ctrl+A` / `transform_apply`) before beveling/modifiers, and name collections and objects semantically.
- **Non-destructive modifiers:** Prefer modifier stacks (Bevel, Subdivision, Array, Mirror) over destructive mesh edits when iterating.

## Reference Routing Table

Read files in `references/` **ONLY** when the sub-task requires them:

| Sub-Task | Reference File | Load Condition |
| :--- | :--- | :--- |
| `bpy` patterns, lighting, export & `mcp-for-blender` setup | [blender-scene-workflow.md](./references/blender-scene-workflow.md) | Scripting Blender scenes, running Blender MCP, or exporting glTF/FBX/renders |

## Execution Workflow

1. **Check environment & MCP state:** Confirm whether the task uses headless `blender --background --python` or an active Blender GUI via `mcp-for-blender` (enable via `mcp-ops` if needed).
2. **Load reference:** Read `blender-scene-workflow.md` for `bpy` geometry/lighting defaults and manual addon prerequisites.
3. **Build cleanly:** Structure collections (`Geo`, `Lights`, `Cameras`), validate normals/scale, and render a low-sample viewport check before full-quality renders or `.glb`/`.fbx` exports.
4. **Disable MCP when done:** Toggle Blender MCP back to `"enabledByDefault": false` when finishing 3D work to keep coding context lean.
