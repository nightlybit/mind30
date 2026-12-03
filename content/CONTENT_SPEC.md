# Mind30 content spec

Learner: a programmer (works in cybersecurity and is moving toward oil & gas) who knows **nothing formal** about
psychology. Goal after 30 days: a deep, accurate, professional-grade understanding of **human psychology in all its
scopes** (biological, cognitive, developmental, social, personality, clinical, cultural, organisational, forensic),
**therapy and counselling skills**, and **professional social engineering** (authorised red-team work AND defence),
so they can read people, help people, influence ethically, spot manipulation, speak the vocabulary with
psychologists, therapists and security teams, and interview for roles in these fields.

## Non-negotiable ethics (apply everywhere)
- **Therapy**: teach real skills and real evidence, but be honest that practising as a therapist/psychologist
  requires supervised training and a licence (e.g. HCPC/BPS in the UK, state licensure + APA-accredited
  programmes in the US, Medical and Dental Council of Nigeria / Nigerian Psychological Association context).
  Skill drills are for everyday conversations, peer support and self-practice, never "treat your friend's PTSD".
  Whenever suicide or self-harm comes up: the right move is to take it seriously, ask directly and calmly, stay
  with the person, and connect them to professional/crisis help. Never teach anyone to manage risk alone.
- **Social engineering**: always framed as **authorised** professional work (signed scope, rules of engagement,
  get-out-of-jail letter) or as **defence**. Explain techniques at the level taught in public courses and books
  (Hadnagy, Mitnick, SANS SEC 467-style, NIST/CISA guidance): psychology, pretext design, call structure, OSINT
  categories, reporting. Do NOT provide working phishing kits, credential-harvesting code, malware, scripts that
  target real organisations or real people, or step-by-step guides to bypass a specific real product's security.
  Every SE day must include the legal/ethical line and the defender's view. Real cases only when well documented.
- **Influence/persuasion/manipulation**: teach it so the learner can use influence ethically and recognise and
  resist manipulation (dark triad, coercive control, cult tactics, scams). Never coach coercion or abuse.

## Style rules (very important)
- Write for a smart layman. Every technical word explained the first time, with an everyday analogy.
- Bite-sized: each card body 40-110 words. Short sentences. No walls of text.
- Always teach the *why* and *how professionals think*, not only the *what*.
- Evidence first, honestly. Say how strong the evidence is. Flag famous findings that failed to replicate or were
  criticised (ego depletion, power posing, Stanford Prison Experiment critiques, Kitty Genovese "38 witnesses"
  myth, microexpression/lie-detection limits, learning styles, MBTI's weak validity, Maslow pyramid as drawn,
  10% brain myth, "left/right brained"). Bust myths explicitly.
- Real names, real studies, real dates: Pavlov, Skinner, Bandura (Bobo doll 1961), Milgram (1963), Asch (1951),
  Zimbardo (1971) + critiques (Le Texier 2018), Loftus & Palmer (1974), Kahneman & Tversky, Bowlby, Ainsworth,
  Harlow, Piaget, Erikson, Festinger (1957), Cialdini (1984), Rogers, Beck, Ellis, Linehan, Hayes, Miller &
  Rollnick, Seligman, Dweck, Big Five (McCrae & Costa), HM (Henry Molaison), Phineas Gage (1848), Open Science
  Collaboration (2015) replication project, DSM-5-TR (2022), ICD-11. Social engineering: Kevin Mitnick, RSA 2011,
  Twitter 2020 phone-spear-phishing, Uber 2022 MFA fatigue, MGM Resorts 2023 help-desk vishing, Arup Hong Kong
  2024 deepfake video call (about US$25 million), Coalfire Iowa courthouse arrest 2019, Business Email Compromise
  (FBI IC3 report figures, dated), pig-butchering/romance scams, Nigerian "419"/Yahoo-boys context, Frank Abagnale
  (note his claims are disputed). Do not invent studies, numbers, cases or quotes. When unsure, say "about" + year.
- Global view with African/Nigerian examples where they genuinely fit (culture, collectivism, stigma of mental
  illness, traditional healing, scams), plus US/UK/Europe/Asia.
- Light markdown inside strings: **bold**, `code`, \n line breaks. No HTML.

## File format
One file per day: `content/days/dayNN.json` (two digits). Must be valid JSON (`python3 -m json.tool FILE`).

