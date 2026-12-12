#!/usr/bin/env bash
# Claude Code status line - remaining context + rate-limit view.
# Managed by the "statusline-setup" agent.
# Shows: "Context N% left · 5h N% left · weekly N% left" (100 - used).
# Segments whose fields are absent are omitted.
# Colors: label cyan; % green >=50, yellow 20-49, red <20.
# Uses python3 for JSON parsing (jq is not installed on this machine).

exec python3 -c '
import sys, json
try:
    d = json.load(sys.stdin)
except Exception:
    d = {}
parts = []
R = "\033[0m"
def seg(label, v):
    v = max(0, min(100, float(v)))
    c = "\033[1;32m" if v >= 50 else ("\033[1;33m" if v >= 20 else "\033[1;31m")
    return "\033[1;36m{}\033[0m {}{:.0f}%{} \033[2mleft\033[0m".format(label, c, v, R)
cw = d.get("context_window") or {}
rem = cw.get("remaining_percentage")
if rem is None and cw.get("used_percentage") is not None:
    rem = 100 - float(cw["used_percentage"])
if rem is not None:
    parts.append(seg("Context", rem))
rl = d.get("rate_limits") or {}
for key, label in (("five_hour", "5h"), ("seven_day", "weekly")):
    used = (rl.get(key) or {}).get("used_percentage")
    if used is not None:
        parts.append(seg(label, 100 - float(used)))
print(" \033[2m·\033[0m ".join(parts))
'
