# Figure toolkit

Material from the LiFE group's writing workshop (the Figure Plan chapter).
The example data in the table and chart are illustrative only.

## Contents

1. Three layers of figure quality
2. Rules for better figures (short form)
3. Four layout principles, with examples
4. Fill ratio, image ratio, size jump, reading path
5. Emphasis by exception, and white space
6. Color and colormaps
7. Data display and tables
8. Worked cases from the group
9. Pre-submission checklist

---

## 1. Three layers of figure quality

| Layer | Question |
|---|---|
| 3 · Message | Which core contribution does this figure prove? Can a referee get it in 5 seconds? |
| 2 · Narrative | Do panels (a) → (b) → (c) have a clear storyline and causal order? |
| 1 · Visual | Alignment, white space, restrained color, clear font sizes, no default clutter. |

Work from the top down. Color, size, distance and shape should all help the
reader see the information and how its parts relate.

## 2. Rules for better figures (short form)

After Rougier, Droettboom & Bourne, "Ten Simple Rules for Better Figures",
*PLoS Comput. Biol.* (2014). The workshop stresses these five:

- **Know your audience:** are the axes, quantities and comparisons clear to an editor and a referee?
- **Identify your message:** write one sentence (which conclusion does this figure support?) before choosing panels and labels.
- **Adapt to the medium:** set width and font size for the journal's single or double column; a slide needs larger elements.
- **Check at final size:** axis labels, ticks and insets must be legible when printed.
- **Don't clutter:** delete frames, grids and decoration that carry no information.

When you break a rule, say which rule and why the result is better.

Message is paramount: assign each figure its job in the argument first, then
pick the tool (Illustrator, Origin, Python).

## 3. Four layout principles, with examples

From Robin Williams, *The Non-Designer's Design Book*.

| Principle | In a figure | Everyday analogy from the workshop |
|---|---|---|
| Alignment | shared baselines and grid for panels, axes and panel labels; fewer heavy borders | MUJI shelves: common edges |
| Proximity | related curves, labels and legends close; gaps between groups larger than within | MUJI shelves: distance means relation |
| Contrast | main vs. secondary by lightness, line width or shape, not only hue | Huizhou houses: white walls against black tiles |
| Repetition | same fonts, sizes, line widths and labeling rules across panels of one kind | repeated roof lines guiding the eye |

**Direct labeling:** put labels next to curves when there is room. This beats
a legend the reader must match by color.

A six-panel figure follows the same logic as a shop display: common edges,
and spacing that shows what belongs together.

**Quick exercise:** open your latest paper figure, go through alignment,
proximity, contrast and repetition one at a time, and find the one thing most
worth fixing.

## 4. Fill ratio, image ratio, size jump, reading path

- **Fill ratio:** the share of the frame (inside the margins) that elements occupy. High means dense and possibly crowded; low means calm, with white space. A dense paper figure pasted onto a slide is unreadable from the back row.
- **Image ratio:** how much area images take relative to text. Judge by area, not by count. Enlarge an image only if it carries key information.
- **Size jump:** contrast in size sets the reading hierarchy. Do not cut multi-panel figures into equal tiles; let the core finding span two cells.
- **Reading path:** physics and reading run the same way, left to right and top to bottom. Give multi-panel figures a clear start, numbering and focus.
  - ✗ No visual boundaries: the eye jumps around.
  - ✓ A Z-path: (a) concept or setup (entry) → (b) key mechanism and parameter scan → (c) core evidence (largest area, the only orange focus).

## 5. Emphasis by exception, and white space

- **Emphasis by exception:** among repeated elements, one difference becomes the focus (a square among circles, one accent color among waves). In a figure, that means one orange curve for your result among eight gray references. The highlight must match the argument, not decorate.
- **White space has trade-offs** (and need not be white): filling the frame adds content but scatters focus, while dark or empty space reduces distraction. Default MATLAB and Origin grids and thick frames are visual noise. Ticks, units, colorbars and error descriptions must stay.

## 6. Color and colormaps

| Data | Use | Avoid |
|---|---|---|
| Categories | a few distinguishable hues; one main color for emphasis, neutrals for reference; same variable, same color | many saturated hues with no meaning |
| Sequential (magnitude) | viridis, cividis, magma | jet, rainbow |
| Diverging (signed deviation) | a diverging map centered on zero | a sequential map for signed data |
| Cyclic (phase, angle) | a cyclic map | maps whose ends differ |

**Grayscale check:** after converting to grayscale, key curves must still be
distinguishable. If not, add line styles or markers. Also check for
color-vision deficiency.

From James Gurney's *Color and Light*, as applied to 3D schematics: the key
light sets the focus, fill light adds detail, and the background recedes.

When looking at color advice, ask one question: does this color scheme help my
reader see which piece of information faster?

## 7. Data display and tables

- **Show the distribution:** a bar chart with raw scatter points overlaid, or a box plot with raw points. Bare bars (dynamite plots) hide the distribution. The caption must define the error bars, the sample size and the statistical unit, and say what the box and whiskers mean.
- **Table vs. figure:** use a table to read exact values, and a figure to see distributions, trends and relations. Do not show the same data twice without a reason. If both are needed, give them different reading tasks.
- **Three-line tables:** title above the table; column headers with units; no vertical rules.
- **Figure captions** go below the figure and state variables, conditions and symbols.

Example pair (illustrative data):

*Table 1. Performance of three microrings at 1550 nm (example data):* radius (μm) · intrinsic Q (×10⁶) · loss (dB/m).

*Figure 1. Intrinsic Q increases with ring radius (example data).* The caption states the finding first.

## 8. Worked cases from the group

**Case 1, optical path and flow.** A space-time mirror experiment with HHG and
quantum-light measurement branches:
- Organize the setup in blocks: input → interaction → detection.
- Let arrows lead the reader along each branch.
- Use light background tints to group parts.
- Show the path first and explain device details after.

However many components there are, strictly left-in → middle-interaction →
right-detection lets a first-time reader follow.

**Case 2, comparison by shared layout.** Uniform wavefront (a) vs. twisted
wavefront (b): the laser, SLM, cathode and electron beam are identical, and
only the phase plate and wavefront change. The reader sees what is being
compared in one second.

**Case 3, a mechanism figure iterated.**
- v1 is a relationship sketch (input, iteration, output).
- v2 tests layouts and weights.
- v3 is the final figure with clear relations.

Fix the logic with a sketch before refining the visuals, and keep every
version so you can revisit design decisions.

**Habit:** keep a "good figures" folder and take apart one top-journal figure
a week.

## 9. Pre-submission checklist

- [ ] One-sentence message written; the missing test passes for every panel.
- [ ] Reading path has a clear start and one focus; the key panel is the largest or the most emphasized.
- [ ] Comparisons share layout, axes and scales.
- [ ] Panels of one kind share fonts, line widths, axis styles and label positions.
- [ ] Labels sit next to what they label; legends are minimal.
- [ ] Colors encode something, are consistent across panels, and survive grayscale and color-vision checks; no jet for sequential data.
- [ ] Raw data or distributions are visible; error bars, n and units are defined.
- [ ] No default clutter; ticks, units and colorbars kept.
- [ ] Checked at final column width; smallest text readable (per the journal guide).
- [ ] Caption: finding first, then every symbol, style and condition defined.
- [ ] Nothing exaggerates the effect (axis ranges, truncated bars, selective data).
