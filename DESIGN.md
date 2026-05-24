# TripTip Design System (Stitch AI Travel Planner)

This document establishes the official foundational design system, tokens, typography rules, and screen specifications for **TripTip**, extracted directly from the Stitch AI Travel Planner project (`projects/3946166265871637458`).

---

## 🎨 Visual Identity & Color Palette

The color palette is built around calming, premium earthy tones inspired by oceanic travel and vibrant sunrise accents. It is fully adapted for seamless transitions between Light and Dark modes.

```yaml
colors:
  # Brand Primary & Accents
  primary: "#3D5A5C"          # Deep Oceanic / Sage Teal
  accent-sunrise: "#FF7F50"   # Warm Sunrise Coral Accent
  secondary: "#A43C12"        # Deep Terracotta
  secondary-container: "#FE7E4F"
  surface-tint: "#466365"

  # Light Mode Surfaces & Backgrounds
  background-light: "#FAF9F9"
  surface: "#FAF9F9"
  surface-sage: "#E9EDEE"
  surface-container-lowest: "#FFFFFF"
  surface-container-low: "#F4F3F3"
  surface-container: "#EEEEED"

  # Dark Mode Surfaces & Backgrounds
  background-dark: "#121212"
  inverse-surface: "#2F3131"
  inverse-on-surface: "#F1F0F0"

  # Text & On-Surfaces
  on-surface: "#1A1C1C"
  on-surface-variant: "#414848"
  on-primary: "#FFFFFF"
  outline: "#717879"
```

---

## 🔤 Typography Specification

TripTip pairs **Outfit** for clean, bold, modern headlines with **Inter** for highly legible body copy and UI labels.

### Font Families
- **Headline & Display**: `Outfit`
- **Body & Labels**: `Inter`

### Typography Hierarchy

| Token Name | Font Family | Size (px) | Weight | Line Height | Letter Spacing |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **display-lg** | Outfit | 48px | 700 (Bold) | 1.1 | -0.02em |
| **headline-lg** | Outfit | 32px | 600 (SemiBold) | 1.2 | normal |
| **headline-md** | Outfit | 24px | 600 (SemiBold) | 1.3 | normal |
| **body-lg** | Inter | 18px | 400 (Regular) | 1.6 | normal |
| **body-md** | Inter | 16px | 400 (Regular) | 1.6 | normal |
| **label-md** | Inter | 14px | 500 (Medium) | 1.4 | +0.01em |
| **label-sm** | Inter | 12px | 600 (SemiBold) | 1.2 | normal |

---

## 📐 Shape & Corner Roundness

The design system enforces consistent corner rounding (`ROUND_EIGHT` standard scale) across interactive elements to ensure a premium, modern feel:
- **Small Badges & Tags**: `4px` (`0.25rem`)
- **Buttons & Small Input Cards**: `8px` (`0.5rem`) to `16px`
- **Main Content Cards & Modals**: `24px` to `28px`

---

## 📏 Spacing & Grid System

All layouts adhere to a standardized 4px/8px rhythmic spacing scale:
- **Gutter**: `16px`
- **Container Margin**: `24px`
- **Element Gap**: `12px`
- **Section Gap**: `64px`

---

## 📱 High-Fidelity Screen Mappings

The following screens from Stitch project `3946166265871637458` are actively synchronized with this codebase:

1. **Landing Page (`3d82a1da520f44d99bcdcc68b31992e0`)**:
   - Hero banner with AI travel planner title.
   - Interactive search form featuring From/To inputs, real date range picker, traveler group dropdown, and multi-select vibe chips.
   - Trending destination cards and value proposition grid.

2. **Loading Screen (`46d53df47dc74d7792fc19f2f55c49e5`)**:
   - Premium world travel map background (`https://images.unsplash.com/photo-1524850011238-e3d235c7d4c9`).
   - Dark glassmorphism overlay with centered AI pulsing glow animation.

3. **Results Page (`c1cd85b20e624ac4bc7b20fa02a6f6a7`)**:
   - Navigation header with TripTip branding and single back button.
   - Total Estimated Budget dashboard featuring custom Donut Chart ($3,450 breakdown).
   - 3-day multi-city itinerary (Athens, Santorini, Mykonos) with custom activity icons (`🏛️ museum`, `🍽️ restaurant`, `🍷 wine_bar`, `🏖️ beach_access`).
