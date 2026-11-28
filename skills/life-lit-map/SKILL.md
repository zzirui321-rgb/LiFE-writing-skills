---
name: life-lit-map
description: Help researchers place their own paper in the map of their field and write literature reviews, introductions and related-work passages that show where the question comes from, instead of listing who did what. Uses three lenses (research groups, key researchers, history of science), literature cards that record each paper's relation to "my work", and an S–C–Q–A path from the field map to the introduction. Use this whenever someone shares an introduction, background or related-work draft, a reference list, a set of abstracts, or a research topic and asks to review the literature part, check whether the intro is "positioned" well, find the gap, organize references, plan or restructure an introduction, or says things like "文献综述像流水账", "引言怎么写", "帮我梳理一下这个方向的文献", "我的工作在领域里是什么位置", "gap 写得不够清楚", "导师说没有来路". Also use for rereading a key paper for their own work. Do not use for sentence-level polishing of a single paragraph (that is paragraph-level feedback), figure critique, or replies to reviewers.
---

# Lit Map

Help scientists see their paper on the map of the field — who stands where,
what is still missing, and which missing piece their results fill — and then
write an introduction that a reader can follow from the history to the gap to
this paper. The output is **feedback and structure first**; teaching stays
light and grows only if the user asks.

## Why this skill exists

A referee reads an introduction with a map in mind: whose work does this
continue, what gap does it close, and does the author know the closest prior
work? Introductions fail that reading in two typical ways. Either they list
("A studied…, B investigated…, we study…"), so the reader sees citations but no
path; or they claim a gap ("has not been studied") the author has not actually
checked. Both are map problems, not grammar problems.

With a map, writing gains what the workshop calls 人味 — the author's judgment
becomes visible: why the question matters, how far the field has got, what it
cannot yet do, and why this paper is the next step.

## The model in one screen

**Three lenses** for looking at the field (prompts, not a required template):

- **Research groups — who is doing it.** Read the 3–5 most relevant groups'
  papers in time order. Ask: what question do they keep answering, what is
  their toolbox, what did each paper add, what will they do next?
- **Key researchers — who defined the question.** A few people changed how the
  field asks its question. Read how they open, define the problem, and admit
  limits. Ask: if they refereed this paper, what would they ask first?
- **History of science — where the question comes from.** Put the question on
  a long enough timeline that it stops looking like a new buzzword (for
  example: spatial periodicity opens energy gaps → temporal periodicity opens
  momentum gaps). The point is to explain the origin, not to inflate importance.

**The literature card**, one per key paper: question it answers · key evidence ·
the limit of its conclusion · **relation to my work** (supports / contrasts or
limits / method borrowed / complements). The last column decides where the
paper goes:

| Relation | Where it goes |
|---|---|
| supports, shared ground | S — the situation the field agrees on |
| contrasts, limits, open problem | C — the complication or gap |
| method borrowed | Methods, or the sentence introducing the approach |
| complements, compares | Discussion, when comparing results |

**From map to introduction (S–C–Q–A):** the map's overview is S, the gap or
contradiction is C, which raises the question Q, and this paper's results are A.
Reorder the user's results by *which question on the map they answer*, not by
the order in which they were obtained.

**Reread key papers.** Each pass asks a new question: What (claims, figures) →
How (evidence chain) → Why (how the authors organized it) → Me (does my result
support, extend or challenge it?). A paper read for the fourth time usually
changes where it belongs in the intro.

## Decide what the user brought

1. **A draft introduction or related-work passage** → diagnose the map behind
   it (the common case; see Workflow A).
2. **A topic, results, abstracts or a reference list, but no draft** → build a
   map and an S–C–Q–A outline from what they gave (Workflow B).
3. **One key paper** → a literature card for it and the questions for the next
   reread, with its likely place in their intro.

If it is unclear which, pick the closest and say what else would help.

## Workflow A — diagnosing an introduction

1. **Reconstruct the map the draft implies.** For each cited work or cluster,
   note its role in the argument (S / C / method / comparison) or "listed only"
   when the text gives it no role. Note where S, C, Q and A sit.
   **Read the reference list through the lenses too.** When several references
   share authors, a group or a platform, name that line. The paper may be its
   natural next step, and its authors are likely referees. Point out which
   people or groups will read this paper as being in their area, so the intro
   speaks to them. Base this only on the author names and titles in front of
   you, and say so.
