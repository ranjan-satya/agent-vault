---
status: active
vibe: "Keyboard-first split panes, 1px hairline chrome, neutral dark/light workspace, zero visual noise"
libraries: ["lucide-react"]
---

# Flavor: Linear Dense

Use for issue trackers, developer consoles, CRMs, multi-pane productivity tools, and command-palette workflows.

## Visual & Spatial System
- **Surface & Borders:** Flat neutral chrome (`#0F1012` / `#16171A` dark or `#F9FAFB` / `#FFFFFF` light) separated purely by crisp `1px` hairline borders—avoid heavy box shadows.
- **Density:** `32px` compact toolbar controls, `36px–40px` list rows, `220px` collapsible left rail, `flex-1` main list/detail canvas, optional `340px` right inspector.
- **Typography:** Clean UI sans (`Inter` / `Geist`) at `13px–14px` body + `12px` monospace for issue keys, timestamps, and shortcut hints (`⌘K`, `J`/`K`, `Esc`).

## Interaction & Keyboard Signature
- **Zero motion fluff:** Instant row selection and pane switching (`0ms` or `100ms` opacity/border highlight).
- **Inline editing:** Click or press `Enter`/`E` to edit status, priority, or assignee inline without leaving the list context.
- **Keycap hints:** Show subtle muted shortcut badges inside action tooltips and command palette items.
