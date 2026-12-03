# Mind30: from zero to expert in the human mind in 30 days

Learn **psychology in all its scopes**, **therapy and counselling skills**, and **professional social engineering**
(authorised red-team work and defence) in 30 days of bite-sized steps. Mind30 is a sister app to
[Cyber30](https://github.com/nightlybit/cyber30) and [Petro30](https://github.com/nightlybit/petro30), built on
the same engine. It runs on **Linux**, **Android** and **the web (Vercel)**, all sharing your progress.

> **Ethics first.** Mind30 teaches real therapy skills for everyday conversations, peer support and your own
> growth. Practising as a therapist or psychologist requires supervised training and a licence. Social-engineering
> content is for **authorised** engagements (signed scope and rules of engagement) and for **defence** only.
> If you or someone you're with is in crisis, contact local emergency services or a crisis line.

## What's inside
- **Path**: 30 days + 3 bonus lessons, in 2–4-minute steps: mindset → micro-lessons → deep dives (how it works,
  how an expert thinks, what goes wrong, best practice) → landmark study or real case → spot-the-problem → case lab →
  **skill drill** to practise on real people today → quiz → vocabulary → "talk like a pro" drill → journal.
  - **Week 1 · How minds work**: the field and its myths, brain/body/stress, perception and attention, learning
    and habits, memory, decisions and biases, emotion and motivation.
  - **Week 2 · People, groups & influence**: lifespan development and attachment, personality and intelligence,
    conformity and obedience, attitudes and prejudice, influence and persuasion (and manipulation), communication,
    body language and the truth about lie detection, culture.
  - **Week 3 · Mental health & therapy**: diagnosis (DSM-5-TR/ICD-11), anxiety, depression and trauma, psychosis,
    mood, personality and addiction, how therapy works, CBT in depth, the other therapies (person-centred, DBT, ACT,
    psychodynamic, EMDR, MI, systemic), counselling microskills, ethics and risk.
  - **Week 4 · Social engineering, attack & defence**: why humans are the attack surface, OSINT and pretexting,
    phishing/vishing/deepfakes, physical tests, running a professional engagement and report, building a human
    firewall and protecting family from scams.
  - **Final stretch**: research methods and statistics (and the replication crisis), psychology at work and careers,
    capstone (case formulation + SE assessment + mock interview + roadmap).
  - **Bonus**: mastering yourself, negotiation/crisis negotiation/forensic psychology, interview mastery.
- **Practice**: 1,150+ graded questions in 18 categories. Knowledge (foundations, development & personality,
  social influence, clinical, therapy approaches, research methods, social engineering, SE defence), Skills
  (counselling responses, situational judgement, critical thinking, emotional intelligence, work & negotiation,
  spot the manipulation) and Interview (behavioural, counselling/psychology, security/SE, people roles) with model
  answers and rubrics. Modes: Quick 10, per-category, timed, four timed mock exams, weak spots, interview drill.
- **Cases**: branching "you make the call" cases: a first counselling session, a client's disclosure, an
  eyewitness interview, a gaslighting colleague, an authorised help-desk vishing test, a deepfake CFO call, getting
  stopped on a physical test, a relative in a romance scam, a crisis negotiation, and more. Plus the
  **Research pulse** briefing on what's new.
- **Recall**: spaced-repetition flashcards and a searchable glossary for every term.
- Streaks, XP, levels (Curious Mind → Mind Expert), reminders, dark/light themes, backup export/import.

## Use it

**On the web (Vercel)**: open the deployed site and tap *Add to Home screen* / *Install app*.

**On Linux**
```bash
./install.sh
```
Starts the server at login and adds **Mind30** to your app menu. To try without installing: `python3 server.py`,
then open http://localhost:8750. (Cyber30 uses 8730 and Petro30 8740, so all three can run together.)

**On Android**
```bash
./android/build.sh        # creates Mind30.apk with all content bundled (JDK 17+, Android SDK in ~/Android)
```
Or download `Mind30.apk` from the latest [GitHub release](https://github.com/nightlybit/mind30/releases).

## Deploy to Vercel
The repo is a ready Vercel project (`vercel.json`): the build (`scripts/vercel_build.sh`) publishes `web/` as a
static site with the lessons under `/content`. No Node or framework needed.
1. In Vercel: **Add New → Project → Import** `nightlybit/mind30` and click **Deploy** (settings come from `vercel.json`).
2. Optional cloud sync: add environment variables `SUPABASE_URL` and `SUPABASE_PUBLISHABLE_KEY`, and redeploy.

Without them the web app keeps progress in the browser on that device.

## Cloud sync (optional)
Uses the same Supabase project as Cyber30 and Petro30, in its own table:
1. Run `supabase/schema.sql` in the Supabase SQL editor (creates `mind_records` + `mind_sync`).
2. In Authentication → URL Configuration add redirect URLs `http://localhost:8750/**`, your Vercel URL
   (`https://<your-site>.vercel.app/**`) and `app.mind30://auth`.
3. Locally, `web/config.js` holds the project URL and **publishable** key (`window.MIND30_CLOUD`); on Vercel use the
   environment variables above.

## Claude Code helpers
Agents in `.claude/agents/` (each keeps memory in `.claude/agent-memory/`):
- **curriculum-writer** writes and refreshes lessons to `content/CONTENT_SPEC.md`.
- **question-bank-writer** grows and audits the practice bank (`content/BANK_SPEC.md`).
- **interview-coach** runs live mock interviews, grades your answers and remembers your weak spots.
- **scenario-designer** builds cases (`content/SCENARIO_SPEC.md`).
- **research-analyst** refreshes the Research pulse from current sources.
- **app-qa** tests the app.

Skills (type them in Claude Code inside this folder): `/mock-interview`, `/exam-coach`, `/grow-bank`,
`/new-lesson`, `/new-scenario`, `/refresh-pulse`, `/check-content`, `/build-apk`.

## Files
| Path | What |
|---|---|
| `server.py` | Local server + SQLite sync + desktop reminders (Python stdlib only) |
| `web/` | The app (vanilla JS PWA) |
| `content/days/` | Lessons (`dayNN.json`) |
| `content/bank/` | Practice question bank |
| `content/scenarios/` | Cases |
| `content/pulse.json` | Research pulse briefing |
| `scripts/check_content.py` | Content validator: run after every change |
| `scripts/vercel_build.sh` | Vercel static build |
| `scripts/make_icons.py` | Draws the app icons (Pillow) |
| `android/` | Gradle-free Android build |
| `supabase/schema.sql` | Cloud sync table |
| `data/` | Your local database and access key (private, never committed) |

## Licence
Personal learning project. Content is original and written for education; cited studies and cases belong to
their authors.
