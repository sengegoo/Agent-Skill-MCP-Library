---
name: ui-design-system-router
description: UI Design System Router. Own skill shipped with Agent Skill & MCP Library; user-directed, no telemetry, no auto-install.
---

# UI Design System Router

Own skill, written 2026-12-29 in own words after the user approved intake of
the six-design-system summary (@jackluos3lpo on X). Official public
design documentation was the reference; no third-party code, guideline
text, fonts, icons, or brand assets were copied or installed.

## Rule: one system per project, never mix

Before styling a surface, route it to exactly ONE system by platform
and density, record the choice, then apply only that system's spacing
base, touch targets, grid, and token roles. Mixing spacing bases or
component idioms from two systems in one surface is a defect.

## Diversion table

- iPhone / iPad / Mac native feel -> Apple Human Interface Guidelines.
  Touch targets at least 44x44pt; respect safe areas; content first,
  chrome defers.
- Android / Google-ecosystem / cross-platform consumer -> Google
  Material Design. 8dp spacing rhythm, color roles, larger touch
  targets (48dp class).
- Windows / Office-adjacent tools -> Microsoft Fluent. 4px spacing
  base; note fonts/icons carry separate Microsoft terms.
- Data-heavy enterprise back office -> IBM Carbon. Dense tables,
  strict grid, deep theme tokens; Apache-2.0 code, IBM trademarks
  excluded.
- Collaboration / issue-tracking style product -> Atlassian Design
  System. 8px spacing; its license is restrictive — use as a
  reference for Atlassian-adjacent work, do not adapt its assets.
- React admin panel / dashboard, fast delivery -> Ant Design. 8px
  spacing base, 24-column grid, MIT code; replace its default brand
  color with the project's own.

## Workflow

1. Classify the surface (platform, density, audience) and pick one
   system from the table; state the pick and why in one line.
2. Derive spacing, radius, type scale, and touch targets from that
   system only; express them as project tokens (theme variables),
   not scattered literals.
3. Motion and components come from the library's UI-motion shelf
   (ui-ux-frontend) as a separate layer — check license per library
   (MIT vs MIT+Commons Clause) before any dependency is added.
4. Verify on the real device width: no horizontal scroll, targets
   reachable, text readable; report verified vs unverified honestly.

## Safety / license gate

- Guideline text, brand assets, fonts, and icons are never copied;
  rules are restated in our own words.
- Adding any component library is a per-project decision after a
  license + dependency check (flag = ban). Nothing auto-installs.
- Non-commercial-licensed material (e.g. CC BY-NC-SA) is reference
  only: never installed, never shipped commercially.
