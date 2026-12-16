# Visual Hierarchy & Static Asset Specs

Standards for launch posters, OpenGraph cards, and typographic marketing graphics.

## 1. Canvas & Safe-Zone Presets

| Asset Type | Dimensions | Safe Margin | Notes |
| :--- | :--- | :--- | :--- |
| **OpenGraph / Link Card** | `1200 x 630` | `64px` all sides | Keep headline + mark centered; avoid critical text in outer 10% |
| **X / LinkedIn Landscape** | `1600 x 900` | `80px` all sides | Clean 16:9 ratio; high-contrast foreground at `300px` preview |
| **Instagram / Social Portrait** | `1080 x 1350` | `72px` top/bottom, `64px` sides | Ideal 4:5 feed footprint without top/bottom crop |
| **Launch / Event Poster** | `1080 x 1920` or `A3 @ 300dpi` | `8–10%` inset | Reserve top/bottom `180px` on 9:16 stories for platform UI chrome |

## 2. Three-Tier Typographic Hierarchy
Every static layout uses at most **3 text levels**:
1. **Primary Hook (Hero):** Short (`3–7` words), high-contrast weight/scale, immediately scannable at 25% zoom.
2. **Supporting Context (Subhead):** `1` concise line explaining the value or event (`0.35x–0.45x` hero size).
3. **Metadata / Anchor (Footer):** Brand mark, URL, date, or handle (`16–24px` on 1200px canvas) anchored cleanly to a grid edge.

## 3. Composition & Contrast Rules
- **35%+ Negative Space:** Leave generous quiet space around the focal graphic and headline so the asset breathes in noisy feeds.
- **Explicit Grid:** Align all edges to a 12-column or 3x3 modular grid; never float elements arbitrarily.
- **Contrast Floor:** Foreground text against background (including subtle textures/gradients) must maintain >= `4.5:1` contrast (use solid scrims or dark/light surface bands over photography).
- **Export Hygiene:** Export final raster assets as `sRGB` PNG (crisp vector/type) or `90%+` quality JPEG (photo-heavy). Deliver vector source (SVG) when requested.
