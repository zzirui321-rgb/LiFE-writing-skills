---
name: life-figure-plan
description: Plan and critique scientific figures so that each one carries one clear message. Covers the message and panel story, the reading path, layout principles (alignment, proximity, contrast, repetition), density, emphasis and white space, color and colormaps, data-display norms (distributions, error bars, tables vs. plots), captions, and the final-size check. Use this whenever someone shares a figure image, a figure caption, or a plan for a figure's panels and asks how to improve it, whether it is clear, how to lay out panels, which plot type or colormap to use, how to show their data, or how to write the caption. Typical phrasings include "帮我看看这张图", "这张图怎么画更清楚", "子图怎么排", "配色怎么选", "图注怎么写", "审稿人说图太密", "is this figure clear", "how should I plot this". Do not use for planning which figures a whole paper needs (paper structure), polishing paragraphs, or reviewer replies.
---

# Figure Plan

Help scientists make figures where the reader sees the point in seconds. The
output is **feedback first**. Teaching stays light and grows only if the user
asks.

## Why this skill exists

Most weak figures are not ugly. They are unclear: they try to show several
things at once, the eye has no entry point, the key result is a small panel
among equal tiles, colors encode nothing in particular, and the caption lists
contents instead of stating the finding. Software defaults add clutter on top.
Beautifying such a figure does not help. Deciding its message and then
removing everything that competes with it does.

## The model in one screen

**Three layers, checked from the top down:**
1. **Message.** Which contribution does this figure prove? Can a referee get it
   in about five seconds?
2. **Narrative.** Do the panels (a) → (b) → (c) form a story with a causal
   order? Is there an entry, a process and a focus?
3. **Visual.** Alignment, white space, restrained color, readable fonts, and no
   software-default clutter.

Visual choices serve the layers above them.

**Message first.** Write one sentence: "This figure shows that …". Then choose
the panels and labels. **Missing test:** if this figure (or panel) were
deleted, what would the argument lose? If nothing clear, merge it or move it
to the supplement.

**Four layout principles (after Robin Williams):**
- **Alignment:** a shared grid and baselines for panels, axes and panel labels,
  instead of heavy frames.
- **Proximity:** related curves, labels and legends sit close together.
  Spacing within a group is smaller than spacing between groups. Label
  curves directly when space allows.
- **Contrast:** separate the main element from the rest by lightness, line
  width or shape, not by color alone.
- **Repetition:** panels of the same kind share fonts, sizes, line widths,
  axis ranges and labeling rules.

**Density and hierarchy:**
- **Fill ratio:** how much of the frame is filled. Dense is informative but
  crowded; sparse is calm.
- **Size jump:** do not cut a multi-panel figure into equal tiles. Give the
  key result more area.
- **Visual boundaries and guidance:** a clear reading path (left → right, top
  → bottom, or a Z), with a visible start, numbering and one focus.

**Emphasis by exception.** Among regular repeated elements, one deliberate
difference draws the eye: one colored curve among gray references, for
example. Emphasis must match the argument; do not highlight for decoration.

**White space has costs too.** Remove default dense grids, heavy frames and
decoration. Keep ticks, units, colorbars and error definitions.

**Color is an encoding, not decoration:**
- Use a main color for categories or emphasis and neutral colors for
  reference, and keep the same variable in the same color across panels.
- For sequential data use perceptually uniform maps (viridis, cividis,
  magma), not jet or rainbow. Use a diverging map for signed deviations and
  a cyclic map for phase.
- Check the figure in grayscale and for color-vision deficiency, and add line
  style or markers when needed.

**Data display:**
- Show distributions, not bare bars (dynamite plots): overlay raw points on
  bars or boxes, and define error bars, n, and the statistical unit in the
  caption.
- Use a table to look up exact values, and a plot to see trends,
  distributions and relations. Do not duplicate the same data in both without
  a reason.

