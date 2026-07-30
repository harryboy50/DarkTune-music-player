---
name: Obsidian Neon
colors:
  surface: '#121414'
  surface-dim: '#121414'
  surface-bright: '#37393a'
  surface-container-lowest: '#0c0f0f'
  surface-container-low: '#1a1c1c'
  surface-container: '#1e2020'
  surface-container-high: '#282a2b'
  surface-container-highest: '#333535'
  on-surface: '#e2e2e2'
  on-surface-variant: '#cfc2d6'
  inverse-surface: '#e2e2e2'
  inverse-on-surface: '#2f3131'
  outline: '#988d9f'
  outline-variant: '#4d4354'
  surface-tint: '#ddb7ff'
  primary: '#ddb7ff'
  on-primary: '#490080'
  primary-container: '#b76dff'
  on-primary-container: '#400071'
  inverse-primary: '#842bd2'
  secondary: '#dbb8ff'
  on-secondary: '#3f2160'
  secondary-container: '#573878'
  on-secondary-container: '#caa6ef'
  tertiary: '#c8c6c5'
  on-tertiary: '#313030'
  tertiary-container: '#929090'
  on-tertiary-container: '#2a2a29'
  error: '#ffb4ab'
  on-error: '#690005'
  error-container: '#93000a'
  on-error-container: '#ffdad6'
  primary-fixed: '#f0dbff'
  primary-fixed-dim: '#ddb7ff'
  on-primary-fixed: '#2c0051'
  on-primary-fixed-variant: '#6900b3'
  secondary-fixed: '#efdbff'
  secondary-fixed-dim: '#dbb8ff'
  on-secondary-fixed: '#29074a'
  on-secondary-fixed-variant: '#573878'
  tertiary-fixed: '#e5e2e1'
  tertiary-fixed-dim: '#c8c6c5'
  on-tertiary-fixed: '#1c1b1b'
  on-tertiary-fixed-variant: '#474646'
  background: '#121414'
  on-background: '#e2e2e2'
  surface-variant: '#333535'
typography:
  display-lg:
    fontFamily: Sora
    fontSize: 48px
    fontWeight: '800'
    lineHeight: 56px
    letterSpacing: -0.02em
  headline-lg:
    fontFamily: Sora
    fontSize: 32px
    fontWeight: '700'
    lineHeight: 40px
    letterSpacing: -0.01em
  headline-lg-mobile:
    fontFamily: Sora
    fontSize: 28px
    fontWeight: '700'
    lineHeight: 36px
  title-md:
    fontFamily: Plus Jakarta Sans
    fontSize: 20px
    fontWeight: '600'
    lineHeight: 28px
  body-lg:
    fontFamily: Plus Jakarta Sans
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  label-sm:
    fontFamily: JetBrains Mono
    fontSize: 12px
    fontWeight: '500'
    lineHeight: 16px
    letterSpacing: 0.05em
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  margin-mobile: 20px
  margin-desktop: 48px
  gutter: 24px
  stack-sm: 8px
  stack-md: 16px
  stack-lg: 32px
  section-gap: 64px
---

## Brand & Style

The design system is engineered for a premium, high-energy music streaming experience. It leverages an **AMOLED-first** philosophy, utilizing true black to maximize contrast and visual depth. The brand personality is immersive, nocturnal, and sophisticated—aiming to evoke the feeling of a private, high-end club or a professional recording studio.

The visual style is a fusion of **Glassmorphism** and **High-Contrast Bold**. We use translucent surfaces with heavy backdrop blurs to simulate physical layers of glass floating over a deep void. This is punctuated by vibrant, neon-purple accents that represent the "pulse" of the music. The interface should feel liquid and responsive, with elements that appear to glow from within.

## Colors

This color palette is optimized for OLED displays. The foundation is `#000000`, ensuring infinite contrast ratios and power efficiency.

- **Primary Purple (#A855F7):** The energetic core. Used for active states, playback progress, and primary actions. It should be treated as a light source.
- **Secondary Lavender (#D8B4FE):** Used for supporting elements, hover states, and subtle gradients to add dimension.
- **Surface (#121212):** This is the base for glassmorphic layers. When combined with 60-80% opacity and a 20px+ blur, it creates the signature "Dark Tune" depth.
- **Typography:** All primary text is pure white (`#FFFFFF`) to ensure maximum legibility against the dark void, while secondary text uses a muted lavender-grey at 60% opacity.

## Typography

The typography system uses a hierarchical mix of three distinct typefaces to convey luxury and technical precision.

- **Sora (Headlines):** A geometric sans-serif with a futuristic edge. It is used for artist names, album titles, and major section headers.
- **Plus Jakarta Sans (UI/Body):** Chosen for its extreme legibility and modern, friendly curves. It handles all functional text and metadata.
- **JetBrains Mono (Labels/Technical):** Used sparingly for timestamps, track numbering, and technical audio data (e.g., "24-bit / 192kHz") to provide a professional, "studio gear" aesthetic.

## Layout & Spacing

The layout philosophy follows a **Fluid Grid** model with generous, airy margins that allow content to breathe. 

- **Grid:** A 12-column grid is used for desktop, 6-column for tablet, and 2-column for mobile.
- **Rhythm:** We utilize a 8px base unit. Component internal padding should be consistent (e.g., 24px for cards).
- **Safe Areas:** On mobile, a bottom-anchored "Now Playing" bar requires a permanent safe-area offset of 80px to prevent content overlap.
- **Visual Breathing Room:** Large headers should have at least 64px of vertical clearance to maintain a premium, editorial feel.

## Elevation & Depth

In this design system, depth is not created with shadows, but through **transparency and light refraction**.

1.  **The Void:** The base layer is always `#000000`.
2.  **Glass Layers:** Surfaces use `#121212` with an alpha of `0.6`. A `backdrop-filter: blur(24px)` is mandatory.
3.  **The Glow:** Active components do not just change color; they emit a "bloom." Use a primary-colored shadow with a large blur radius (30px+) and low opacity (0.3) to simulate a neon glow.
4.  **Borders:** Use ultra-thin (1px) borders for glass cards. The border should be a linear gradient from white (0.2 opacity) to white (0.05 opacity) to simulate light catching the edge of the glass.

## Shapes

The shape language is defined by oversized, friendly radii that contrast with the technicality of the dark theme.

- **Cards/Containers:** Use a fixed `24px` radius for all major content containers (album art, playlist cards).
- **Buttons/Inputs:** Use a `12px` radius for a more focused, tactile feel.
- **Interactive Icons:** Small chips and play buttons should utilize a full `pill` (500px) radius for maximum comfort.

## Components

### Buttons
- **Primary:** Gradient fill from `#A855F7` to `#D8B4FE`. White text, 12px radius.
- **Secondary/Glass:** Transparent background with the signature 1px gradient border and backdrop blur.

### Cards
- All cards must feature the glassmorphism stack: `#121212` at 60%, 24px blur, and 1px edge stroke. 
- Album art within cards should maintain a 16px radius to create a nested "frame within a frame" effect.

### Input Fields
- Darker than the surface (`#080808`), with a subtle purple glow on focus.
- Monospaced fonts (JetBrains Mono) for typed input to reinforce the "Dark Tune" technical vibe.

### Chips & Tags
- Used for genres or moods. These should be semi-transparent with a solid 1px border. When selected, they take on the primary purple glow.

### Playback Controls
- The Play/Pause button is the visual anchor. It should be oversized with a multi-layered drop shadow that creates a "floating" neon effect.