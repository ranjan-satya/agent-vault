# Timeline NLE & `premiere-pro-mcp` Workflow

Standards for timeline video editing and on-demand Premiere Pro MCP automation.

## 1. On-Demand MCP & Manual Prerequisites
- **Default disabled:** Keep `premiere-pro-mcp` (or any NLE MCP) in `mcp/registry.json` with `"enabledByDefault": false` so timeline tools never clutter normal coding sessions.
- **Manual GUI steps required by user:**
  1. Adobe Premiere Pro must be installed and open with the target `.prproj` loaded.
  2. The companion Adobe CEP / UXP extension bridge must be installed, enabled (including unsigned-extension debug flags if required by the bridge), and open inside **Window -> Extensions** before MCP commands can reach the timeline.

## 2. Non-Destructive Timeline Discipline
- **Duplicate before batch mutations:** Always duplicate the active sequence (`<Name>_v02_ai`) before running automated cuts, ripple deletes, or marker-based assembly.
- **Track hygiene:** Keep A-roll (`V1`/`A1`), B-roll/screen captures (`V2`), titles/graphics (`V3`), and music/SFX (`A2`/`A3`) on dedicated tracks—never overwrite primary dialogue tracks.
- **Color & audio safety:** Apply loudness normalization (`-14 LUFS` web / `-16 LUFS` podcast) and verify no clipped peaks (`> -1.0 dBTP`) before Media Encoder / FFmpeg export.
