# WoW OLED & RTX 5090 Setup Reference

Hardware: NVIDIA GeForce RTX 5090 | ASUS ROG Swift OLED PG27UCWM (4K @ 240Hz) | Ryzen 7 9800X3D

Connection: DisplayPort 2.1 (DP80)

1. Windows 11 Display & Color Management

- Use HDR: On (Win + Alt + B)
- Auto HDR: Off (also set per-game to Off under Graphics)
- SDR content brightness: 80 (matched to the 400-nit ICC profile below — best setting)
- Color Management (colorcpl):
  - Profile: win11-hdr-srgb-to-gamma2.2-icm (400 nits / Brightness 80) (Best Setting)
  - Added as HDR Profile and set as Default Profile
- Windows Graphics Settings (_forever_\Wow.exe & _retail_\Wow.exe):
  - GPU preference: High Performance (NVIDIA GeForce RTX 5090)
  - Auto HDR: Off
  - Optimizations for windowed games: On

2. ASUS ROG Swift OLED PG27UCWM (OSD)

- DisplayHDR: Console HDR
- Variable Refresh Rate (G-SYNC / VRR): On
- OLED Anti-Flicker: Middle or Strong
- Dual Mode: Off (native 4K 240Hz)
- ELMB: Off
- Dynamic Shadow Boost / AI Visual: Off
- SDR Reference (if HDR is ever toggled Off): Gamma 2.2, Brightness 100, Uniform Brightness On, Color Space sRGB

3. NVIDIA Control Panel / NVIDIA App
   Display & Color

- Resolution: 3840 x 2160 @ 240Hz
- Output color format / depth / range: RGB / 10 bpc / Full
- G-SYNC: Enabled for windowed and full screen mode
- Color Accuracy Mode: Accurate or Enhanced (required so Windows ICC profile applies)
  Program Settings (World of Warcraft: Forever & Midnight)
- Max Frame Rate: 225 FPS
- Vertical Sync: On
- Low Latency Mode: Ultra (or On when using in-game Reflex)
- Power Management Mode: Prefer maximum performance (do we need this?)
- Image Scaling / RTX Dynamic Vibrance: Off
- RTX HDR:
  - WoW: Forever: On
  - WoW: Midnight (Retail): Off (uses native HDR10)
- Legacy Settings:
  - Anisotropic Filtering: Application-controlled (prevents speckled terrain artifacts)
  - Texture Filtering – Negative LOD Bias: Allow
  - Texture Filtering – Quality: High quality
  - Texture Filtering – Trilinear Optimization: Off
    NVIDIA Overlay (Game Filter → RTX HDR) — WoW: Forever
- Peak Brightness: 800 (max reported by Windows/profile)
- Middle Gray: 60
- Contrast: +25 (locks in true Gamma 2.2 OLED blacks)
- Saturation: 0

4. World of Warcraft In-Game Settings
   Graphics

- Display Mode: Windowed (Fullscreen)
- Resolution / Render Scale: 3840 x 2160 / 100%
- Resample Quality / Sharpness: None / 0.0
- Anti-Aliasing: CMAA 2 or MSAA 4x
- Vertical Sync: Disabled (handled by NVIDIA App)
- Max Foreground FPS: Unchecked (handled by NVIDIA App 225 FPS cap)
- Ray Traced Shadows: Disabled
- Brightness / Contrast / Gamma: 50 / 50 / 1.0 (keep neutral; tune brightness/punch in RTX HDR instead)
  Audio
- Sound Channels: 64 (High) or 128 (Ultra)
- Sound Cache Size: Large (128 MB)
  Quick Console / CVar Verification
  /console gamma 1.0
  /console contrast 50
  /console brightness 50
  /console Sound_NumChannels 64
  /console Sound_MaxCacheSizeInBytes 134217728

5. What to Check After Updates

- NVIDIA Express Driver Update: Settings persist.
- NVIDIA Clean Install / DDU: Re-enter the Program Settings and RTX HDR Game Filter sliders above (Peak Brightness: 800, Middle Gray: 60, Contrast: +25, Saturation: 0).
- Major Windows 11 Feature Updates: Verify colorcpl default HDR profile (400 nits / Brightness 80) and confirm Auto HDR stayed Off.
  Edit directly or with Gemini
  Click anywhere to type and edit directly, or select text to prompt Gemini for changes.
  I've updated wow_oled_5090_setup.md with Middle Gray: 60 and Contrast: +25 in both the RTX HDR Game Filter section and the post-update checklist.
