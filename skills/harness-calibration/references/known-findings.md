# Known findings: superpowers 6.4.2, 7.0.2 and 7.1.0 (superpowers-dev marketplace)

Audited 7.0.2 on 2026-12-12, and 6.4.2 and 7.1.0 on 2026-12-13, all on Opus 5.5. All three carry the same four findings below (same hook text, `<HARD-GATE>` in brainstorming, "Iron Law" sections, per-task plus final review), so the same override applies. 7.1.0 softens the gate ("the change itself when you showed it whole, the short design doc for a small change") but it is still a gate. Re-check if the installed version is none of these.

| Where | Finding | Override in `claude-config/CLAUDE.md` |
|---|---|---|
| `using-superpowers` SessionStart hook (startup, clear, compact) | Booster + forced invocation: "1% chance … ABSOLUTELY MUST invoke", "YOU DO NOT HAVE A CHOICE" | Invoke when the process fits; questions, lookups, small edits skip |
| `subagent-driven-development` | Per-task reviewer plus final whole-branch review; implementer subagent per task | One review at branch end; per-task review only for risky tasks |
| `brainstorming` HARD-GATE | Nothing built until a design doc is approved | Routing sends only unclear-requirement work there; small edits go straight to work |
| `verification-before-completion`, `test-driven-development`, `systematic-debugging` | "Iron Law" in capitals; revert → MUST FAIL → restore on changes | One verification against completion criteria; revert check for regression tests |

Already calibrated, keep: effort set per model in `modelSettings`; short CLAUDE.md; manual-only skills marked `disable-model-invocation: true`.

Fixed in the same pass: CLAUDE.md routed to `/grill-me` and `/grill-with-docs`, which the model cannot invoke; now routes to `grilling` (+ `domain-modeling`).

Measured (2 tasks × 2 reps, `claude -p`, Opus 5.5 high): README summary and one-typo fix cost $0.17–0.18 per run before and after, same tool calls. Opus 5.5 did not over-invoke skills on small tasks even under the old hook text; the expected savings are on multi-task plans (per-step review), not measured.