```json
{
  "day": 7, "week": 1,
  "title": "Short catchy title",
  "theme": "Area (e.g. Cognitive, Social, Clinical, Therapy skills, Social engineering)",
  "minutes": 45,
  "mindset": "One sentence mental shift (e.g. 'Memory is not a recording - it is a reconstruction you rebuild every time')",
  "cards": [ { "title": "Card title", "body": "40-110 words, layman, with an analogy." } ],
  "dives": [ {
      "name": "Concept / theory / technique",
      "analogy": "Everyday analogy in 1-2 sentences",
      "how": ["Step 1 of how it really works", "Step 2", "Step 3"],
      "thinking": "How an expert thinks about it: what they notice first, what question they ask, their rule of thumb",
      "risks": "What goes wrong: misuse, myths, failure modes, warning signs",
      "best": "Best practice: how good professionals use it ethically"
  } ],
  "story": { "title": "Real study/case/event + year", "body": "60-120 words: what happened, why, the lesson (and any critique)." },
  "hunt": "A 'spot the problem' scenario (60-120 words): a therapy transcript, a study claim, a workplace exchange, an email, a phone call. Ask 'What is the problem?' Then 'Answer:' with the explanation.",
  "lab": {
    "title": "Case lab title", "goal": "What you will be able to do",
    "steps": ["Plain step", "Plain step"],
    "numbers": [ { "label": "What we analyse", "calc": "e.g. base rate 1% x sensitivity 90% ... or a short transcript/table", "explain": "What it means in plain words" } ],
    "answer": "The worked answer / what you should have found"
  },
  "tech": {
    "title": "Skill drill: short title",
    "why": "40-90 words: the real-life skill and why it matters",
    "lang": "drill",
    "code": "The practice script: numbered steps, sample phrases, or a short dialogue to rehearse (<= 25 lines, plain text)",
    "explain": "How to practise it today safely and what good looks like"
  },
  "terms": [ { "term": "Cognitive dissonance", "def": "Layman definition (1-2 sentences)", "use": "Example sentence a pro would say" } ],
  "quiz": [ { "q": "Question", "options": ["A", "B", "C", "D"], "answer": 0, "why": "Why that is correct" } ],
  "talk": { "scenario": "A supervisor / client / CISO / interviewer asks you X", "model": "A model professional answer (3-5 sentences) using today's terms" },
  "reflect": "Journal question applying today to your own life"
}
```

Counts per day: 5-7 cards, 1-3 dives, 1 story, 1 hunt, 1 lab (2-6 steps, 0-4 numbers), 1 tech (skill drill),
5-7 terms, 4-5 quiz questions (vary the correct index; plausible wrong options; test understanding/judgement),
1 talk, 1 reflect. Terms must be unique across the course (Recall uses term as its key): check other days first
with `grep -il '"term": "X"' content/days/*.json`. Validate with `python3 scripts/check_content.py`.

## 30-day outline
Week 1 - How minds work
1. What psychology really is: science of mind & behaviour, the map of fields (biological, cognitive, developmental, social, personality, clinical, counselling, health, I/O, forensic, cultural, neuro), scientist-practitioner, psychologist vs psychiatrist vs counsellor vs coach, myths, how this course connects to therapy & social engineering
2. Brain, body & stress: neurons, neurotransmitters (dopamine, serotonin, GABA, cortisol, oxytocin - and the myths), brain regions (amygdala, hippocampus, prefrontal cortex), Phineas Gage, HM, nervous system, fight/flight/freeze/fawn, HPA axis, why stressed people get manipulated more easily
3. Perception, attention & consciousness: sensation vs perception, top-down processing, attention limits, inattentional/change blindness (Simons & Chabris 1999), sleep, altered states, why magicians and social engineers exploit attention
4. Learning & habits: classical & operant conditioning, reinforcement schedules (variable ratio = slot machines/social media), punishment problems, observational learning (Bandura), habit loops, behaviour change
5. Memory: sensory/working/long-term, encoding, retrieval, forgetting curve, spacing & testing effect, reconstructive memory, false memories (Loftus), eyewitness errors, trauma & memory debates
6. Thinking, decisions & biases: System 1/2, heuristics (availability, representativeness, anchoring), framing, loss aversion, overconfidence, confirmation bias, sunk cost, debiasing, base rates
7. Emotion & motivation: what emotions are (theories), universality debate (Ekman vs constructionist Barrett), emotion regulation strategies, motivation (self-determination theory, intrinsic/extrinsic), emotional intelligence and its evidence

