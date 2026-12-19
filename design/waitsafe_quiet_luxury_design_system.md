---
name: "WaitSafe Quiet Luxury"
description: "Borderless, high-contrast personal safety and journey check-in system anchored by Cobalt Blue (#233ED9) and tonal surface hierarchy."
---

## Overview

WaitSafe Quiet Luxury is a calm, high-trust personal safety and solo-travel check-in system. Designed for moments when clarity and speed matter most, the interface strips away visual noise—eliminating borders, heavy drop shadows, and decorative clutter—in favor of generous whitespace, crisp `Inter` typography, and tonal surface separation. Every primary action is anchored in a single Cobalt Blue (`#233ED9`) accent, while frosted glass controls float effortlessly over live route maps and sticky navigation bars.

## Colors

The palette relies on stark, Apple-inspired tonal contrast between the canvas and elevated cards, reserving **Cobalt Blue** (`#233ED9`) strictly for primary CTAs, active tabs, and live route indicators. Semantic status colors are used exclusively for safety states (safe confirmation, grace warning, and emergency alert).

- **Cobalt Blue (`#233ED9`)**: Reserved strictly for primary CTAs, active navigation tabs, and active route/check-in indicators.
- **Light Mode**: Cool neutral canvas (`#F2F2F7`) with pure white elevated cards (`#FFFFFF`), deep charcoal primary text (`#111111`), and muted gray secondary text (`#8E8E93`).
- **Dark Mode**: True OLED black canvas (`#000000`) with elevated charcoal cards (`#1C1C1E`), crisp white primary text (`#FFFFFF`), and muted gray secondary text (`#8E8E93`).

```yaml
colors:
  cobalt-blue: "#233ED9"
  on-cobalt-blue: "#FFFFFF"
  cobalt-tint: "#F0EFFF"
  cobalt-deep: "#001B96"
  secondary-text: "#636366"
  safe-green: "#0A6B3A"
  on-safe-green: "#FFFFFF"
  safe-tint: "#E8F7EF"
  grace-amber: "#B45309"
  on-grace-amber: "#FFFFFF"
  grace-tint: "#FEF3C7"
  alert-red: "#B42318"
  on-alert-red: "#FFFFFF"
  alert-tint: "#FEE4E2"
  light:
    surface: "#F2F2F7"
    on-surface: "#111111"
    surface-container: "#FFFFFF"
    on-surface-container: "#111111"
    surface-nested: "#E5E5EA"
    on-surface-nested: "#111111"
    surface-muted: "#636366"
    on-surface-muted: "#FFFFFF"
  dark:
    surface: "#000000"
    on-surface: "#FFFFFF"
    surface-container: "#1C1C1E"
    on-surface-container: "#FFFFFF"
    surface-nested: "#2C2C2E"
    on-surface-nested: "#FFFFFF"
    surface-muted: "#AEAEB2"
    on-surface-muted: "#000000"
```

## Typography

A single clean sans-serif family (**Inter**) unifies all headers, body copy, and tabular numeric readouts. Every ETA, countdown timer, check-in interval, and GPS coordinate uses `tabular-nums` (`font-variant-numeric: tabular-nums`) so live numbers never jitter during updates.

