# Demo Video & Encoding Pipeline

Production rules for Remotion programmatic demos, screen recordings, and FFmpeg delivery passes.

## 1. Remotion Composition Standards
- **Frame determinism:** Drive all motion strictly from `useCurrentFrame()`, `interpolate(frame, [start, end], [from, to], { extrapolateLeft: 'clamp', extrapolateRight: 'clamp' })`, and `spring({ frame, fps, config: { damping: 200 } })`.
- **Forbidden in Remotion:** CSS `transition`, CSS `@keyframes`, `requestAnimationFrame`, `setTimeout`, and un-clamped `interpolate` calls.
- **Resolution presets:**
  - Landscape 16:9 (YouTube / Web): `1920x1080` @ `30` or `60` fps
  - Vertical 9:16 (Reels / Shorts): `1080x1920` @ `30` or `60` fps (keep key text inside center `1080x1350` safe zone)
  - Square 1:1 (Social feed): `1080x1080` @ `30` fps
- **Pacing:** Hold readable UI/code states for at least `1.5–2.5s`; transition cuts in `8–15` frames (`0.25–0.5s` at 30fps).

## 2. Screen Recording Prep
- Capture at native `2x` or `1080p+` integer scale with notifications disabled, cursor trails clean, and a neutral desktop/browser profile.
- Trim dead pauses before compositing; zoom/pan into focal UI regions (`1.15x–1.5x`) rather than showing tiny full-screen text.

## 3. FFmpeg Delivery Presets

### Web & Social H.264 MP4 (Universal Playback)
```bash
ffmpeg -i input.mov -c:v libx264 -preset slow -crf 18 -pix_fmt yuv420p -movflags +faststart -c:a aac -b:a 192k -ar 48000 output.mp4
```

### Lightweight Web Embed (Smaller File, Crisp UI Text)
```bash
ffmpeg -i input.mov -c:v libx264 -preset slow -crf 22 -pix_fmt yuv420p -vf "scale=1920:-2:flags=lanczos" -movflags +faststart -an output_silent.mp4
```

### High-Quality Loop GIF (Docs / READMEs, <= 15fps)
```bash
ffmpeg -i input.mp4 -vf "fps=15,scale=960:-1:flags=lanczos,split[s0][s1];[s0]palettegen=stats_mode=diff[p];[s1][p]paletteuse=dither=bayer:bayer_scale=5" -loop 0 preview.gif
```

### Audio Loudness Normalization (-14 LUFS for Web/YouTube)
```bash
ffmpeg -i input.mp4 -c:v copy -af "loudnorm=I=-14:TP=-1.5:LRA=11" -c:a aac -b:a 192k normalized.mp4
```