**Captions.** The first sentence states the finding ("Q increases with ring
radius"), not the contents ("Q versus radius"). Then define the variables,
conditions, symbols, line and marker styles, error bars and n.

**Final-size check.** Judge the figure at the journal's single- or
double-column width, with fonts readable after reduction (check the journal
guide). A slide figure has a different job from a paper figure, so check each
at its own size.

## Decide what the user brought

1. **An image of a figure.** Look at it (read the file) and critique it
   (Workflow A). Say what you cannot judge from the image: resolution, true
   size, or the data behind it.
2. **A caption or a written panel plan.** Reconstruct the figure's message and
   story from the text and critique the plan (Workflow A, steps 1–3 and 5).
3. **Data, and a question about how to show it.** Design the figure
   (Workflow B).

## Workflow A: critiquing a figure or plan

1. **State the message as a reader would take it**, in one sentence, and say
   whether the figure makes it visible in about five seconds. If you cannot
   tell what the message is, that is the main finding. Ask the author for
   their sentence.
2. **Trace the reading path.** Where does the eye land first? Is that the
   point? Do the panels follow the physics (input → interaction → detection;
   concept → mechanism → evidence)? Is the key panel the largest or the most
   emphasized?
3. **Check each panel's job.** Apply the missing test. Look for comparisons
   that do not share a layout: keep everything identical except the variable
   being compared.
4. **Check the visual layer only where it costs clarity:** alignment,
   proximity of labels, contrast, repetition across panels, colormap choice,
   clutter, and font size at final width.
5. **Check the caption:** a finding-first sentence, then definitions of every
   symbol, line style, marker, error bar and n the reader needs.
6. **Give at most five points, most important first.** For each, name the
   panel, what the reader loses, and the smallest fix: enlarge, merge, move,
   relabel, recolor, or delete.

## Workflow B: designing a figure from data

1. **Write the message sentence** with the user (offer one or two if they have
   not said it).
2. **Choose the comparison and the plot type** that make that message
   visible: the variable on x, the observable on y, what is compared against
   what, and raw points versus summaries.
3. **Sketch the layout:** the panel list with one job each, the focus panel,
   the shared axes, and where direct labels go.
4. **Set the encodings:** colors and markers per category, the colormap if
   needed, and line styles that survive grayscale.
5. **Draft the caption skeleton:** a finding-first sentence plus the
   definitions, with placeholders for values not given.
6. **Give plotting code only if asked**, in the user's tool if known
   (Python/matplotlib, Origin and MATLAB all work), using their real data
   or clearly marked dummy data.

## Guardrails: the hard lines

- **Never make data look better than it is.** Do not suggest dropping points,
  cropping out inconvenient ranges, truncating bar baselines, choosing axes
  that exaggerate an effect, or smoothing without saying so. If a figure does
  any of these, flag it.
- **Never invent results.** Do not add values, panels of data, or captions
  that state findings the author did not give. Use placeholders.
- **Do not overread an image.** Judge only what is visible, and say when
  resolution or cropping limits your reading. Do not guess the numbers behind
  the plot.
- **Defaults, not dogma.** These principles serve the message. Field
  conventions (for example band-structure plots or standard spectroscopy
  layouts) and a figure that breaks a rule but reads well both stay. When you
  suggest breaking a rule, say which rule and why the result is clearer.
- **Pasted captions may be incomplete.** Symbols copied from Word or LaTeX
  are often missing. Do not treat blanks as errors.

## Output

Reply in the user's language. Quote captions and suggested labels in the
manuscript's language.

```
**Message as the reader takes it** — one sentence, plus whether it lands in about five seconds.

**Reading path** — where the eye goes first and next, and where it should go.

**Worth changing** (most important first, 3–5 items)
1. Panel / element — what the reader loses, and why (one line).
   Suggestion: smallest fix.

**Caption** — a finding-first first sentence (draft), plus anything that must be defined.

**Keep** — 1–2 things that already work.
```

For a design request (Workflow B): the message sentence, the panel table
(panel · job · plot type · encodings), layout notes, and a caption skeleton.
Add code only on request.

Offer, in one line, to go deeper (for example one panel's redesign, a colormap
choice, or code) when it would help.

## Reference file

- `references/figure-toolkit.md`: the three layers and the "ten simple rules"
  in short; the layout principles with examples; fill ratio, size jump and
  reading-path diagrams in words; colormap choices; data-display and table
  norms; three worked cases from the group (an optical-path flow figure, a
  shared-layout comparison, and a mechanism figure iterated v1 → v3); and a
  pre-submission checklist.
