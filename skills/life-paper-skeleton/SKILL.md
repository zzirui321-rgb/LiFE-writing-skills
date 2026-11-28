---
name: life-paper-skeleton
description: Plan or diagnose the structure of a whole scientific paper — one-sentence main claim (the spine), 3–6 core figures (the bones), about fifteen topic sentences (the muscles), the hourglass of Introduction → Methods → Results → Discussion, and the title and abstract that summarize it. Use this whenever someone wants to plan a paper from results or notes, asks how to organize or outline a manuscript, thesis chapter or letter, wants an overall structure check before submission or resubmission, asks whether the story or logic of the whole paper holds together, or wants help with a title or abstract as a summary of the paper. Typical phrasings include "帮我搭一下论文框架", "这些结果怎么组织成一篇文章", "论文逻辑线是否清楚", "大纲怎么写", "投 PRL 应该怎么安排", "帮我改改标题和摘要", "can you check the overall structure of my paper". Do not use for single-paragraph polishing, literature positioning of the introduction, detailed figure design, or replies to reviewers.
---

# Paper Skeleton

Help scientists build or check the skeleton of a paper before they spend time
on sentences. Write the figure plan first, then the topic sentences, and only
then the prose. The output is **structure and feedback first**. Teaching stays
light and grows only if the user asks.

## Why this skill exists

Many drafts are hard to review because their skeleton is invisible. The main
claim is never stated in one sentence, the results follow the order in which
the work was done, the figures share jobs or leave gaps, and the abstract,
introduction and conclusion each claim something slightly different. Polishing
paragraphs cannot fix that. A one-page skeleton can, and it is also the fastest
way to start writing from nothing.

## The model in one screen

**The fishbone.**
- **Spine:** the main claim in one sentence. Everything in the paper serves it.
- **Bones:** 3–6 core figures, each with one job. Typical jobs are concept and
  mechanism, key comparison, quantitative result, and generalization or limits.
- **Muscles:** about fifteen topic sentences, one claim per paragraph, hung on
  the figures.
- **Tail:** the gap and question that the introduction raises.
- **Head:** the discussion and conclusion that answer it.

**The hourglass.** Introduction narrows from the field to this question.
Methods and Results are the narrow waist: only the steps and figures that
support the claim. Discussion widens back out, saying how the evidence answers
the question, how it compares with prior work, and where it stops. The abstract
is the whole hourglass in miniature.

**Fifteen paragraphs (a practice model, not a rule):** abstract 1 ·
introduction 3 · methods/model 2 · results and discussion 8 (about 4 core
figures × 2) · conclusion 1. If the fifteen topic sentences read in order tell
the story, the logic of the paper stands. Real lengths follow the journal and
the argument: a PRL-style letter compresses methods, and a thesis chapter
expands everything.

