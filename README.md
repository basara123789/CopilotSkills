# CopilotSkills — Offline-first VS Code GitHub Copilot Agent Skills

A curated, **deduplicated set of 21 active Agent Skills** for VS Code GitHub Copilot. All active `SKILL.md` files and their linked local Markdown references are stored under `.github/skills/` for local discovery.

## GoodUI Free integration

- `goodui-free` — an independently authored offline-first Copilot Skill for the free GoodUI shadcn/React catalog. The Skill is installed at `.github/skills/goodui-free/SKILL.md`.
- `goodui/manifest.json` presently lists **zero downloaded original components**. A guarded sync tool exists at `scripts/sync_goodui_free.py`, which requires network access once and accepts only allowlisted free items.
- Example: `python scripts/sync_goodui_free.py --name resource-timeline`; review and commit `goodui/free/` and the updated manifest afterward. Copying registry JSON does **not** install npm dependencies.
- Paid/Pro GoodUI content is excluded. Consult GoodUI terms and component licenses before redistributing assets.

## Active skills

| Skill | Core tasks | Source |
|---|---|---|
| `goodui-free` | GoodUI free UI reference and component integration (no original components yet vendored) | independently authored |
| `frontend-ui-engineering` | UI components, responsive design, interaction | addyosmani |
| `code-review-and-quality` | Code review and quality gates | addyosmani |
| `debugging-and-error-recovery` | Root cause analysis, regression fixes | addyosmani |
| `performance-optimization` | Profiling and optimization | addyosmani |
| `security-and-hardening` | Security reviews and secure code | addyosmani |
| `ci-cd-and-automation` | Tests, builds and deployment pipelines | addyosmani |
| `documentation-and-adrs` | Technical docs and architecture decisions | addyosmani |
| `python-testing-patterns` | pytest, mocking and Python test coverage | wshobson |
| `python-error-handling` | Python exceptions, validation and recovery | wshobson |
| `e2e-testing-patterns` | Playwright / Cypress E2E testing | wshobson |
| `wcag-audit-patterns` | WCAG accessibility auditing | wshobson |
| `react-state-management` | React client and server state | wshobson |
| `game-feel` | Game juice: hit-stop, screen shake, easing, feedback timing | independently authored |
| `free-ui-resources` | Offline-first UI component resources (vendored MIT components in `vendor/componentry/`) | independently authored |
| `design-reference-extraction` | Extract DESIGN.md contracts from references; imitation (copy-study) training; audit AI-look anti-patterns | independently authored |
| `motion-ui-components` | Animated UI/text patterns: split-text, shine, spotlight, marquee, magnetic, border beam, aurora, text-generate, moving border, 3D tilt, lamp glow, dock/bento (zero-dependency) + dnd-kit drag-and-drop sortable patterns (MIT, npm packages must be pre-fetched for intranet) | independently authored |
| `programmatic-video-numbers` | 15 number-presentation techniques for Remotion-style video + Whisper subtitle note | independently authored |
| `ai-video-director` | AI short-video directing: storyboard, character identity locking, real box-art rule, tool/cost gates, voice/subtitles, subtitle motion & text-exit vocabulary | independently authored |
| `quant-research-patterns` | Paper-trading research discipline: backtest hygiene, multi-role research desk, intel filtering (research only, no live orders) | independently authored |
| `ponytail` | Lazy senior dev mode: YAGNI ladder, smallest complete change, review/audit modes; game-feel polish exempt from cuts | DietrichGebert (MIT, vendored) |

**Optional archived originals** in `vendor/` (NOT auto-loaded as skills):
- `browser-testing-with-devtools` — requires Chrome DevTools MCP integration; do not activate without installing/configuring the corresponding MCP server.
- `code-review-excellence` — overlaps with the selected `code-review-and-quality`, intentionally inactive.

## Use in VS Code

Open this repository in VS Code and select GitHub Copilot **Agent** mode. It can discover the 21 skills from `.github/skills/`.

For **another project**, copy the desired skill directory (including its `references/` directory, if any) into that project's `.github/skills/`. A separate repository is **not automatically available** to a different workspace.

Suggested requests:
- "Use the python-testing-patterns skill to write regression tests for my Flask route."
- "Use the frontend-ui-engineering skill to create an accessible dashboard."
- "Use debugging-and-error-recovery to diagnose this traceback, then run tests."

These are locally stored instructions and examples. GitHub Copilot **model inference itself may still require online service access**. Browser automation, testing, CI integrations, and other tools mentioned by a skill also need to be available in the target environment.

## Structure

```text
.github/skills/               # 21 active, distinct Skills
  performance-optimization/references/optimization-patterns.md
  security-and-hardening/references/hardening-patterns.md
  python-testing-patterns/references/advanced-patterns.md
vendor/                       # 14 preserved original Skills and two MIT licenses
selected-upstream.json        # Upstream origin and file paths
scripts/vendor_upstream.py    # Optional future refresh (online only)
```

## Intranet sync (offline deployment)

Download the `main` ZIP from GitHub, mirror-overwrite the local
`copilotskills` folder with it, then run `.\install.ps1 -User`
(if execution policy blocks it, copy `.github/skills/` manually).
After syncing, verify loading by asking Copilot:
"motion-ui-components 裡 split-text reveal 的 stagger 間隔與 easing 是什麼？"
(stagger 0.02–0.04s, cubic-bezier(0.22,1,0.36,1)) and
"programmatic-video-numbers 裡 count-up 的 easing 與 duration 建議是什麼？"
(easeOutExpo, 0.8–1.2s) and
"design-reference-extraction 的臨摹訓練法六步驟是什麼？"
(看 → 拆 → 臨摹復刻 → 對照差異 → 抽成感覺/參數 → 原創套用) and
"motion-ui-components 裡 3D card tilt 的最大傾角與 aurora 背景透明度上限是多少？"
(tilt ≤8deg, aurora ≤0.35, brand colors only, no purple-pink) and
"ai-video-director 裡桌遊盒圖的硬規則是什麼？宸希髮型定版是哪個？"
(real box art composited in post, blank box in generation, ask user if
no official box art; 宸希 shoulder-length short hair, decided 2026-12-21). and
"ponytail 的 YAGNI 階梯順序是什麼？套在遊戲手感上什麼不能砍？"
(need to exist → already in codebase → stdlib/platform → installed
dependency → one line → minimum code; hit-stop/squash/easing feel polish
is a requirement, never cut, lite level for game work).
Skill count after sync: **21**.

## License & attribution

The original upstream content is reproduced under the respective MIT licenses, retained in:
- `vendor/addyosmani/agent-skills/LICENSE`
- `vendor/wshobson/agents/LICENSE`

Original sources: [addyosmani/agent-skills](https://github.com/addyosmani/agent-skills), [wshobson/agents](https://github.com/wshobson/agents). `ponytail` is vendored from [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) under MIT (Copyright (c) 2026 DietrichGebert); the full license text is retained at the end of `.github/skills/ponytail/SKILL.md`. `vendor/` preserves all 14 chosen upstream Skills. Their 13 active counterparts have been copied unchanged from the selected sources, plus their three identified linked reference Markdown files.

Other projects considered, **not copied**: [msitarzewski/agency-agents](https://github.com/msitarzewski/agency-agents) (MIT), [anthropics/knowledge-work-plugins](https://github.com/anthropics/knowledge-work-plugins) (Apache-2.0 top level), and [anthropics/claude-quickstarts](https://github.com/anthropics/claude-quickstarts) (MIT).

No automatic updates are enabled. New upstream changes should be reviewed before synchronization.
