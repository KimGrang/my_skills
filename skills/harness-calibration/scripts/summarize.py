"""Summarize ab-bench.sh stream-json logs: cost, turns, output tokens, tool calls."""
import collections, glob, json, os, sys

for path in sorted(glob.glob(os.path.join(sys.argv[1], "*.jsonl"))):
    tools, result, hook = collections.Counter(), {}, False
    for line in open(path):
        try:
            d = json.loads(line)
        except ValueError:
            continue
        if d.get("subtype") == "hook_response":
            hook = True
        if d.get("type") == "assistant":
            for c in d["message"].get("content", []):
                if c.get("type") == "tool_use":
                    name = c["name"]
                    if name == "Skill":
                        name += ":" + c["input"].get("skill", "?")
                    tools[name] += 1
        if d.get("type") == "result":
            result = d
    u = result.get("usage", {})
    print(f"{os.path.basename(path)[:-6]:12} cost=${result.get('total_cost_usd', 0):.3f} "
          f"turns={result.get('num_turns')} out={u.get('output_tokens')} "
          f"hook={'y' if hook else 'n'} {result.get('subtype')} tools={dict(tools)}")
