# Ui-UX-nova

A portable agent skill that helps coding agents design, audit, and polish web and mobile interfaces: hierarchy, typography, color, spacing, forms, interaction states, motion, accessibility, and responsive behavior — with concrete values and a verification step instead of vague advice.

Works with any agent that supports the [Agent Skills](https://agentskills.io) `SKILL.md` format (Claude Code, Codex, Antigravity, Gemini CLI, GitHub Copilot), plus Cursor via a generated rule.

## What's inside

```
ui-ux-nova/                  ← canonical source (edit only this)
├── SKILL.md                 ← workflow, rules with concrete values, verification, report templates
└── references/              ← loaded by the agent only when needed
    ├── tokens.md            ← starter spacing/type/color/motion tokens + contrast targets
    ├── motion.md            ← animation patterns, timing, safe reduced-motion code
    ├── checklist.md         ← single consolidated review checklist
    ├── research-workflow.md ← research-backed design process + comparison template
    ├── topics.md            ← dark mode, UX writing, loading/empty states, performance, i18n/RTL, navigation, Figma-to-code, UI code architecture, ethical design
    ├── uiverse.md           ← finding and adapting Uiverse.io components
    └── templates.md         ← template/component sources by stack + section structures per page type
└── scripts/
    └── uiverse.py           ← search the Uiverse.io open-source archive (Python 3, no dependencies)
.claude/skills/ui-ux-nova/   ← ready-to-copy copy for Claude Code
.agents/skills/ui-ux-nova/   ← ready-to-copy copy for Codex and Antigravity
scripts/                     ← install, sync, and validation scripts (PowerShell + bash)
evals/                       ← test cases to check the skill triggers and changes agent behavior
```

The skill has four modes — **focused fix**, **audit**, **build**, and **research** — and tells the agent which reference files to open for each, so only the relevant parts enter the context.

## Install

### Option 1 — install script (recommended)

From a clone of this repository:

```powershell
# Windows (PowerShell)
./scripts/install.ps1 -Target C:\path\to\your-project                # all agents
./scripts/install.ps1 -Target C:\path\to\your-project -Agent claude,cursor
```

```bash
# macOS / Linux
./scripts/install.sh /path/to/your-project               # all agents
./scripts/install.sh /path/to/your-project claude cursor
```

Supported agents and where the skill is installed in your project:

| Agent | Location |
|---|---|
| `claude` — Claude Code | `.claude/skills/ui-ux-nova/` |
| `agents` — Codex, Antigravity | `.agents/skills/ui-ux-nova/` |
| `gemini` — Gemini CLI | `.gemini/skills/ui-ux-nova/` |
| `copilot` — GitHub Copilot | `.github/skills/ui-ux-nova/` |
| `cursor` — Cursor | `.cursor/rules/ui-ux-nova.mdc` + `.cursor/rules/ui-ux-nova/references/` |

To install for your user account instead of one project, point `-Target` at your home directory for agents that support user-level skills (e.g. `~/.claude/skills`).

### Option 2 — copy manually

Copy the whole `ui-ux-nova` folder (including `references/`) into the matching location from the table above. Keep the folder name `ui-ux-nova` and the file name `SKILL.md`.

## Use

Most agents load the skill automatically when a task matches its description (building, reviewing, or polishing a UI). You can also ask explicitly:

> Use the ui-ux-nova skill to audit the checkout page.
>
> Apply ui-ux-nova and polish the settings form — focused fix only.

> Find a minimal toggle switch on Uiverse and adapt it to our settings page.

The Uiverse.io search needs Python 3 and network access the first time (`python scripts/uiverse.py sync` downloads ~25 MB into `~/.cache/ui-ux-nova/`, or `$UIVERSE_CACHE`).

If your agent doesn't discover skills automatically, tell it to read the installed `SKILL.md`.

## Contributing

1. Edit **only** `ui-ux-nova/` (the canonical source).
2. Run the sync script to update the bundled copies:
   - Windows: `./scripts/sync.ps1`
   - macOS / Linux: `./scripts/sync.sh`
3. Check that everything is valid and in sync: `./scripts/sync.ps1 -Check` or `./scripts/sync.sh --check`, then `./scripts/validate.sh` (bash).
4. Run the relevant cases in [`evals/`](./evals/README.md) with and without your change.
5. Add an entry to [`CHANGELOG.md`](./CHANGELOG.md) and bump `metadata.version` in `SKILL.md`.

CI (`.github/workflows/check.yml`) fails if the copies drift from the canonical source or the skill metadata is invalid.

## Sources and credits

The interaction principles (success confirmation, emphasis, fade and blur, elastic motion, mask reveal, staging, background blur, frequency of use, Fitts's law, Hick's law, Doherty threshold, feedback forms) and the visual rules (restrained palette, coherent style, whitespace, typographic hierarchy, Jakob's law) were first distilled from public UI/UX videos:

<!-- TODO: add the title, author, and URL of each source video. -->
- _Source videos to be credited here (title — author — link)._

Uiverse.io elements come from [uiverse-io/galaxy](https://github.com/uiverse-io/galaxy) (MIT License); the skill keeps attribution to each element's author.

Reference values come from public standards and research: [WCAG 2.2](https://www.w3.org/TR/WCAG22/), [Apple Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/), [Material Design](https://m3.material.io/), [Nielsen Norman Group](https://www.nngroup.com/) (response-time limits, usability heuristics), [web.dev Core Web Vitals](https://web.dev/articles/vitals), and [Laws of UX](https://lawsofux.com/).

## License

Original Ui-UX-nova material, including the canonical skill source and its installable copies, is licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). See [LICENSE](./LICENSE).
