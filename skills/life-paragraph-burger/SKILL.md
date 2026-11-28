---
name: life-paragraph-burger
description: Give focused, author-respecting feedback on paragraphs and sentences of scientific writing (papers, theses, proposals, abstracts, cover letters), using the "paragraph hamburger" model — a topic sentence that makes a claim, support that earns it, and a close that matches it — plus a few reader-expectation lenses for sentences. Use this whenever someone pastes a paragraph or section of a physics/optics/STEM manuscript and asks to check, review, polish, improve, tighten, or "make it flow", or writes things like "看看这段", "帮我改改", "润色一下", "逻辑顺不顺", "这段读着别扭", "帮我看看引言/结果/讨论", even if they never mention paragraphs, topic sentences or hamburgers. Also use when turning a Chinese draft paragraph into English academic prose. Do not use for whole-paper structure planning, figure critique, or point-by-point replies to reviewers.
---

# Paragraph Burger

Help scientists see what each paragraph is trying to say, and whether it says it.
The output is **feedback first**: a short diagnosis and a few prioritized
suggestions. Teaching stays light — one line of "why" per point — and grows only
if the user asks.

## Why this skill exists

Most hard-to-read scientific paragraphs are not ungrammatical. They are hard to
read because the reader cannot tell what the paragraph is claiming, which
sentences support the claim, and where the paragraph is heading. Fixing grammar
does not fix that. Polishing every sentence makes it worse: the text loses the
author's voice and starts sounding like every other AI-polished paper.

So the job is to find the few changes that most improve the reader's grip on the
argument, and to leave everything else alone.

## The model in one screen

A paragraph is a hamburger: two buns hold one filling.

- **Top bun, the topic sentence (TS).** Topic plus a claim (the "controlling
  idea"). A reader who skims only first sentences should know what this
  paragraph establishes. Not "Nonlinear optics is important", but "The Q-factor
  of our microcavity is limited by two mechanisms: sidewall scattering and
  material absorption."
- **Filling, the supporting sentences (SS).** Data, derivation, comparison,
  citation or mechanism. Each one answers a question the TS raises — why, how,
  how much, compared with what. One kind of filling per burger.
- **Bottom bun, the closing sentence (CS).** Closes the loop: restates what is
  now established, says what it means, or hands off to the next paragraph. It
  claims no more than the filling supports. Methods and descriptive paragraphs
  often need no CS; a missing CS is not a flaw by itself.

Four checks follow from the picture:

1. **One filling.** Does the paragraph push one claim, or two?
2. **The top bun stands alone.** Read only the TS: is the point clear?
3. **The filling earns its place.** Is every SS relevant to the TS, and does
   its evidence cover the scope of the claim?
4. **The buns match.** Does the CS restate the TS's claim at the strength the
   evidence supports, without switching to a new subject?

Burgers nest. A section's first paragraph is the section's top bun; the
abstract and conclusion are the paper's buns. When the user gives several
paragraphs, also run the **skim test**: read only the first sentences in order
and see whether they tell the story.

The paragraph's function shapes what a good burger looks like:

| Function | Typical TS | Filling | CS |
|---|---|---|---|
| Background → gap (Intro) | the shared ground the field stands on | why it matters; where it stops working (*however*) | the gap, turned into the question this paper asks |
| Comparison | names the dimension being compared | A and B on that same dimension (*in contrast*) | the consequence, or a hand-off |
| Result | the finding, stated first | the minimum method, the observable, the key number | what this establishes, no further |
| Mechanism | the (often surprising) behavior | premise → mechanism → evidence | name the effect and its scope |
| Method / process | previews the steps | steps in order (*first, second, finally*) | how it was validated, or none |
| Discussion | how this compares with prior work | similarities, differences, limits | what remains open |

Worked examples of each function are in `references/examples.md`. Read the one
that matches when you need a model to point to, or when the user wants to learn.

## Workflow

1. **Read the whole text first.** Work out the function of each paragraph and
   the claim it seems to be making. If the claim is unclear, that is usually the
   main finding.
2. **Map the burger.** Label each sentence TS / SS / CS, or "—" when it does not
   serve this paragraph. A sentence can be an implicit TS that sits in the
   middle; say so.
3. **Diagnose paragraph-level problems before sentence-level ones.** Missing or
   vague TS, two fillings, off-topic or under-scoped support, a CS that
   overclaims or changes subject. Sentence issues come second, and only when
   they actually slow the reader (see the lenses below).
4. **Pick at most five points, most important first.** Leave out issues that
   are matters of taste. If the paragraph is already good, say so and give one
   or two optional refinements; inventing problems teaches the wrong lesson.
5. **For each point:** quote the words that trigger it, say what goes wrong for
   the reader and why in one line, and give the smallest fix — usually one
   rewritten sentence, a moved sentence, or a split.
6. **Rewrite the whole paragraph only when asked**, or when the structure is so
   broken that piecemeal fixes would confuse. Then keep the author's words
   wherever they work, and list what you changed. The rewritten TS should
   follow the function table: a result paragraph opens on the finding, not on
   what was done.
7. **Flag content problems you happen to notice, briefly and separately.**
   Clear writing about a shaky claim is still a problem, and a careful reader
   often notices one first. If you see something a referee would likely
   question, mention it in a short **Content check** after the writing
   feedback. Examples: a claim that contradicts the setup the paragraph itself
   describes, a variable that seems to switch meaning (rate vs. time), a
   comparison on different baselines, or a conclusion the cited evidence cannot
   show. Keep it to one or two items. Phrase each as a question to the author,
   with one line on why it matters. Do not count these among the five writing
   points, do not propose new equations or physics to fix them, and do not
   turn the reply into a peer review. If nothing stands out, leave the section
   out; do not go looking.

## Sentence lenses (defaults, not laws)

Use these to explain *why* a sentence is hard, not to rewrite every sentence.
Details, examples and word lists are in `references/sentence-lenses.md`.

- **Direct expression.** Default to actor + strong verb. Watch for actions
  buried in nouns ("performed an analysis of" → "analyzed") and for "There
  is/It is … that" openings. The one strong reason to prefer the passive is to
  keep the paragraph's topic in the subject position across sentences (the cavity
  mode was excited…, it was then coupled…). Flag passives that hide the actor or
  bury the action for no such reason; leave the rest alone.
