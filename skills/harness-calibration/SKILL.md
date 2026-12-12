---
name: harness-calibration
description: Audit and trim the user's Claude Code harness (CLAUDE.md, settings, skills, agents, plugin hooks) for structure that costs more than it returns on current models. Use when the user asks to optimize, calibrate, audit or "unhobble" their Claude Code setup, or to redo that work on another machine.
---

Calibrate the harness: find instructions written for weaker models and replace them with goals, reasons and completion criteria. Source: "Unhobbling agent harnesses" (claude.dev/blog/unhobbling-agent-harnesses, 2026-12-08). Its benchmark is a toy, so every change here is checked by measurement, not by the article's numbers.

Done when: every finding is reported with evidence, the user has chosen which to apply, applied changes are backed up and measured, and the repo copy in `claude-config/` matches the live config.

## 1. Inventory

Read, don't assume. Collect sizes and the lines that matter:

- `~/.claude/CLAUDE.md` and any project `CLAUDE.md` / `AGENTS.md`.
- `~/.claude/settings.json`: `env`, `permissions`, `model`, `modelSettings` (effort), `enabledPlugins`, `hooks`.
- `~/.claude/skills/*/SKILL.md`: line count, `disable-model-invocation`, booster density (`grep -oE '\b(IMPORTANT|MUST|CRITICAL|NEVER|ALWAYS|EXTREMELY|ABSOLUTELY)\b' | wc -l`). Skip `skills/synced/` (claude.ai-managed).
- `~/.claude/agents/*.md`: model and tools of each fixed role.
- Enabled plugins only: find their version under `~/.claude/plugins/cache/<marketplace>/<plugin>/<version>/` (a plugin can exist under two marketplaces; match the one `enabledPlugins` marks `true`). Read `hooks/hooks.json` and every SessionStart hook's injected text, then the plugin skills' booster counts and any gate / "Iron Law" / per-step review.

## 2. Audit

Check every item in the inventory against each anti-pattern. A finding needs a file, a quoted line, and which pattern it matches.

| Anti-pattern | Looks like | Calibrated form |
|---|---|---|
| Booster | IMPORTANT / MUST / ABSOLUTELY, "1% chance → must" | Plain rule plus its reason; effort via `modelSettings.effortLevel` |
| Forced invocation | "invoke a skill before any response" | Invoke when the process fits; questions and small edits go straight to work |
| Fixed process / hard gate | Mandatory design doc, phases that must all run | Goal + why + completion criteria; prescribe order only where order matters |
| Verification ritual | Re-check every step, revert-and-rerun on every change | One check of finished work against completion criteria; revert check only for regression tests |
| Per-step review | Reviewer after every task plus a final review | One review over the whole diff at the end; per-task review only for risky work |
| Mandatory delegation / fixed specialist | "always delegate X to agent Y" | Say when delegation pays (own context, parallel work); judgment tasks stay inline |
| Reasoning scaffold | "write your reasoning in `<thinking>` tags" | Delete; native thinking covers it |
| Hidden or undersized budget | Tiny token/time limits, compaction far below the window | Real limits shown; say whether to finish fast or use the budget |
| Rule without a reason | Bare "do X" | Add one `Why:` line, or delete if it is a no-op on the current model |
| Routing bug | Pointer to a skill the model cannot invoke (`disable-model-invocation: true`) | Point at the model-invocable skill; mention the slash command as the user's shortcut |

Also note what is already calibrated, so it is kept.

## 3. Report and choose

Report findings ranked by expected cost (always-loaded and per-step items first), each with its evidence and the calibrated form. Then the user chooses. Plugin files are overwritten on update, so the usual choice for a plugin finding is an override section in `~/.claude/CLAUDE.md` (user instructions outrank skills); the alternative is disabling the plugin and keeping trimmed copies of the skills it needs.

## 4. Apply

- Back up first: `cp ~/.claude/CLAUDE.md ~/.claude/CLAUDE.md.bak-$(date +%Y%m%d)`.
- Write overrides positively (state the target behaviour), one `Why:` per rule, one place per meaning. Follow the `writing-for-agents` skill when it is installed.
- A working example of the result is this repo's `claude-config/CLAUDE.md` ("Superpowers calibration" section). Reuse it when the same plugin version is installed; [`references/known-findings.md`](references/known-findings.md) lists what it answers.

## 5. Measure

Run `scripts/ab-bench.sh <old CLAUDE.md> [reps]`: it swaps the old and current `~/.claude/CLAUDE.md` in turn, runs small tasks headless, restores the current file, and prints cost, turns, output tokens and tool calls per run. It spends real usage (about $0.2 per run on Opus), so say the run count before starting.

Read results honestly: small tasks usually show no difference, because forced-invocation and per-step-review rules mostly cost on long plans. Report "no measurable change on small tasks" as such; measure a multi-task plan only if the user accepts its cost.

## 6. Sync

Copy the changed live files into `claude-config/` (strip `autoMode` and any machine-specific path from `settings.json`), grep the copy for usernames, repo names and secrets, and commit. Push only when the user asks. If the live files are already symlinked by `claude-config/install.sh`, the edit is already in the repo: commit it.