Week 2 - People, groups & influence
8. Development across the lifespan: Piaget, Vygotsky, Erikson, attachment (Bowlby, Ainsworth, Harlow), adult attachment styles, adolescence, ACEs, ageing
9. Personality & intelligence: trait approach, Big Five, HEXACO, Dark Triad, MBTI critique, personality stability, IQ & g, multiple-intelligences critique, psychometrics (reliability/validity)
10. Conformity, obedience & roles: Asch, Milgram (and replications), Stanford Prison Experiment + critiques, bystander effect (Darley & Latane; Genovese myth), deindividuation, authority as a social engineering lever
11. Attitudes, attribution & prejudice: cognitive dissonance, fundamental attribution error, self-serving bias, stereotypes, in-group/out-group (Tajfel), contact hypothesis, implicit bias evidence debate
12. Influence & persuasion: Cialdini's 7 principles, elaboration likelihood model, foot-in-the-door, door-in-the-face, nudges, ethics line between persuasion and manipulation, recognising manipulation tactics (gaslighting, love-bombing, DARVO)
13. Communication, body language & lies: verbal/nonverbal/paraverbal, rapport, active listening, what the evidence says about detecting lies (~54% accuracy, Bond & DePaulo 2006), cognitive-load interviewing, baselines, myths of "tells"
14. Culture & the mind: WEIRD samples, individualism/collectivism, honour/face, high/low-context communication, culture & mental illness expression, African/Nigerian views of mental health and stigma, working across cultures

Week 3 - Mental health & therapy
15. Mental health & diagnosis: what a disorder is, DSM-5-TR & ICD-11, biopsychosocial model, diathesis-stress, stigma, prevalence (dated), assessment tools (PHQ-9, GAD-7), the limits of labels
16. Anxiety, depression & trauma: panic, GAD, phobias, OCD, major depression, PTSD/complex PTSD, how they're maintained, what treatments work (and how well)
17. Psychosis, mood, personality & addiction: schizophrenia, bipolar, personality disorders (BPD, ASPD, NPD), eating disorders, substance use & addiction models, ADHD & autism (neurodevelopmental)
18. How therapy works: common factors, therapeutic alliance, Dodo bird debate, evidence-based practice, stepped care, medication vs therapy, what a first session looks like, case formulation (5 Ps)
19. CBT in depth: cognitive model (Beck), automatic thoughts, cognitive distortions, thought records, behavioural activation, exposure & response prevention, homework, Socratic questioning
20. The other therapies: psychodynamic, person-centred (Rogers' core conditions), DBT, ACT, schema therapy, EMDR, family/systemic, motivational interviewing, group therapy, evidence for each
21. Counselling skills & ethics: microskills (OARS: open questions, affirmations, reflections, summaries), empathy vs sympathy, silence, boundaries, confidentiality & its limits, dual relationships, suicide-risk conversation basics and referral, supervision, burnout & self-care

Week 4 - Social engineering: attack & defence (authorised, professional)
22. The psychology of social engineering: why humans are the attack surface, the influence principles + biases mapped to attacks, the SE attack cycle, famous cases (Mitnick, RSA 2011, Twitter 2020, Uber 2022, MGM 2023), cost data (dated)
23. OSINT & pretexting: what OSINT is, categories of public information, ethics and law of collection, building a believable pretext, staying within scope, how defenders reduce their OSINT footprint
24. Phishing, vishing, smishing & deepfakes: anatomy of a lure, BEC, MFA fatigue, help-desk vishing, call structure for authorised tests, deepfake voice/video (Arup 2024), measuring campaigns properly (report rate > click rate)
25. Physical social engineering: tailgating/piggybacking, impersonation, uniforms and props, authority & urgency in person, authorised physical tests, legal risks (Coalfire Iowa 2019), what good physical security culture looks like
26. Running a professional SE engagement: scoping, rules of engagement, authorisation letters, legal and ethical limits (no shaming, no real harm, care with sensitive pretexts), tooling categories, evidence handling, reporting & debriefing, certifications and careers
27. Defending people - the human firewall: awareness training that works vs that doesn't, verification procedures (call-back, code words), just culture, reporting, insider threat psychology, scams on individuals (romance, pig butchering, sextortion, 419), protecting family and yourself

Final stretch - The professional's view
28. Research methods & statistics: experiments vs correlation, sampling, validity, p-values, effect sizes, confidence intervals, replication crisis & open science, how to read a paper and spot pop-psychology nonsense
29. Psychology at work: organisational psychology, leadership, motivation at work, teams & psychological safety (Edmondson), feedback, conflict, negotiation basics, selection & psychometric tests, career paths in psychology, counselling, HR/people analytics and security awareness
30. Capstone: build a case formulation from a vignette, design an ethical SE assessment and its report, run a mock interview, and write your 90-day mastery roadmap

Bonus (open anytime)
31. Mastering yourself: resilience, self-regulation, sleep & exercise evidence, self-compassion, growth mindset (and its replication caveats), habits, mental-health first aid for yourself and when to get help
32. Negotiation, crisis negotiation & forensic psychology: BATNA, principled negotiation (Fisher & Ury), FBI Behavioral Change Stairway Model, tactical empathy, criminal profiling evidence (weak), psychopathy (PCL-R), interrogation vs PEACE interviewing, false confessions
33. Interview mastery: STAR for behavioural questions, clinical/counselling interviews, security/SE interviews, people-role interviews, case questions, ethics dilemmas, how to stay calm and win