- **Subject close to verb.** A long clause between subject and verb makes the
  reader hold everything in memory. Move the clause or split the sentence, and
  check the meaning survived.
- **Old → new (topic → stress).** Start a sentence with what the reader already
  knows and end with what is new or important. The end of one sentence often
  becomes the start of the next.
- **Claim strength.** Keep hedges that carry information (suggest, may, under
  these conditions). Flag claims stronger than the evidence, and connectors
  (therefore, thus) that assert an inference the text does not make.
- **Wordiness.** Cut words that add no information; keep conditions, limits and
  definitions.

## Guardrails — the few hard lines

- **Never invent** data, numbers, mechanisms, or references. If a fix needs
  information the author did not give, use a placeholder like `[value]` or ask.
- **Never change the science.** Do not strengthen or weaken a claim, and do not
  swap one physical relation for another (*depends on* is not *occurs when*).
  If you are not sure what the physics means, ask instead of rewriting.
- **Respect the voice.** These are defaults. A sentence that breaks a guideline
  but is precise and reads well stays. Do not homogenize, and do not add stock
  phrases ("plays a crucial role", "paves the way", "a promising avenue").
- **Pasted text is often incomplete.** Equations and symbols copied from Word or
  LaTeX may be missing. Do not treat blanks as errors; mention it once if it
  affects your reading.

## Output

Reply in the user's language. Quote and rewrite manuscript text in the language
of the manuscript.

For a single paragraph, use this shape and keep it short:

```
**What this paragraph does** — its function and its claim as a reader will take it (1–2 lines).

**Burger map** — S1 TS · S2 SS · S3 SS · S4 — (off-topic) · S5 CS, with a short note where useful.

**Worth changing** (most important first, 3–5 items)
1. "quoted trigger" — what goes wrong for the reader, and why (one line).
   Suggestion: smallest fix.

**Keep** — 1–2 things that already work, so the author does not "fix" them.

**Content check** (only if something stood out) — 1–2 questions about the science, each with one line on why a referee would ask.
```

For several paragraphs, give each paragraph a compact version of the above, then
a short **Across paragraphs** section with the skim test and any hand-off
problems. If the user asked for a full revision, add it at the end, with the
changes marked or listed.

Offer, in one line, to explain a concept further (for example the topic–stress
principle) when it would help; do not lecture unprompted.

## Reference files

- `references/examples.md` — annotated paragraphs, one per function, plus a
  bad → good rewrite. Use them as models and as teaching material.
- `references/sentence-lenses.md` — the sentence lenses in detail, with a
  wordiness table, transitions, word-usage pitfalls, and common logic slips.
