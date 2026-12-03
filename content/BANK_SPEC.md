# Mind30 practice bank spec

Purpose: a large, graded practice pool that makes the learner exam-ready across psychology (degree/licensing-exam
style, e.g. EPPP/GRE Psychology/BPS-style knowledge), counselling skills, professional social engineering and
defence, judgement/EQ, and job interviews for security, counselling/psychology and people roles.
Follow the ethics section of `content/CONTENT_SPEC.md` (authorised SE only; no working attack material; crisis = escalate/refer).

## Files
One file per category: `content/bank/<category>.json`. `content/bank/index.json` lists file names (no `.json`) in
display order. Valid JSON. Run `python3 scripts/check_content.py` after every change.

```json
{
  "category": "foundations",
  "title": "Foundations: brain, learning, memory, cognition",
  "group": "Knowledge",          // "Knowledge" | "Skills" | "Interview"
  "about": "1-2 sentences: what this area covers and where it is tested",
  "tips": ["Short exam technique tip", "..."],
  "seconds": 60,                 // default seconds per question in timed mocks
  "questions": [
    {
      "id": "fnd-001",           // unique across the whole bank: <prefix>-<3 digits>
      "type": "mcq",
      "level": 1,                // 1 easy, 2 medium, 3 hard (aim ~30% / 45% / 25%)
      "passage": "optional shared text: a vignette, transcript, email, study summary (use \n for lines)",
      "q": "The question",
      "options": ["A", "B", "C", "D"],   // 3-5 options
      "answer": 2,               // index of correct option; spread evenly across positions
      "why": "Explanation that teaches the concept (and why the tempting wrong answer is wrong)",
      "day": 5                   // optional: Mind30 day that teaches it
    },
    {
      "id": "beh-001",
      "type": "open",            // interview questions (self-graded against a rubric)
      "level": 2,
      "q": "Tell me about a time you had to calm down an upset person.",
      "asks": "What the interviewer is really testing (1 sentence)",
      "points": ["Rubric point 1", "point 2", "point 3", "point 4"],   // 3-6 points
      "model": "Model answer (80-180 words, first person, STAR for behavioural)",
      "avoid": "Common mistake that loses marks"
    }
  ]
}
```

## Quality rules
- Exactly one defensibly correct answer per MCQ. Wrong options = real misconceptions and popular myths.
- Accurate to mainstream evidence (cite researcher/year in the "why" where useful). No invented studies or stats.
- Mix question styles: definitions are the minority; most should be applied (vignettes, "which best explains",
  "what should the counsellor say next", "which red flag", "which study design", "what is the flaw").
- No length cue: wrong options must be as specific and as long as the correct one. Check with
  `python3 scripts/check_option_lengths.py <category>` (correct option longest in at most 35% of items,
  and more than 1.3x the longest wrong option in at most 5%).
- Text only. Original items (never copy published exam questions).
- IDs never change once written. Add new questions with new ids.

## Categories, id prefixes, groups and target counts (total >= 1,150)
Knowledge
- foundations (fnd) 100 · development-personality (dev) 70 · social-influence (soc) 100 ·
  clinical-disorders (cln) 90 · therapy-approaches (thp) 90 · research-methods (res) 70 ·
  social-engineering (se) 100 · se-defence (def) 70
Skills
- counselling-skills (csk) 60 (client statement -> best/worst response) · situational-judgement (sjt) 70
  (ethics, workplace, counselling and security dilemmas) · critical-thinking (crt) 50 (evaluate psychology
  claims, pop-psych, study flaws) · emotional-intelligence (eiq) 50 · work-negotiation (wrk) 50 ·
  spot-the-manipulation (spt) 50 (read a message/call/conversation, name the tactic or the red flag)
Interview (type "open")
- interview-behavioural (beh) 50 · interview-counselling (icc) 40 · interview-security (ise) 40 ·
  interview-people (ipp) 30