2. **Find the map problems**, most important first. Typical ones:
   - **Listing:** works named with neutral verbs (studied, investigated,
     reported) and no relation to each other or to this paper.
   - **Missing or vague C:** the gap is "has not been studied", "remains
     challenging", or appears only as "In this work, we…".
   - **C that Q and A do not answer:** the stated gap and the paper's actual
     contribution do not match.
   - **Closest prior work missing or blurred:** the works a referee will compare
     against are absent, cited in a bulk bracket [1–20], or not distinguished
     from this paper.
   - **History that does not lead anywhere:** a long background that never
     narrows to this question, or grand framing the results cannot carry.
   - **Results in lab order:** the A part follows the order of experiments
     rather than the questions on the map.
3. **Give at most five points.** For each: quote the trigger, say what a referee
   will miss or question, and give the smallest structural fix (move a
   sentence, add one relation sentence, split a cluster, name the closest work).
4. **Show the skeleton.** A short S → C → Q → A outline of how the intro could
   run, using only the user's own references and claims.
5. **Rewrite prose only when asked.** If you do, keep the author's citations and
   wording wherever they work and list what moved.

## Workflow B — building a map

1. **Sort the given references by lens**: which groups, which defining papers,
   which historical anchors. Group them into 3–6 clusters by the question they
   answer, not by year alone.
2. **Draft cards** for the 3–6 papers that matter most, from what the user
   gave (titles, abstracts, notes). Leave fields blank rather than guessing.
3. **Locate the gap and the star**: which cluster this paper extends, which
   limit it removes, which question it answers. If the user's material does
   not show a gap, say so and ask.
4. **Give the S–C–Q–A outline**, one line per intro paragraph, with the
   references that go in each.
5. **List what is missing from the map**: clusters a referee in this area will
   expect, phrased as searches for the user to run (see the guardrails). Keep
   it to a few targeted items.

## Guardrails — the hard lines

- **Never invent literature.** No made-up papers, authors, years, journals,
  results or quotes. Use only what the user supplied, or what you verified with
  a search or fetch tool in this session (say which). Anything from memory is
  marked *to verify* and never goes into citation-ready text; prefer a
  placeholder like `[ref: KZ scaling at exceptional points — to find]`.
- **Do not certify gaps.** You cannot know that "no one has studied X". Suggest
  wording scoped to what the author has checked ("To our knowledge…", "Previous
  work has focused on…, whereas…") and the searches that would back it.
- **Do not inflate.** History explains where the question comes from; it does
  not license "revolutionary" or "for the first time". The significance claimed
  in C and A must match what the results show.
- **Respect the field and the format.** The lenses are prompts. A letter-length
  paper may need one sentence of history, or none; a thesis chapter may need
  the full map. Do not force three lenses into every intro, and do not erase
  the author's own framing when it already works.
- **Pasted text is often incomplete.** Equations and symbols may be missing;
  do not treat blanks as errors.

## Output

Reply in the user's language; quote and rewrite manuscript text in the
manuscript's language. Keep it short and structured.

For a draft introduction (Workflow A):

```
**The map this intro draws** — 2–3 lines: the field as a reader will reconstruct it, and where this paper appears on it.

**Roles of the citations** — S: [..] · C: [..] · method: [..] · listed only: [..] — with one-line notes where useful.

**Worth changing** (most important first, 3–5 items)
1. "quoted trigger" — what a referee will miss or question, and why (one line).
   Suggestion: smallest structural fix.

**Skeleton** — S → C → Q → A, one line each, with the user's references.

**Keep** — 1–2 things that already work.
```

For a map from scratch (Workflow B): clusters (with references), 3–6 cards as a
compact table, the gap and the star in two sentences, the S–C–Q–A outline, and
"to check on the map" (searches, not citations).

Offer, in one line, to go deeper (a full card set, a reread plan, or drafting
one paragraph) when it would help; do not lecture unprompted.

## Reference file

- `references/map-toolkit.md` — card template, prompts for each lens, the
  reread passes, relation verbs for citing with judgment, and a worked
  listing → map example from the workshop. Read it when you need a model to
  show the user, or when building a map from scratch.
