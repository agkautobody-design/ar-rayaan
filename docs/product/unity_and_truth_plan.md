# Unity and truth: whole-app plan (owner ask, 7 Dec 2026)

Owner: "The whole application needs to be built on the truth. Allah is one. Ar-Rayaan must unite Muslims, not say you are Shia, you are Nation of Islam. Help, reunite, show the experience, track unity. More than just unity."

Reading of the ask: unity + truth + learning + practice + service as the spine of the app, not one screen.

## Principles
1. Users are Muslims. The app never asks or shows a sect label for a person.
2. Shared foundation stated plainly with sources: one Allah, Muhammad ﷺ final messenger (33:40), one Qur'an, one Kaaba, five pillars.
3. No fake unity: the app does not say every belief is the same. It does not endorse a new prophet or anything placed beside Allah. It treats every person with respect and invites them in.
4. Where scholars differ, say so, with sources, and never rank groups.
5. No takfir, no sect abuse (already in community rules).
6. Every claim sourced; scholar review (both traditions where possible) is a launch blocker.

7. Owner clarification (7 Dec): the app's own home is Hanafi (confirm: Hanafi school vs hanif/Ibrahim's pure monotheism). It says so openly, never judges or ranks people, encourages everyone, looks at all views and shows what is legitimate by strength of evidence (Qur'an, authentic Sunnah, scholarly difference, weak or no source). Judge claims, never persons.

## Sourcing standard (owner, 7 Dec; confirms Hanafi school)
Allowed sources only: Qur'an; the Prophet's confirmed teachings (authentic hadith, named collection + number); Hanafi books and scholars cited to book and chapter. Not allowed: media, hearsay, viral posts, unsourced claims. Every claim carries a checkable citation and an evidence grade; no real confirmation means held back. Other schools shown with their evidence, for study not judgement. Entries are "drafted from cited sources, awaiting scholar review" until a qualified Hanafi scholar signs off (launch blocker).
New unit U9: content audit that flags any user-facing claim lacking a citation, plus a test to keep it that way.

## Audit findings on main (7 Dec)
- Good: Hadi "sunni-shia" answer is neutral, cites 3:103 and 49:10 (hadi_core_data.dart). Community rules ban takfir; sectarian report reason exists.
- Gap 1: Hadi says it "answers from the Sunni tradition" and offers only the four Sunni schools (madhhab.dart, hadi_screen.dart). Shia users get no Ja'fari option in Hadi or Zakat; Ja'fari exists only as a prayer-time method. Needs an inclusive "tradition" framing and scholar-reviewed Ja'fari content, or an honest scope line.
- Gap 2: no Hadi answer for Nation of Islam (only routing mentions Ahmadiyya etc.). Needs a respectful, factual entry (history, Malcolm X, W. D. Mohammed 1975, why mainstream Sunni and Shia scholars reject Fard-as-God and a post-Muhammad messenger) plus "how to know" guidance.
- Gap 3: no "What unites us" experience; nothing shows shared practice.
- Gap 4: no unity tracking.

## Build list (each unit finished or reverted; draft PRs, owner locks renders)
U1. "What unites us" screen: shahada, pillars, Qur'an, Kaaba, each with source; reachable from Home and Academy. Elder-mode safe.
U2. Hadi entries: Nation of Islam, Ahmadiyya, "which Islam is right / how do I know", "why so many groups"; all with sources, "ask a scholar" close, no verdicts on persons.
U3. Inclusive scope: replace "Sunni tradition" wording with an honest scope note; add Ja'fari school option where content exists, else say so plainly.
U4. Neutral options everywhere differences exist (prayer method, school), no judgement text.
U5. Unity tracker: anonymous worldwide counts (prayers, Qur'an pages, good deeds today). OWNER DECISION: needs backend, privacy review, no names, no sect.
U6. Sweep: any copy that labels or divides people; add a test that fails on sect-ranking words in user-facing strings.
U7. Beyond unity: pair each unity theme with action (daily dua for the ummah, charity/service deed, learn-one-thing) so it is practice, not slogans.

U3 (revised). Scope note: "Hanafi by default; other schools and traditions shown with their evidence."
U8. Evidence grade label (established / scholars differ / weak or no source) used in Hadi answers, Academy and courses.

## Owner-only
Scholar review (both traditions), tracker go-ahead, any live-AI key.

## How to build the sourcing standard into the whole app (research, 7 Dec)

Already exists (do not rebuild): CI gates for Qur'an refs vs assets/quran/quran.json and quote text (tool/quran_ref_check.py), hadith citation verdicts (tool/hadith_check.py, tool/hadith_verdicts/), support-pack validator with evidenceLevel, daily-content check, scholar review register (6890 open items), ScholarReviewNote widget (lib/app/core/scholar_review.dart, ~64 files), V3Step label/source/review, story sourceLabel/sources, quiz source/evidence.

Real gaps:
1. No shared evidence grade. Three different vocabularies: V3 label [Established]/[Interpretive]/[Reflection], story sourceLabel, support-pack evidenceLevel. Nothing maps to the owner's three grades.
2. Missing citations: Hadi core (CoreEntry has no source field; ~600 entries, sources only inside answer prose), Feelings (24), Health then_now/khutbahs/topics (19), static school pages (Seerah, History, Hisn, Hajj-Umrah, Hadith school), hadith_quiz grade, ~half of V3 steps.
3. No Hanafi book+chapter format or checker; no bundled hadith collection (only hand-made verdicts), so numbers cannot be verified offline.
4. Existing gates catch malformed refs, not MISSING refs.
5. No scholar sign-off anywhere (kScholarSignoffs empty).

Design (one vocabulary, one widget, one gate):
- D1 EvidenceGrade enum: established | scholarsDiffer | weakOrNoSource (+ pending-review flag, separate from grade). Map existing labels onto it in one file (lib/app/core/evidence.dart) so old data keeps working.
- D2 EvidenceChip widget: grade + tappable citations (ayah, hadith, Hanafi book) + review state. Built by extending ScholarReviewNote, so every screen that has the note gets it. Render in V3 step renderer, story reader, Hadi answers, quizzes, daily cards.
- D3 Citation format: "Qur'an 3:103", "Bukhari 1", "Hidayah, Kitab al-Salah, ch. N". Add Hanafi book+chapter parser and a verdict file (tool/hanafi_verdicts/) modelled on hadith_verdicts.
- D4 Gate for MISSING: new tool/evidence_check.py that walks every content file and fails CI when a claim-bearing item has no citation or grade, with a ratchet baseline (current gaps listed, count may only go down). Add to pr-check.yml with the others.
- D5 Backfill in order of reach: Hadi core structured sources, V3 steps (the-path first, 35% filled), Feelings, Health, school pages. Anything that cannot be sourced is held back, not shipped.
- D6 Sign-off: fill kScholarSignoffs only from a real named Hanafi scholar review; chip shows "Reviewed by <name>, <date>" only then.
- D7 Hadi: answer verifier already limits replies to cited source text; add rule that every claim carries a grade chip.

Order: D1, D2, D4 (ratchet) first, so the standard is enforced before backfill; then D5 by reach; D3 and D6 need owner input (Hanafi books list, scholar).
