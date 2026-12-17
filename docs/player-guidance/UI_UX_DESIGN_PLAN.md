# MINDVERSE — First-Time Guidance UI/UX Design Plan

Design specifications for the interactive, game-specific first-time guidance experience.

---

## 1. Design Aesthetics & Visual Identity
The guidance UI builds directly on MINDVERSE's **iOS 27 / Cupertino Glassmorphism Design System**:
- **Background Dimming:** `Colors.black.withValues(alpha: 0.65)` backdrop with `BackdropFilter(blur: 16)` to focus player attention on guidance instructions.
- **Guidance Card:** `GlassContainer` with frosted translucency, white-rim borders, and rounded geometry (`borderRadius: 24`).
- **Typography:** `AppTypography.displayMedium` for step headers, `AppTypography.bodyLarge` for step explanations, and `AppTypography.labelSmall` for badge tags.
- **Accents:** iOS System Blue (`#0A84FF`), System Mint (`#30D158`), and Solar Amber (`#FF9F0A`) depending on the active game theme.

---

## 2. Interactive Navigation Controls
Each step of the guidance overlay provides intuitive navigation controls:
- **`Next` / `Previous` Buttons:** Step forward or backward through multi-step explanations.
- **`Skip` Button:** Allows experienced players to immediately dismiss guidance and start playing.
- **`Got It` / `Start Playing` Button:** Appears on the final step to conclude guidance and launch gameplay.
- **`Replay Instructions` Button:** Accessible anytime inside the game's Pause Modal (`PauseModal`) or AppBar action menu (`Help` icon) to review rules.

---

## 3. Step-by-Step Overlay Component Wireframe

```
┌─────────────────────────────────────────────────────────────┐
│                       DIMMED BACKDROP                       │
│                                                             │
│         ┌─────────────────────────────────────────┐         │
│         │         FROSTED GLASS CONTAINER         │         │
│         │                                         │         │
│         │  [ICON]   STEP 1 OF 3                   │         │
│         │  how to play                            │         │
│         │                                         │         │
│         │  Detailed step-by-step guidance text  │         │
│         │  explaining controls & objectives.     │         │
│         │                                         │         │
│         │  [SKIP]           [PREV]   [NEXT / GOT IT] │      │
│         └─────────────────────────────────────────┘         │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

## 4. Screen-Size Adaptability & Accessibility
- **Responsive Layout:** Scrollable step text within `GlassContainer` preventing overflow on small screens (320px width).
- **Semantics & Accessibility:** All guidance buttons (`Skip`, `Next`, `Got It`) expose semantic labels and button roles for TalkBack / VoiceOver screen readers.
- **Reduced Motion Support:** Respects system accessibility settings for step transition animations.
