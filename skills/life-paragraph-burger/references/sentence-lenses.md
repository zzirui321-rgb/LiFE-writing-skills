# Sentence lenses in detail

Use these lenses to explain why a sentence slows the reader. They are defaults,
not rules: a sentence that breaks one but is precise and reads well stays as it is.
Never let a sentence fix change the physics. After every rewrite, check that the
relation (causes, depends on, occurs when, is consistent with) is still the same.

## Contents

1. Direct expression and nominalizations
2. The passive voice
3. Subject close to verb
4. Old → new (topic and stress positions)
5. Untangling a long sentence
6. Wordiness
7. Claim strength and hedging
8. Transitions and signposts
9. Word-usage pitfalls
10. Common logic slips

---

## 1. Direct expression and nominalizations

Default: actor + strong verb. Actions hidden in nouns (-tion, -ment, -ance)
make the sentence longer and the actor vaguer.

| Indirect | Direct |
|---|---|
| We conducted an analysis of the data. | We analyzed the data. |
| A measurement of the linewidth was performed. | We measured the linewidth. |
| The implementation of a phase mask resulted in the generation of a vortex beam. | The phase mask generated a vortex beam. |
| There is a strong dependence of the gain on pump power. | The gain depends strongly on pump power. |

Keep a nominalization when it names an established concept or picks up
something just said ("This modulation…", "The amplification…"). Such a noun
links to the previous sentence; it is not hiding an action.

## 2. The passive voice

The old advice that scientific papers must use the passive is outdated. So is
using the passive just to sound objective.

The one strong reason to choose the passive is to **keep the paragraph's topic
in the subject position**, so the reader does not have to re-orient at every
sentence.

Subject jumps around (active, but harder to follow):
> **We** excited a cavity mode with a 1550-nm laser. **A tapered fiber** then coupled this mode out. **Thermal drift** shifted its resonance by 0.2 nm.

Subject stays on the mode (passive serves the topic):
> **The cavity mode** was excited by a 1550-nm laser. **It** was then coupled out through a tapered fiber, and **its resonance** shifted by 0.2 nm because of thermal drift.

No such reason, so prefer the active:
> ✗ Measurements were performed at room temperature, and it was found that the loss was reduced.
> ✓ We measured the devices at room temperature and found that annealing reduced the loss.

Quick check: circle the grammatical subjects of the paragraph in order. If they
jump around, the passive can keep one topic at the front. If they already stay
consistent, a passive that hides the actor is worth flagging.

Do not flag every passive. Methods sections in many journals use the passive
routinely, and the user's field conventions win.

## 3. Subject close to verb

Readers hold everything before the main verb in working memory (Gopen & Swan,
"The Science of Scientific Writing", 1990). A long clause between subject and
verb overloads that memory.

> ✗ **The photon–electron coupling efficiency**, which depends sensitively on both the group-velocity matching condition inside the silicon nitride waveguide and the spatial overlap of the transverse modes, **increases** by two orders of magnitude.
>
> ✓ **The photon–electron coupling efficiency increases** by two orders of magnitude. This gain depends sensitively on both group-velocity matching in the silicon nitride waveguide and the spatial overlap of the transverse modes.

Warning from a real revision: an earlier rewrite of this sentence turned
"depends on" into "when we satisfy…", which changes a dependence into a
condition. Bring subject and verb together, but keep the logical relation
intact.

## 4. Old → new (topic and stress positions)

English readers look at the start of a sentence for its link to what came
before, and at the end for what matters most. The new information at the end of
one sentence often becomes the old information at the start of the next:

| Topic (old, link) | Verb | Stress (new, emphasis) |
|---|---|---|
| Conventional waveguides | suffer from | phase mismatch. |
| This phase mismatch | limits | the interaction length. |
| A longer interaction length | strengthens | the photon–electron coupling. |

Common symptoms:
- The key finding is buried mid-sentence and the sentence ends with a citation or a condition.
- Each sentence starts with brand-new information, so the paragraph feels like a list.

## 5. Untangling a long sentence

