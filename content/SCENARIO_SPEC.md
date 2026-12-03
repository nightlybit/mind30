# Mind30 case scenario spec

Interactive, branching "you make the call" cases (shown in the **Cases** tab), based on real professional practice,
landmark research and well-documented events. 5-8 minutes each. The learner plays a role, reads what is said or
seen, picks choices, gets instant mentor feedback and a debrief. Follow the ethics section of
`content/CONTENT_SPEC.md`: SE cases are authorised engagements or defence; crisis cases reward staying with the
person, asking directly, and connecting to professional help.

## Files
`content/scenarios/<id>.json` (id: lowercase-with-dashes). `content/scenarios/index.json` is a JSON array of ids.

```json
{
  "id": "first-session",
  "title": "The first session",
  "area": "Counselling",
  "after": 21,                         // the Mind30 day it builds on
  "days": [18, 21],                    // days to review afterwards
  "minutes": 7,
  "role": "You are a trainee counsellor on placement, under supervision.",
  "setting": "60-120 words setting the scene (place, people, stakes).",
  "start": "n1",
  "nodes": {
    "n1": {
      "title": "optional short heading",
      "text": "40-120 words: what's happening now",
      "data": "optional: a transcript excerpt, email, chat log, call notes, as plain text lines",
      "choices": [
        { "label": "What you say or do", "next": "n2", "points": 10, "feedback": "Mentor feedback (20-60 words)" },
        { "label": "...", "next": "n3", "points": 2, "feedback": "..." }
      ]
    },
    "end-best": { "end": "best", "title": "Outcome", "text": "60-120 words" },
    "end-bad":  { "end": "bad",  "title": "...", "text": "..." }
  },
  "debrief": "80-150 words: the principle behind the best path",
  "real": "40-100 words: the real research, practice standard or event this is based on"
}
```

Rules: 3-5 decision points on the best path; 2-4 choices each; points 0-10 (10 = what a top professional does,
0 = harmful/unethical/illegal). At least one "best", one "ok" and one "bad" ending ("end": best | ok | bad).
Every `next` points to an existing node; no loops. Choices must be genuinely tempting. Ethical and safety-critical
choices reward stopping, verifying, escalating, staying in scope and seeking supervision. Facts must be accurate.
