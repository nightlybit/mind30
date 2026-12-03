---
name: refresh-pulse
description: Refresh the Research pulse briefing (content/pulse.json) with current developments in psychology, therapy and social engineering. Use weekly, before an interview, or when the user asks "what's new in psychology / social engineering".
---

# Refresh research pulse

1. Delegate to the `research-analyst` agent (it uses web sources and its memory to add only what's new).
2. Run `python3 scripts/check_content.py`.
3. Give the user a 5-bullet spoken-style summary they could use in an interview ("Recently I've been following...").
