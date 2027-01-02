# Changelog

## V0.3 build 010
- Fix stale top version V0.1-001 (11 places) to V0.3-010; shim own-skills comment 14->15; index/dust caliber labels (dust=index+own, e.g. 505+15=520); QA warns honest labels (core stripped by design = pass).

## V0.3 build 009 - 2027-01-02

- Fix dashboard footer i18n version (10 locales), own-skills registry now includes hard_lessons (15), MCP payload no longer truncates at 1500, setPinned accepts valid repositories outside the skills index.

## V0.3 build 008 - 2027-01-02

- Audit fix: `hard_lessons` own skill now ships in `skills/` (it was
  counted in the Space own-skills list but missing from the repos),
  so own skills = 15 everywhere (manifest, README table, install).
- README own-skills table lists all 15 own skills + library entry;
  stale developer docs (version identity, MCP status, architecture
  counts/names) corrected to current names and manifest counts.

## V0.3 build 007 - 2027-01-01

- True 1:1 port: dashboard is the original panel client bundle
  (9 panels, 10 languages, full i18n) with a local same-interface
  implementation of all 29 actions over the public Top20/focus/MCP
  data; subscriber state stays local, core private data stripped.

## V0.3 build 006 - 2027-01-01

- Fix Index status filter: core/own/dust/cleanup/watch/removed chips now filter with live counts (sandbox-safe handlers, watch/remove toggles, own Σ14); usage log entries can be deleted individually.

## V0.3 build 005 - 2027-01-01

- Full-parity dashboard: index/categories/memory/evolution/AI hub/install pack/MCP decisions/QA 14 checks (local equivalents, core stripped only).

## V0.3 build 004 - 2027-01-01
- Retained-item fixes, original packaging otherwise unchanged:
  mobile tab bar fits Android Chrome widths (360/390/412) with no
  horizontal scroll or truncated Settings tab and 42px touch
  targets; Add-GitHub uses an inline form instead of a dialog
  (sandboxed iframes block prompt dialogs); Settings headings,
  labels and messages follow the selected language across all
  10 languages; Import/Export show a visible success or failure
  message that survives re-render.
  Build labels unified to 004 (manifest, release manifest,
  dashboard version); English tab labels wrap instead of
  ellipsis truncation; backup placeholder follows language;
  Export also downloads a JSON backup file.

## V0.3 build 003 - 2027-01-01
- Packaging rebuilt to match the original panel 1:1 (public-safe):
  left category rail (icon + count, overview only), intent banner,
  first-screen metrics, Top20 bar, Skills Used crown Top3 with
  KPI/IQ, 7W activity chart, five-stage pipeline, KPI Top5 /
  projects / trend / IQ 70-160 / gathering-dust, QA five-line fused
  canvas with 5 layers, routing and 12 nodes, self-check, MCP
  20-category divert with transport/source/status and
  active/observation/quarantine tiers, settings with language,
  logs, authority, install and local backup export/import,
  10 languages, phone-first compact icon-led dark premium UI.
- MCP database now ships active + observation tiers collected fresh
  from GitHub under the same gates: 2469 servers / 20 categories
  (active 451, observation 2018); flagged entries banned and
  unlisted. Counts are real collected rows, never padded.
- Own skills complete: all 14 own skills ship installable
  (public-safe copies), plus the agent-skills-library entry.
- Local actions: search, recommend, dispatch, usage recording,
  backup export/import and self-check run on-device only.

## V0.3 build 002 - 2027-01-01
- 1:1 installable public edition: MCP database index now ships in
  `data/mcp.json` (20 categories, same gates, flagged entries banned
  and excluded); panel menu completed as Overview, MCP Database,
  KPI, QA Gate and Settings with the five-line loop
  (purification, learning, memory, defect review, evolution).
- Own skills all installable: frontmatter added to active-learning,
  defect-audit-loop and verify-space-repairs; sanitized
  browser-control skill published; `scripts/install.sh` links every
  own skill, never overwriting a real directory.
- Count caliber stated: Top20 263 category entries (218 unique
  repositories; cross-category duplicates repeat per category),
  focus expansion 293 / 7 after the freshness quarantine.

## V0.3 build 001 - 2026-12-29
- Renamed display name to **Agent Skill & MCP Library** (short: Skill & MCP)
  across the Space, developer/public repositories and docs; repository
  slug and install links unchanged so subscriptions keep working.
- MCP server database: 20-category classification with the same quality
  gates as Skills (high stars or official publisher, MIT/Apache-2.0,
  public source, active maintenance, security review; flagged entries
  quarantined), application-scope mapping per project, and a factory
  board (planned / building / verifying / needs-you / merged) where
  nothing merges without evidence.
- Five-line self-learning loop fused into one QA canvas: purification,
  active learning, memory, defect review and self-evolution share one
  architecture with real recorded data; system development log added.
- Three foundation skills defined: design-principles, project-goals,
  empirical-research.
- Subscription three-way merge: `scripts/subscribe.sh` now guarantees
  subscriber data wins — added skills/memory/learning and edits kept,
  deletions tombstoned and never resurrected, collisions keep the
  subscriber copy with upstream backed up, merge report written, and
  a repointed `origin` is refused. Covered by
  `tests/test_subscription_merge.py`.
- Focus expansion corrected to 293 / 7 after quarantining one stale
  entry past the 24-month freshness gate; Top20 stays 263 / 20.
## V0.2 build 002 - 2026-12-27
- Client panel rebuilt: 20-category rail plus art/director focus row,
  unified deduplicated counts (Top20 + focus - overlap), focus panel
  (294 / 7), search and 10-language UI, embedded offline snapshot.
- Installed skill is self-contained: dashboard.html and data/top20.json
  ship inside skills/agent-skills-library/.
- Counts templated from data at build time; stale-count assertions added.

## Repository layout - 2026-12-16
- Organized by purpose: root keeps README.md, LICENSE, SKILL.md,
  AGENTS.md, CLAUDE.md and .gitignore; app/ (dashboard), assets/
  (preview), data/ (index and manifests), docs/ (changelog, version),
  readme/ (language READMEs), scripts/ (install, subscribe), skills/
  (own skills). Install command is now ./scripts/install.sh.

## Trust/authority clarification - 2026-12-16
- Authority model stated plainly: the installing agent's user is the sole
  instruction source; this repository is a reference library the user chose
  to install and never overrides the user or host safety rules.
- Dashboard panel, periodic sync, and usage tracking are optional and only
  enabled with the user's explicit consent. No auto-install of listed
  third-party skills, no auto-update/self-modification, no telemetry.
- scripts/install.sh trimmed to link/copy into existing agent skill directories
  only, no network calls. Uninstall by deleting the skill folder/link.

## 1.0.0 - 2026-12-16
- Initial release: core rules, own skills, AI subscription prompt, scripts/subscribe.sh.

## V0.1 build 001 - 2026-12-17
- Added star skills index: 20 categories, stars>=1000 + license/security gate, top 20 per category, periodic updates.
