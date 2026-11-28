# Annotated paragraph examples

These are models to point to, not templates to copy. Examples 1–5 are teaching
rewrites based on the abstracts of published papers. They are not the papers'
original text, so do not quote them as such. Example 7 uses invented data.

When you use one with a user, show only the example that matches their
paragraph's function, and keep it short.

## Contents

1. Background → gap (Introduction)
2. Comparison
3. Result
4. Mechanism
5. Method / process
6. An abstract as one big burger
7. Bad burger → good burger
8. Topic-sentence pitfalls
9. Support and closing checks

---

## 1. Background → gap

*Based on Cheng et al., Nat. Commun. (2022), on asymmetric topological pumping in nonparaxial photonics.*

- **TS** Topological photonics rests on an analogy: the paraxial equation for light has the same form as the Schrödinger equation for electrons.
- **SS1** This analogy lets arrays of coupled waveguides emulate electrons in crystals, so that topological concepts from condensed matter can be transferred to light.
- **SS2** The analogy, **however**, holds only for paraxial propagation; in closely spaced waveguide arrays that support nonparaxial fields, it breaks down.
- **SS3** How topological transport behaves beyond this limit has remained largely unexplored.
- **CS** Nonparaxiality is **therefore** not merely a correction to be minimized, but a regime in which light may show topological effects with no electronic counterpart.

