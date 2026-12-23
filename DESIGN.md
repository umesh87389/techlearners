---
name: TechLearners Design System
version: 3.0.0
# Source of truth: /index.html homepage + /assets/css/home-theme.css (unified override, loads last)
colors:
  dark:
    bg:
      value: "#070b10"
      type: color
    bg-deep:
      value: "#05080c"
      type: color
    surface:
      value: "#0e151d"
      type: color
    surface-2:
      value: "#141e29"
      type: color
    ink:
      value: "#eef3f8"
      type: color
    muted:
      value: "#8fa0b5"
      type: color
    accent:
      value: "#22d3ee" # Electric Cyan
      type: color
    accent2:
      value: "#34d399" # Signal Emerald
      type: color
    accent3:
      value: "#38bdf8" # Sky Blue
      type: color
    amber:
      value: "#f59e0b"
      type: color
    border:
      value: "rgba(148, 163, 184, 0.14)"
      type: color
    border-strong:
      value: "rgba(148, 163, 184, 0.28)"
      type: color
    header-bg:
      value: "rgba(10, 15, 22, 0.88)"
      type: color
    nav-bg:
      value: "rgba(10, 15, 22, 0.97)"
      type: color
typography:
  fontFamily: "Inter, system-ui, sans-serif"
  headings:
    fontFamily: "Space Grotesk, Inter, system-ui, sans-serif"
  mono:
    fontFamily: "JetBrains Mono, ui-monospace, SFMono-Regular, Menlo, monospace"
---

# Design System Guidelines

This document serves as the single source of truth for the **TechLearners** visual design system.

> Unified theme (v3.0 — Precision Tech): the homepage (`/index.html`) is the visual source of truth.
> Every other page loads `/assets/css/home-theme.css?v=tech-1` LAST to match it.
> Supersedes the previous Diwali dark purple/gold theme.

## Visual Philosophy
TechLearners uses a crisp, developer-grade dark carbon-slate aesthetic (`#070b10` / `#0e151d`) accented with **Electric Cyan (`#22d3ee`)**, **Signal Emerald (`#34d399`)**, and restrained **Amber (`#f59e0b`)**.

### Typography
* **Headings:** `Space Grotesk` with tight tracking (`-0.028em` to `-0.035em`).
* **Body Copy:** `Inter` for clean readability across long study notes and MCQs.
* **Metadata / Code / Badges / Stats:** `JetBrains Mono` for syllabus codes (`AI 417`, `IT 402`, `CS 083`), progress values, terminal search hints, and code snippets.

### Performance & Accessibility
* **Backdrop Filters:** `backdrop-filter` is disabled on screens `<= 1024px`, falling back to solid high-opacity dark slate (`rgba(10, 15, 22, 0.97)`).
* **High Contrast:** Primary buttons use `#041016` text on `#22d3ee` cyan; body copy uses `#eef3f8` and `#8fa0b5` on dark carbon slate.
* **Reduced Motion:** Respects `prefers-reduced-motion: reduce`.
* **Print:** Switches cleanly to black text on white background with chrome hidden.