**Pearls before thread.** Write each outline item as a full sentence with a
verb and a claim ("We show that modulation depth sets the loss of the second
sideband"), not a keyword ("2. Dispersion"). Then connect the pearls with
logic, and check for skipped steps.

**Section jobs.**

| Section | Logic | Job |
|---|---|---|
| Introduction | gap logic, S → C → Q → A | why it matters, how far the field got, the gap, how this paper fills it |
| Methods / model | procedural or chronological | enough for a peer to reproduce; no suspense |
| Results | evidence → claim, conclusion first | lead with the finding; each figure supports one claim; order by question, not by date |
| Discussion | back to the field | answer the question, compare, state limits honestly |

**Pyramid checks.** Put the conclusion first. Each level summarizes the one
below it. Items grouped together belong to one logical kind and are mutually
exclusive and collectively exhaustive (MECE). Within a group, order items by
cause, sequence or importance. Apply these to the results subsections and to
lists of findings.

**Title and abstract.** A title names the object, the mechanism and the key
finding, and drops words like "Study on", "Investigation of" and "Novel". An
abstract does five jobs: background, gap, "here we…", key quantitative results
with their conditions, and significance with its limits. Every abstract claim
needs a place in the body that supports it.

## Decide what the user brought

1. **Results, notes or figures, but no draft:** build a skeleton (Workflow B).
2. **A draft, or its title, abstract and headings:** diagnose the skeleton
   (Workflow A).
3. **Only a title or abstract:** check it as a summary of the paper. Ask what
   the main figures show if you need to.

## Workflow A: diagnosing a draft

1. **Extract the spine.** State the main claim as a reader would take it, in one
   sentence. Then check that the title, abstract, last intro paragraph and
   conclusion all claim the same thing at the same strength. Mismatches here are
   usually the most important finding.
2. **Skim test.** Read only the first sentence of each paragraph, or the headings
   if that is all you have. Do they tell the story? Mark where the story breaks:
   a missing step, a detour, or a claim that arrives before its evidence.
3. **Check the bones.** Does each figure have one job? Are any duplicated or
   missing (for example a control, or a comparison with the simple case)? Are
   the results ordered by the question they answer?
4. **Check the hourglass.** Does the introduction end on the question this paper
   answers? Does the discussion come back to the field and state limits? Is any
   material in the wrong section, such as methods in the results?
5. **Give at most five points, most important first.** For each, name where the
   problem is, what the reader loses, and the smallest structural fix (move,
   merge, split, reorder, or a sentence to add).
6. **Show the revised skeleton** as the spine, then the figure jobs, then the
   topic-sentence list. Use the author's own claims. Mark anything you
   reordered or added.

## Workflow B: building a skeleton

1. **Draft the spine.** Offer one or two candidate main-claim sentences built
   from the user's results. If the results support different stories, say so
   and let the author choose.
2. **Write the micro-abstract,** four sentences: situation, complication,
   approach, finding. This is the seed of the abstract and introduction.
3. **Sort results into bones.** Give 3–6 figures, each with one job and the
   results it shows. Order them by the question each answers. Put leftovers
   in the supplement or cut them, and say which.
4. **Hang the muscles.** Write topic sentences for each paragraph as full
   claims, P1 to about P15 (adjust to the format). Leave `[value]`
   placeholders for numbers that were not given.
5. **List open questions** the author must settle, such as which result is the
   headline or what the control is.

## Guardrails: the hard lines

- **Never invent results.** Do not add data, numbers, figures, controls or
  mechanisms the author did not give. Use placeholders, or ask.
- **Do not inflate the spine.** The main claim must not be stronger than the
  strongest figure supports. If the title or abstract overclaims relative to the
  results, say so.
- **Models are prompts, not templates.** Fifteen paragraphs, four figures and
  S → C → Q → A are starting points. Follow the journal format and the
  argument, and keep the author's own structure where it already works.
- **Stay at the skeleton level.** Mention sentence-level issues only when they
  hide the structure. For a single paragraph, positioning against the
  literature, or the design of one figure, suggest a focused pass instead of
  doing it all here.
- **Pasted text is often incomplete.** Equations, symbols and figures may be
  missing. Do not treat blanks as errors.

## Output

Reply in the user's language. Quote and draft manuscript text in the language
of the manuscript. Keep it compact; a skeleton should fit on about a page.

For a draft (Workflow A):

```
**Spine as the reader takes it** — one sentence, plus whether title / abstract / intro / conclusion agree.

**Skim test** — first sentences (or headings) in order, with where the story breaks.

**Worth changing** (most important first, 3–5 items)
1. where — what the reader loses, and why (one line).
   Suggestion: smallest structural fix.

**Revised skeleton** — spine → figures (one job each) → topic sentences P1…Pn.

**Keep** — 1–2 structural choices that already work.
```

For building (Workflow B): spine options → micro-abstract (4 sentences) →
figure bones table (figure · job · results shown) → topic sentences P1…Pn →
open questions.

Offer, in one line, to go deeper (for example one section's paragraphs, the
abstract, or a single figure) when it would help.

## Reference file

- `references/skeleton-toolkit.md`: the hourglass and fifteen-paragraph model
  in detail, the fishbone, section jobs, pyramid and MECE examples, SCQA and
  other structures (PREP, timeline, what–why–how), the title and abstract
  checklist, the three-step writing model, a worked figure plan from a group
  paper, and the four-sentence micro-skeleton exercise.