```yaml
typography:
  display-lg:
    fontFamily: "Inter"
    fontSize: 40px
    fontWeight: 700
    lineHeight: 46px
    letterSpacing: -0.8px
    fontFeature: "tnum"
  display-lg-mobile:
    fontFamily: "Inter"
    fontSize: 32px
    fontWeight: 700
    lineHeight: 38px
    letterSpacing: -0.6px
    fontFeature: "tnum"
  headline-lg:
    fontFamily: "Inter"
    fontSize: 34px
    fontWeight: 700
    lineHeight: 40px
    letterSpacing: -0.6px
  headline-lg-mobile:
    fontFamily: "Inter"
    fontSize: 28px
    fontWeight: 700
    lineHeight: 34px
    letterSpacing: -0.5px
  headline-md:
    fontFamily: "Inter"
    fontSize: 22px
    fontWeight: 600
    lineHeight: 28px
    letterSpacing: -0.3px
  title-lg:
    fontFamily: "Inter"
    fontSize: 18px
    fontWeight: 600
    lineHeight: 24px
    letterSpacing: -0.2px
  title-md:
    fontFamily: "Inter"
    fontSize: 16px
    fontWeight: 600
    lineHeight: 22px
    letterSpacing: -0.1px
  body-lg:
    fontFamily: "Inter"
    fontSize: 16px
    fontWeight: 400
    lineHeight: 24px
    letterSpacing: 0px
  body-md:
    fontFamily: "Inter"
    fontSize: 14px
    fontWeight: 400
    lineHeight: 20px
    letterSpacing: 0px
  label-lg:
    fontFamily: "Inter"
    fontSize: 15px
    fontWeight: 600
    lineHeight: 20px
    letterSpacing: 0px
  label-md:
    fontFamily: "Inter"
    fontSize: 13px
    fontWeight: 500
    lineHeight: 18px
    letterSpacing: 0px
  label-sm:
    fontFamily: "Inter"
    fontSize: 12px
    fontWeight: 600
    lineHeight: 14px
    letterSpacing: 0.2px
```

## Layout & Spacing

Mobile-first layout anchored by a `20px` outer screen padding and `20px` to `24px` vertical section gaps. Desktop views (such as the Live Contact Status & Safety Console) expand to a centered max-width grid (`1200px`) with `24px` gutters.

```yaml
spacing:
  gutter-xs: 4px
  gutter-sm: 8px
  gutter-md: 12px
  gutter-lg: 16px
  outer: 20px
  section: 24px
  section-lg: 32px
```

## Elevation & Depth

Zero borders (`Border.all` / `border`) and zero heavy drop shadows. Hierarchy is established purely through tonal surface contrast (`#F2F2F7` canvas beneath `#FFFFFF` elevated cards in light mode; `#000000` canvas beneath `#1C1C1E` elevated cards in dark mode). Sticky bottom navigation bars and floating map controls use frosted glass (`backdrop-blur-md` with 12px blur and translucent surface tint) to separate from scrolling content and map tiles.

## Shapes

Consistent, generous corner radii step down smoothly from outer cards to nested containers and interactive buttons.

```yaml
rounded:
  button: 12px
  nested: 14px
  card: 20px
  full: 9999px
```

## Motion & Micro-interaction

Interactions are crisp, immediate, and tactile—paired with light haptic feedback (`HapticFeedback.lightImpact()`) on primary interactions and smooth bouncing scroll physics (`BouncingScrollPhysics`). Animations strictly affect `transform` and `opacity`.

```yaml
motion:
  state-change:
    duration: 120ms
    delay: 0ms
    timingFunction: cubic-bezier(0.2, 0, 0, 1)
  surface-enter:
    duration: 240ms
    delay: 0ms
    timingFunction: cubic-bezier(0.2, 0, 0, 1)
```

## Voice & Content Strategy

WaitSafe writes in a calm, direct, and honest tone. Safety copy never overpromises: it states clearly *"Contacts will be alerted if you miss a check-in"* and never *"You are protected."* Action labels use clear verb phrases (*"Start Journey"*, *"I'm Safe"*, *"I've Arrived"*, *"Send Emergency Alert"*). Timestamps, ETAs, and countdowns are formatted cleanly in tabular numerals.

## Components

Component implementations live as individual HTML sticker sheet files in
`components/`. Each file contains the canonical, styled HTML components with
`<!-- COMPONENT: name -->` comment markers. Read each file before use.

- **Badge** → `@components/badge.html` — `badge-numeric`, `badge-dot`
- **Button** → `@components/button.html` — `button-primary`, `button-icon`, `button-with-icon`
- **Card** → `@components/card.html` — `card-elevated`, `card-action`, `card-interactive`, `card-interactive-2`
- **Input Field** → `@components/input-field.html` — `input-field-text`, `input-field-icon`
- **Tabs** → `@components/tabs.html` — `tabs-horizontal`, `tabs-with-icon`
