# Revise & respond toolkit

Material from the LiFE group's writing workshop (the chapter on revision and
peer review). The phrasings below are starting points, not formulas. Adapt
them to the paper and the referee.

## Contents

1. Layered revision checklist
2. Concern types and typical moves
3. Phrasing bank for responses
4. Response-letter layout
5. Hedges: what to check after polishing
6. Working with AI: prompt frame and prompt library
7. AI use: tiers and journal policy
8. Cover letter skeleton
9. Before you send

---

## 1. Layered revision checklist

| Layer | Check |
|---|---|
| 1 · Argument and evidence (macro) | Is the question clear? Does every claim have evidence? Does every figure have a job? Does any conclusion go beyond the evidence? |
| 2 · Structure and paragraphs (meso) | Read only the topic sentences. Can you follow the argument? Does each section do its job? |
| 3 · Sentences and grammar (micro) | Nominalizations, subject–verb distance, redundancy, grammar. Read aloud, or check sentences in reverse order. |

Layered revision saves rework. If the argument and structure are not settled,
word-level polishing is thrown away.

## 2. Concern types and typical moves

First calm down, then name the concern. Is the referee asking for evidence,
explanation, presentation, or positioning?

| Concern | What the referee needs | Typical moves |
|---|---|---|
| Evidence | new data, a control, a calculation, a comparison | Do it and report it. If you cannot, explain what the existing data already show, add a limitation, or offer a smaller check. |
| Explanation | derivation, assumption, definition, scope | Add an appendix or SI section; define terms where first used; state the regime of validity. |
| Presentation | clearer figure, wording, notation | Change the figure or text; quote the new version. |
| Positioning | relation to prior work, novelty, missing references | Add the comparison in the introduction or discussion; cite and say what differs. Do not inflate. |
| Fit | why this journal | Usually answered in the letter to the editor and the introduction's last paragraph. |
| Editorial | typos, numbering, formats | Fix them and list them together in one response. |

Signs of the key comments: the editor repeats them, more than one referee
raises them, or they question the main claim or the observable.

**Shared concerns.** If two referees raise the same point, write one full
response and refer to it from the other: "Please see our response to R1.2."

## 3. Phrasing bank for responses

**Opening a response (specific, not boilerplate):**
- "We agree that the original text did not justify X. We now …"
- "This is an important point: our claim depends on Y. We have …"

**Accepting:**
- "We have added [what] in [where]. The new text reads: '…'"
- "Following this suggestion, we computed [quantity]. The result, shown in [Fig. S3], [what it shows]."

**Accepting in part:**
- "We agree that [valid part], and have [change]. However, [point of difference], because [evidence]. We have added a sentence making this explicit ([location])."

**Disagreeing:**
- "We respectfully disagree, for the following reason: [evidence, derivation, or reference]. To avoid this reading, we have revised [location] to state …"
- "We understand the concern. Our result holds under [assumption]; outside it, [what happens]. We now state this explicitly in [location]."

**Out of scope or not feasible:**
- "This is an interesting direction, but it would require [what], which is beyond the scope of this work. We have added it to the outlook in [location]."
- "[Reason it cannot be done now]. As a partial check, we [smaller analysis], which shows [result]."

**Requests to cite specific papers:** cite them if they are relevant and say
how they relate. If they are not, explain briefly and politely why the
comparison does not apply, or cite them in the context where they do apply.

**Clarifying a misreading:** "We apologize for the confusion. In the original
text, [what was unclear]. We have revised it to read: '…' ([location])."

**Avoid:** "The reviewer is wrong", "as is well known", "obviously",
"we have revised the manuscript accordingly" with no location, thanks
repeated on every item, and promising changes that are not in the manuscript.

## 4. Response-letter layout

```
Dear Editor,

[Two or three sentences: thanks, the decision, and the main changes.]
Main changes:
- [change 1, addressing R1.1 and R2.3]
- [change 2]
- [change 3]

Response to Referee 1
R1.1  "[comment, quoted]"
Response. [Conclusion first.] [Evidence.]
Changes. [Page, line / section / figure]: "[new text]"

R1.2 …

Response to Referee 2
…

List of other changes
- [editorial fixes not requested by referees]
```

Formatting convention: comments in gray or blue, replies in black, and
quoted new manuscript text in color (for example orange). A marked-up
manuscript or a diff helps the editor verify each change.

## 5. Hedges: what to check after polishing

Example:
- Original: "The results **suggest** that X **may** contribute to Y **under these conditions**."
- Polished: "X causes Y."