1. **Find the backbone:** core subject, verb, and required complement. If the nesting is hard to follow, split first.
2. **Check the modifiers:** what does each prepositional phrase, participle, or which/that clause attach to? Remove ambiguity and dangling modifiers.
3. **Break noun stacks:** "high-efficiency optical waveguide phase matching design" → "a phase-matching design for an efficient optical waveguide". Check what "it" and "this" refer to.
4. **Cut redundancy:** remove filler, but keep physical conditions.

The goal is a lighter load on the reader, not eight-word telegraph sentences.

## 6. Wordiness

| Wordy | Direct |
|---|---|
| due to the fact that | because |
| in order to / so as to | to |
| a large number of | many |
| in the event that | if |
| play an important role in | say what the role is |
| it is interesting to note that | usually delete; state the finding |

Also check:
- "the nature of", "the aspect of": do they add information?
- **significantly** implies statistical significance. Without a test, use "substantially" or give the number ("by a factor of 3").
- "very" and "extremely": replace with a number where possible.

Never cut definitions, conditions, limits, or logical connectors. Ask of each
cut word: will the reader know less without it? If not, cut it.

## 7. Claim strength and hedging

Hedges often carry information. Keep them:

> "The results **suggest** that X **may** contribute to Y **under these conditions**."
> - *suggest*: the strength of the evidence (indicates, does not prove)
> - *may*: possibility, not necessity
> - *under these conditions*: the scope of the claim

Flag the opposite problem: a claim stronger than its evidence ("demonstrates",
"universal", "for the first time", "proves"), or a scope wider than what was
tested. When you suggest wording, match the evidence. Do not inflate the claim,
and do not quietly weaken a claim the evidence supports.

Empty hedging stacks ("it might possibly be suggested that…") are wordiness, not caution.

## 8. Transitions and signposts

| Relation | Words |
|---|---|
| Addition, emphasis, specification | moreover, furthermore, in addition; notably; specifically, in particular |
| Contrast | however, in contrast, conversely, nevertheless; whereas + clause; despite + noun |
| Cause and inference | therefore, thus, consequently, hence, as a result, accordingly |
| Sequence and summary | first, second, finally; subsequently; collectively, taken together, in summary |

A connector must reflect a real relation. "Therefore" after two unrelated facts
asserts an inference the text does not make. "Moreover" at the start of every
sentence signals a list, not an argument. Signposts such as "We next
investigate two regimes…" help navigation, but they do not replace the argument.

## 9. Word-usage pitfalls

- **consist of / be composed of:** whole → parts ("The setup consists of three mirrors.")
- **constitute:** parts → whole ("Three mirrors constitute the cavity.")
- **comprise:** the whole comprises the parts. If unsure, use "consist of".
- **like vs. as:** like + noun means similarity; as + clause means manner; as + noun means role.
- **where / in which / for which:** choose the preposition by meaning and collocation.
- **as to** (concerning) vs. **so as to** (in order to, usually just "to").
- **respectively:** only for an explicit one-to-one pairing. If the pairing is unclear, rewrite.
- **however** is an adverb. "A is fast, however B is slow" is a comma splice. Write "A is fast; however, B is slow" or "A is fast, but B is slow".
- **affect** (verb) vs. **effect** (noun; as a verb, "to bring about").
- **which** (non-restrictive, after a comma) vs. **that** (restrictive). Many journals accept restrictive "which"; flag it only where it creates ambiguity.

Chinese-to-English drafts often carry calques: "with the development of…",
"more and more", "has attracted great attention", "in this paper we", and a
sentence-final "etc." in a technical list. Flag them only when they weaken the
point, for example when "has attracted great attention [1–20]" stands in for
saying what those works found.

## 10. Common logic slips

- **Correlation presented as cause:** "X increases with Y, so Y drives X" without a control or mechanism.
- **Overgeneralization:** one sample, one temperature, or one parameter set, followed by "in general" or "universally".
- **Changing the subject in the CS:** the paragraph argues A, and the close praises B.
- **A hidden premise:** the inference needs an assumption the text never states. Name it and ask the author whether to state it.
- **Circular support:** the SS restates the TS in other words instead of giving evidence.
- **Comparing on different baselines:** A is measured under one condition and B under another, and the text calls A better.

When you suspect a logic slip, describe the gap and ask. The author may have the
missing evidence elsewhere in the paper.