Why it works: the TS states the shared ground. SS1 says why it matters, SS2
marks where it fails (*however*), and SS3 names the gap. The CS turns the
failure into an opportunity, which is exactly what the next paragraph ("In this
work…") needs.

## 2. Comparison

*Based on Pan, Cohen & Segev, PRL 130, 233801 (2023), on k-gap solitons in nonlinear photonic time crystals.*

- **TS** k-gap solitons differ from conventional gap solitons in one essential property: **their group velocity**.
- **SS1** A Bragg gap soliton forms at the edge of an energy gap, where the group velocity vanishes, so it remains stationary.
- **SS2** **In contrast**, a k-gap soliton in a nonlinear photonic time crystal forms from modes whose group velocity diverges; it is plane-wave-like in space and periodically reconstructs itself in time.
- **SS3** Its evolution is **therefore** superluminal, which immediately raises the question of causality.
- **CS** As we show next, a truncated input seed acts as a precursor, so this superluminal propagation does not violate causality.

Why it works: the TS names the *dimension* of comparison before comparing.
SS1 and SS2 describe A and B on that same dimension. SS3 draws the consequence,
and the CS answers it and hands off.

## 3. Result

*Based on Pan et al., Nature Physics 16, 1206 (2020), on the crossover from weak to strong measurement.*

- **TS** Tuning the system–pointer coupling drives the measurement **continuously** from the weak regime to the strong regime.
- **SS1** We use a single trapped ⁴⁰Ca⁺ ion: its internal electronic state is the measured system, and its vibrational motion serves as the pointer.
- **SS2** After pre- and post-selection of the internal state, the pointer becomes a superposition of two motional wavepackets, and the shift of its center is the measurement outcome.
- **SS3** As the dimensionless coupling Γ increases, this shift crosses over from the weak value to the expectation value, following a universal factor exp(−Γ²).
- **CS** A single tunable experiment **thus** links two measurement schemes that are usually treated separately.

Why it works: the finding comes first, not the order in which things were done.
SS1 gives only the method the reader needs, SS2 defines the observable, and SS3
gives the key quantitative result. The CS claims nothing beyond it.

## 4. Mechanism

*Based on Chen et al., PRL 137, 066303 (2026), on self-balanced Bloch oscillations in a momentum gap.*

- **TS** Under critical driving, a wavepacket in a momentum gap does not simply grow: **it balances itself**.
- **SS1** Inside a k gap, in-gap modes are amplified or attenuated exponentially.
- **SS2** As a constant force sweeps the wavepacket across the band, the phase it accumulates selects whether it enters the growing or the decaying channel.
- **SS3** The wavepacket **therefore** alternates between the two channels, producing a period-doubled Bloch oscillation whose overall intensity stays stable; numerical simulations and spectral analysis confirm this behavior.
- **CS** We term this regime **self-balanced Bloch oscillation**, an intrinsic stabilization that goes beyond simple amplification.

Why it works: a counter-intuitive TS makes the reader want the explanation.
Then premise (SS1) → who makes the choice (SS2) → consequence plus evidence
(SS3). The CS names the effect.

## 5. Method / process

*Based on Chen, Zhang, Pan & Krüger, Sci. Adv. 9, eadg8516 (2023), on free-electron spectral shearing interferometry.*

- **TS** Free-electron spectral shearing interferometry (FESSI) reconstructs the wavefunction of an electron pulse in **three steps**.
- **SS1** **First**, a Wien filter splits the electron wavepacket into two time-delayed replicas.
- **SS2** **Second**, a light–electron modulator driven by a mid-infrared laser shifts the energy of one replica, introducing a spectral shear.
- **SS3** **Finally**, the interference between the two sheared replicas encodes the spectral phase, from which the wavefunction is retrieved.
- **CS** We apply this procedure numerically to an ultrashort 10-keV electron pulse and recover the distinct orders of its spectral phase.

Why it works: the TS previews the number of steps, the SS follow them in strict
order, and the CS states how the method was validated (numerically) without
inflating it into an experiment. Many methods paragraphs can stop after SS3.

## 6. An abstract as one big burger

*Roles of the six sentences in Pan, Yin, Ding, Wang, Podolsky & Zhang, Nat. Commun. (2026), arXiv:2401.00723. Summarized, not quoted.*

| Sentence | Role | Task |
|---|---|---|
| S1 | top bun | background: light can coherently control free electrons |
| S2 | "Here we" | proposes a framework for free-electron "quantum numbers" |
| S3 | method + key result | an explicit Jackiw–Rebbi solution: a flying bound state carrying charge e/2 |
| S4 | result | topology makes this bound state dispersionless |
| S5 | result | trapping and pair creation of the half-electron in free space |
| S6 | bottom bun | significance: a new route to simulate topological effects with free electrons |

Use this when the user's text is an abstract or a conclusion: the same four
checks apply at a larger scale.

## 7. Bad burger → good burger

*Invented optics paragraph; the numbers are for structure only.*

**Bad**

> We fabricated silicon nitride microrings with a radius of 100 μm. The quality factor reached 1.2 × 10⁶. Silicon nitride is also CMOS compatible, which is important for industry. Our previous work studied lithium niobate. In the future, these devices may enable quantum computing.

Diagnosis:
- No top bun: after the first sentence the reader does not know what the paragraph will establish.
- Several fillings: performance, fabrication compatibility, and old work.
- The bottom bun overclaims: it jumps to quantum computing.

**Good**

- **TS** Thermal annealing **triples** the intrinsic quality factor of our silicon nitride microrings.
- **SS1** Before annealing, the resonators (radius 100 μm) show an intrinsic Q of about 4 × 10⁵ (Fig. 2a).
- **SS2** After annealing at 1100 °C for 3 h, the same devices reach 1.2 × 10⁶, while the coupling condition remains unchanged (Fig. 2b).
- **SS3** The improvement is consistent with reduced N–H absorption near 1520 nm (Fig. 2c).
- **CS** Annealing therefore removes the dominant material loss, leaving sidewall scattering as the next limit, which we examine below.

Note what the fix needed: a before/after comparison and a control (the coupling
condition is unchanged). When the user's paragraph lacks such data, do not invent
it. Point out what is missing and use placeholders, for example
"Before annealing, the intrinsic Q is [value] (Fig. [x])."

## 8. Topic-sentence pitfalls

| Problem | Example | Why it fails |
|---|---|---|
| Too broad | "Nonlinear optics is a very important field in modern physics." | no claim about what this paragraph discusses |
| Mere fact | "The laser wavelength used in our experiment is 1550 nm." | fine in methods; as an argument TS it needs its link to the claim |
| Too narrow | "At 300 K and 1.2 mW pump power, peak A shifted by 0.34 nm while FWHM was 0.08 nm." | the data can stay, but the reader first needs the judgment they support |
| General list opener | "Several factors affect the Q-factor of our optical microcavity." | the reader cannot tell which factors, or in what order |
| Specific list opener (good) | "The Q-factor of our microcavity is primarily limited by two mechanisms: sidewall scattering and material absorption." | previews the order the paragraph then follows |

Formula: TS = topic + controlling idea.

## 9. Support and closing checks

**Relevance.** A paragraph about the thermal stability of a device that drifts
into fabrication cost or CMOS compatibility has an off-topic SS. Move it to the
paragraph where it belongs.

**Scope.** Measurements at one temperature and one wavelength do not support
"our device works universally across all regimes." Limit the claim to what the
evidence covers.

**Closing sentence.** The CS claims only what the paragraph showed. Do not jump
from "0.1% simulation accuracy" to "will revolutionize quantum computing."
Application prospects belong in the last paragraph of the Discussion, if anywhere.