This is not just a shorter sentence. The strength of the evidence, the
possibility and the condition have all been deleted.

| Category | Words to compare | What they carry |
|---|---|---|
| Claim verbs | suggest < indicate < show < demonstrate < prove | strength of evidence |
| Modals | may / might < can < will / must | possibility vs. necessity |
| Conditions and scope | under these conditions, in the regime where, for … | where the claim holds |
| Quantifiers | some, often vs. all, always; "significantly" (statistical?) | generality |
| Novelty | first, novel, unprecedented, for the first time | priority claims that need checking |
| Causal language | is associated with → leads to → causes | causality |
| Technical content | numbers, units, symbols, terms, equation references | facts |

Referees' complaints of overclaiming often trace back to hedges dropped
during polishing.

## 6. Working with AI: prompt frame and prompt library

AI output is a draft that a human checks sentence by sentence. Treat AI as a
sounding board: it offers options, and the author judges. Fluent is not the
same as correct. The author checks terms, facts, causality and citations, and
is responsible for the content.

**A good prompt has four parts.**
1. **Context:** "I am writing a physics manuscript for [journal] on [topic]. The main point of this paragraph is [point]."
2. **Task:** "Revise this paragraph for clarity, coherence and conciseness. Check the information flow and use precise verbs."
3. **Constraints:** "Preserve the scientific meaning, equations, technical terms and uncertainty. Do not add claims or citations."
4. **Output and questions:** "Show the original and revised text in a two-column table. If anything is unclear, ask me first."

Say what should become clearer, and which meanings, terms, equations and
qualifiers must not change. Work in several rounds on specific issues (for
example "keep the uncertainty here", "explain the causal basis here"), and
check each round.

**Prompt library.** Run each task separately so that each result can be
checked.
- **Chinese to English:** "I am preparing a physics manuscript for [journal]. Translate the following text into clear, concise academic English. Preserve the scientific meaning, equations, uncertainty and established technical terms. Do not add claims or citations. Show the original and translation in a two-column table and explain substantive edits."
- **Tighten:** "Reduce redundancy without omitting necessary technical detail."
- **Logic check:** "Identify logical gaps, hidden assumptions and overclaims. Explain; do not rewrite yet."
- **Reply polish:** "Make the tone polite, objective and direct while preserving every scientific point."
- **Verify:** "Flag edits that could change the scientific meaning."

## 7. AI use: tiers and journal policy

An illustrative grading. Policies change quickly, so check the target
journal's current AI policy before submission (for example Nature and APS
policies).

| Tier | Examples | Notes |
|---|---|---|
| Green · usually fine | copy editing: grammar, spelling, readability | Must not change the authors' ideas or facts. The author still checks every qualifier and term. Disclosure depends on the journal. |
| Yellow · allowed with disclosure | help with outlines, code, data analysis | Disclose as the journal requires (Methods or Acknowledgments): tool, version and purpose. |
| Red · not allowed | listing an LLM as an author; AI-generated images or schematics in the paper without permission (per journal policy); uploading a manuscript you are refereeing to a public LLM | |

## 8. Cover letter skeleton

The cover letter is the first gate past desk rejection. It helps the editor
judge the contribution and the fit.

```
Dear Dr. [Editor],

We submit "[title]" for consideration as a [article type] in [journal].

[What we did, 2–3 sentences: the question and the main result, at the
strength the paper supports.]

[What is new, 2–3 sentences: compared with [prior work], this work [adds what].]

[Why this journal, 1–2 sentences: the connection to the journal's scope and
readers.]

[Statements: all authors have approved the manuscript; it is not under
consideration elsewhere; competing interests; suggested or excluded referees
if requested; data availability if required.]

Sincerely,
[Corresponding author]
```

Don'ts: copying the abstract; piling up technical detail; disparaging others
without grounds; hype or prestige in place of evidence; listing unrelated
publications; a long letter that ignores the journal's requirements.

## 9. Before you send

- [ ] Every comment is answered, including the minor ones.
- [ ] Every response opens with its conclusion.
- [ ] Every change has a location and, for key changes, quoted new text.
- [ ] Every promised change is actually in the revised manuscript.
- [ ] New results are labeled as new, with their source (Fig. S…, Appendix …).
- [ ] Claims in the reply are no stronger than in the manuscript; hedges kept.
- [ ] References suggested by referees are checked and cited only where relevant.
- [ ] Tone: no sarcasm, no blame, no boilerplate.
- [ ] Shared concerns are answered once and cross-referenced.
- [ ] The letter to the editor summarizes the main changes.
