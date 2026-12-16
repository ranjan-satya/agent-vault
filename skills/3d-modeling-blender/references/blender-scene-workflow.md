# Blender Scene & `mcp-for-blender` Workflow

Production rules for `bpy` scripting, asset export, and on-demand Blender MCP usage.

## 1. Blender MCP Setup & Manual Prerequisites
- **Default disabled:** Keep `blender` / `mcp-for-blender` in `mcp/registry.json` with `"enabledByDefault": false` so it never bloats web/app coding sessions.
- **Manual GUI steps required by user:**
  1. Install Blender (desktop app) and ensure the matching `addon.py` from the Blender MCP repo is installed and enabled under **Edit -> Preferences -> Add-ons**.
  2. Start the MCP socket listener inside Blender's sidebar (`N` panel) before invoking MCP tools from your AI client.

## 2. Clean `bpy` Scripting Rules
- **Idempotent scene resets:** When running standalone `bpy` generation scripts, clear default cube/lights explicitly or isolate objects inside a dedicated `bpy.data.collections.new("<SceneName>")`.
- **Correct bevels & shading:** Apply scale (`bpy.ops.object.transform_apply(location=False, rotation=False, scale=True)`) before `BEVEL` modifiers, and pair `shade_smooth()` with weighted normals or sharp-angle thresholds.
- **Lighting & Cycles/EEVEE:** Use a 3-point rig or HDRI world light with physically bounded light power (`W`) and `AgX` view transform (`scene.view_settings.view_transform = 'AgX'`) to prevent blown-out highlights.

## 3. Export & Render Checklist
- **glTF / GLB for real-time:** Apply modifiers on export (`export_apply=True`), pack PBR textures, and verify `-Z` forward / `+Y` up orientation.
- **Draft vs. Final Render:** Test framing at `50%` resolution and `32` samples with OpenImageDenoise before committing to high-sample `1920x1080`+ renders.
