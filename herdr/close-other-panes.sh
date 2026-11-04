#!/bin/sh
# Close every pane in the focused tab except the focused one.
herdr pane list | python3 -c '
import json, subprocess, sys
panes = json.load(sys.stdin)["result"]["panes"]
cur = next((p for p in panes if p["focused"]), None)
if cur:
    for p in panes:
        if p["tab_id"] == cur["tab_id"] and p["pane_id"] != cur["pane_id"]:
            subprocess.run(["herdr", "pane", "close", p["pane_id"]])
'
