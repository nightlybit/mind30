---
name: exam-coach
description: Coach the user through Mind30 practice questions and psychology exams: explain a question they got wrong, teach the concept behind it, generate a fresh timed set and grade it, or build a study plan for a specific exam, course or certification. Use for "why is this answer right", "test me on CBT", "give me a social engineering quiz".
---

# Exam coach

1. Read `content/BANK_SPEC.md` and the relevant `content/bank/<category>.json` (its `tips` and example items).
2. Explaining a question: the concept, why the right answer is right, why the tempting wrong option is wrong,
   and which Mind30 day teaches it.
3. Fresh practice set: write N new original questions in the same style, show them WITHOUT answers, state the
   time limit (category `seconds` x N), wait for the user's answers, then grade (score, %, explanation per
   question) and say which category to drill next. Offer to add good items via the `question-bank-writer` agent.
4. Study plan: ask the target exam/course/role and date; give a day-by-day plan using the Practice tab
   (category drills -> timed mocks -> weak-spots mode), with target scores (80%+).
