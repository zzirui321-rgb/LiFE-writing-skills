<div align="center">

<img src="assets/banner.svg" alt="LiFE Writing Skills — write clearly to think clearly" width="100%">

**English** · [简体中文](README.zh-CN.md)

[![Claude Code plugin](https://img.shields.io/badge/Claude_Code-plugin-123e32?style=flat-square)](#-install)
[![Skills](https://img.shields.io/badge/skills-5-c4532a?style=flat-square)](#-five-skills-one-paper)
[![Works with](https://img.shields.io/badge/works_with-Claude_·_Codex_·_Antigravity_·_Gemini_·_Cursor-437b52?style=flat-square)](#-install)
[![License: CC BY 4.0](https://img.shields.io/badge/license-CC_BY_4.0-56785e?style=flat-square)](LICENSE)
[![Pan's LiFE group](https://img.shields.io/badge/lab-life--group.cn-07221d?style=flat-square)](https://life-group.cn)

**Feedback-first AI skills for scientific writing.**<br>
They tell you what to fix and why. They don't turn your paper into generic AI prose.

</div>

---

## ✦ Why

> *Writing is not the last step after the science is done. It is how you find out what you actually think.*

These skills come out of **"写清楚才能想明白" (Write clearly to think clearly)**, the writing
workshop of [Pan's LiFE group](https://life-group.cn) at ShanghaiTech University. Each skill
packs one part of the workshop into something you can use while you write: a model to think
with, a short diagnosis, and suggestions you can accept or reject.

- **Feedback, not ghostwriting.** You get the 3–5 changes most worth making, each with a
  one-line reason. Ask for a full rewrite only when you want one.
- **Your science stays yours.** The skills never invent data, results or references. Anything
  missing becomes a placeholder like `[value ± error]` or `[TODO: …]`.
- **Light teaching.** One line of "why" per suggestion. Ask for more and you get more.
- **Any language.** The skills are written in English and answer in the language you use.

## ✦ Five skills, one paper

```mermaid
flowchart LR
    A["🗺️ life-lit-map<br/><sub>where your question comes from</sub>"] --> B["🦴 life-paper-skeleton<br/><sub>claim · figures · topic sentences</sub>"]
    B --> C["📊 life-figure-plan<br/><sub>one message per figure</sub>"]
    C --> D["🍔 life-paragraph-burger<br/><sub>paragraphs and sentences</sub>"]
    D --> E["🔁 life-revise-respond<br/><sub>revision and referees</sub>"]
    classDef s fill:#e6ede7,stroke:#235745,color:#123e32,stroke-width:1.5px;
    class A,B,C,D,E s;
```

| Skill | Paste… | Ask, for example… | You get |
|---|---|---|---|
| 🗺️ [`life-lit-map`](skills/life-lit-map) | an introduction draft, a reference list, abstracts | *"My literature review reads like a list"* · *"Is the gap clear?"* | a map of groups, key researchers and history around your question; an **S → C → Q → A** outline for the introduction |
| 🦴 [`life-paper-skeleton`](skills/life-paper-skeleton) | results, notes, an outline, a title and abstract | *"How do I turn these results into a paper?"* · *"Fix my title"* | the one-sentence claim, 3–6 core figures, ~15 topic sentences, the hourglass, title and abstract options |
| 📊 [`life-figure-plan`](skills/life-figure-plan) | a figure image, a caption, a panel plan | *"Is this figure clear?"* · *"Which colormap?"* | the figure's message, prioritized fixes (layout, color, honest data display), a caption skeleton |
| 🍔 [`life-paragraph-burger`](skills/life-paragraph-burger) | a paragraph or section | *"Does this flow?"* · *"Check my introduction"* | a sentence-by-sentence "burger map" (topic sentence · support · close), the changes most worth making, what to keep |
| 🔁 [`life-revise-respond`](skills/life-revise-respond) | referee reports, a draft reply, a cover letter, original vs AI-polished text | *"Major revision. How do I reply?"* · *"Can I use the AI-polished version?"* | a triage table, the decisions only you can make, point-by-point drafts with `[TODO]`s, a hedge check |

You don't need to name a skill. Paste your text and ask; the matching skill loads by itself.

## ✦ Install

The skills are plain `SKILL.md` folders ([Agent Skills](https://agentskills.io) format) with
no scripts or dependencies, so they work in **Claude Code, Codex, Antigravity, Gemini CLI,
Cursor, GitHub Copilot** and many other agents. Pick whichever route suits you.

### One command, any agent

```bash
npx skills add zzirui321-rgb/life-writing-skills -g
```

The [skills CLI](https://github.com/vercel-labs/skills) (Node.js 22.20+) asks which agents to
install to. Drop `-g` to install into the current project only.

### Claude Code: as a plugin

```text
/plugin marketplace add zzirui321-rgb/life-writing-skills
/plugin install life-writing@life-writing-skills
```

The skills appear as `life-writing:life-paragraph-burger` and so on. `/plugin` shows, updates
or removes them.

### Codex: as a plugin

```bash
codex plugin marketplace add zzirui321-rgb/life-writing-skills
```

Then open `/plugins` in Codex and install **LiFE Writing**. To call a skill by name, type `$`
(for example `$life-revise-respond`) or run `/skills`.

### Install script (any agent, no Node.js)

```bash
git clone https://github.com/zzirui321-rgb/life-writing-skills.git
cd life-writing-skills
./install.sh                    # every agent found on this machine
./install.sh codex antigravity  # or name the agents
```

On Windows (PowerShell):

```powershell
git clone https://github.com/zzirui321-rgb/life-writing-skills.git
cd life-writing-skills
powershell -ExecutionPolicy Bypass -File .\install.ps1 codex antigravity
```

Add `--link` (`-Link` on Windows) to link instead of copy, so `git pull` updates the skills.
Run with `--uninstall` (`-Uninstall`) to remove them. The scripts only create or delete
folders named `life-*`.

| Agent | Script name | Skill folder |
|---|---|---|
| Claude Code | `claude` | `~/.claude/skills` |
| Codex (CLI, IDE, app) | `codex` | `~/.agents/skills` |
| Gemini CLI | `gemini` | `~/.agents/skills` |
| Antigravity (app and CLI) | `antigravity` | `~/.gemini/config/skills` |
| Cursor | `cursor` | `~/.cursor/skills` |
| GitHub Copilot | `copilot` | `~/.copilot/skills` |
| OpenCode | `opencode` | `~/.config/opencode/skills` |
| Windsurf | `windsurf` | `~/.codeium/windsurf/skills` |
| Trae · Trae CN | `trae` · `trae-cn` | `~/.trae/skills` · `~/.trae-cn/skills` |
| Qwen Code | `qwen` | `~/.qwen/skills` |
| Kiro | `kiro` | `~/.kiro/skills` |
| Qoder | `qoder` | `~/.qoder/skills` |
| CodeBuddy | `codebuddy` | `~/.codebuddy/skills` |
| Kimi Code CLI, Cline, Warp, Zed, Amp, other agents that read `~/.agents/skills` | `universal` | `~/.agents/skills` |

The Claude Code, Codex, Gemini CLI and Antigravity folders are taken from each tool's own
documentation. The others follow the skills CLI's
[agent table](https://github.com/vercel-labs/skills/blob/main/docs/agents.md). Agents change
their folders from time to time, so if a skill doesn't show up, check the agent's docs.
Restart the agent after installing.

**For one project only:** copy the `life-*` folders into the project's `.agents/skills/`.
Codex, Antigravity, Gemini CLI, Cursor and GitHub Copilot all read that folder.

### claude.ai

Zip one skill folder (for example `skills/life-paragraph-burger/`) and upload it under
**Settings → Capabilities → Skills**.

## ✦ How we test

Every skill ships with fictional test cases in `skills/<name>/evals/`. Each case is a prompt
plus written pass/fail checks. We ran each case with and without the skill (one run per
configuration, 16 cases in total):

| Skill | Cases | With skill | Without |
|---|:-:|:-:|:-:|
| life-paragraph-burger | 3 | **100%** | 96% |
| life-lit-map | 3 | **100%** | 85% |
| life-paper-skeleton | 3 | **100%** | 91% |
| life-figure-plan | 3 | **100%** | 82% |
| life-revise-respond | 4 | **100%** | 92% |

The base model is already good at this. The difference is mostly **restraint**. Without the
skills, the model tends to fill gaps with plausible numbers, mechanisms or results the authors
never gave. With the skills, it leaves a placeholder and tells you what to check. These are
small, self-graded tests, not a formal benchmark. To rerun them with Claude Code, go to a
skill's folder and run `claude plugin eval . --allow-tools Write,Edit,Bash` (add `--scaffold`
for `life-figure-plan`). These are real, billed model runs.

## ✦ About Pan's LiFE group

<img src="assets/pan-life-icon.svg" width="44" align="left" alt="">

**Pan's LiFE — Light interaction with Free Electron**<br>
School of Physical Science and Technology, ShanghaiTech University · PI: Yiming Pan (潘义明)

We study how light and free electrons exchange energy, momentum and information, from
theory to experiment:

- **Ultrafast, strong-field and free-electron quantum optics:** dielectric laser
  acceleration, free-electron radiation, PINEM, attosecond control, quantum weak measurement.
- **Topological photonics, photonic time crystals and quantum simulation:** Floquet
  engineering, synthetic dimensions, momentum-bandgap solitons, nonlinear space-time dynamics.
- **Condensed matter, quantum engineering and AI for Science:** Weyl semimetals, quantum
  transport, neural and Koopman operators.

🌐 [life-group.cn](https://life-group.cn) · 🎓 [Google Scholar](https://scholar.google.com/citations?user=tDrBbUsAAAAJ) ·
📺 [Bilibili](https://space.bilibili.com/1264763684) · ✍️ [Zhihu](https://www.zhihu.com/people/yimingpan-1204/columns)

**Join us.** Students interested in physics, optics, electronics or engineering are
welcome. See [life-group.cn](https://life-group.cn) for how to get in touch.

## ✦ Contributing

Issues and pull requests are welcome: a sharper example, a missing check, a test case
that breaks a skill.

Please **do not** add unpublished manuscripts or referee reports. Use the git-ignored
`local-evals/` folder for private test material. Examples from published papers should be
teaching rewrites, not copied text.

## ✦ License and credits

Text and skills: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Any scripts: MIT.
See [LICENSE](LICENSE).

Workshop and teaching material: Yiming Pan. Skills: Pan's LiFE group. Parts of the skills
and this repository were drafted with the help of Claude (Anthropic) and checked by the
group.
