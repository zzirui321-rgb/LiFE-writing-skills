<div align="center">

<img src="assets/banner.svg" alt="LiFE Writing Skills — 写清楚才能想明白" width="100%">

[English](README.md) · **简体中文**

[![Claude Code 插件](https://img.shields.io/badge/Claude_Code-插件-123e32?style=flat-square)](#-安装)
[![技能](https://img.shields.io/badge/技能-5-c4532a?style=flat-square)](#-五个技能一篇论文)
[![适用于](https://img.shields.io/badge/适用于-Claude_·_Codex_·_Antigravity_·_Gemini_·_Cursor-437b52?style=flat-square)](#-安装)
[![许可：CC BY 4.0](https://img.shields.io/badge/许可-CC_BY_4.0-56785e?style=flat-square)](LICENSE)
[![Pan's LiFE 课题组](https://img.shields.io/badge/课题组-life--group.cn-07221d?style=flat-square)](https://life-group.cn)

**给修改意见、而不是替你代写的科研写作 AI 技能包。**<br>
告诉你哪里该改、为什么改，不会把你的论文改成千篇一律的“AI 腔”。

</div>

---

## ✦ 缘起

> *写作不是科研做完之后的最后一步，而是弄清楚自己到底在想什么的过程。*

这套技能来自上海科技大学 [Pan's LiFE 课题组](https://life-group.cn)的写作课
**《写清楚才能想明白》**。每个技能对应课程的一部分，把它变成写作时随手可用的工具：
一个思考框架、一份简短诊断，以及你可以采纳也可以拒绝的修改建议。

- **给意见，不代写。** 只给最值得改的 3–5 处，每处附一句理由。需要全文改写时再明确说。
- **科学判断归作者。** 技能不会编造数据、结果或参考文献，缺的内容会留成
  `[数值 ± 误差]`、`[TODO: …]` 这样的占位符。
- **教学点到为止。** 每条建议一句“为什么”，想深入再追问。
- **中英文都行。** 技能用英文写成，回复语言跟随你的提问语言。

## ✦ 五个技能，一篇论文

```mermaid
flowchart LR
    A["🗺️ life-lit-map<br/><sub>问题从哪里来</sub>"] --> B["🦴 life-paper-skeleton<br/><sub>主张 · 图 · 主题句</sub>"]
    B --> C["📊 life-figure-plan<br/><sub>一张图一个信息</sub>"]
    C --> D["🍔 life-paragraph-burger<br/><sub>段落与句子</sub>"]
    D --> E["🔁 life-revise-respond<br/><sub>修改与审稿回复</sub>"]
    classDef s fill:#e6ede7,stroke:#235745,color:#123e32,stroke-width:1.5px;
    class A,B,C,D,E s;
```

| 技能 | 贴什么 | 怎么问（举例） | 你会得到 |
|---|---|---|---|
| 🗺️ [`life-lit-map`](skills/life-lit-map) | 引言草稿、参考文献列表、一组摘要 | “文献综述像流水账” · “gap 写得不够清楚” · “我的工作在领域里是什么位置” | 按课题组、关键研究者、科学史画出的领域地图，以及 **S → C → Q → A** 的引言提纲 |
| 🦴 [`life-paper-skeleton`](skills/life-paper-skeleton) | 结果、笔记、大纲、标题和摘要 | “这些结果怎么组织成一篇文章” · “帮我改改标题和摘要” | 一句话主张、3–6 张核心图、约 15 个主题句、沙漏结构，以及标题和摘要的备选 |
| 📊 [`life-figure-plan`](skills/life-figure-plan) | 图片、图注、子图规划 | “帮我看看这张图” · “子图怎么排” · “配色怎么选” | 这张图要传达的信息、按优先级排列的修改（布局、配色、诚实的数据呈现）、图注骨架 |
| 🍔 [`life-paragraph-burger`](skills/life-paragraph-burger) | 一段或一节文字 | “逻辑顺不顺” · “帮我看看引言” · “润色一下” | 逐句的“汉堡图”（主题句 · 支撑 · 收束）、最值得改的几处、值得保留的地方 |
| 🔁 [`life-revise-respond`](skills/life-revise-respond) | 审稿意见、回复信草稿、cover letter、AI 润色前后的对照 | “审稿意见回来了，大修怎么回” · “AI 润色后能直接用吗” | 意见分类表、只有作者能做的决定、带 `[TODO]` 的逐条回复草稿、限定语（hedge）检查 |

不必点名技能，直接贴文字提问即可，匹配的技能会自动加载。

## ✦ 安装

每个技能都是一个普通的 `SKILL.md` 文件夹（[Agent Skills](https://agentskills.io) 格式），不含脚本和依赖，
所以 **Claude Code、Codex、Antigravity、Gemini CLI、Cursor、GitHub Copilot** 等众多 agent 都能用。
任选一种方式即可。

### 一条命令，适配任意 agent

```bash
npx skills add zzirui321-rgb/life-writing-skills -g
```

[skills CLI](https://github.com/vercel-labs/skills)（需要 Node.js 22.20 及以上）会询问要装到哪些 agent。
去掉 `-g` 则只装到当前项目。

### Claude Code：以插件安装

```text
/plugin marketplace add zzirui321-rgb/life-writing-skills
/plugin install life-writing@life-writing-skills
```

安装后技能显示为 `life-writing:life-paragraph-burger` 等。输入 `/plugin` 可查看、更新或卸载。

### Codex：以插件安装

```bash
codex plugin marketplace add zzirui321-rgb/life-writing-skills
```

然后在 Codex 里打开 `/plugins`，安装 **LiFE Writing**。想点名调用某个技能，输入 `$`
（例如 `$life-revise-respond`）或运行 `/skills`。

### 安装脚本（任意 agent，无需 Node.js）

```bash
git clone https://github.com/zzirui321-rgb/life-writing-skills.git
cd life-writing-skills
./install.sh                    # 装到本机检测到的所有 agent
./install.sh codex antigravity  # 或指定 agent
```

Windows（PowerShell）：

```powershell
git clone https://github.com/zzirui321-rgb/life-writing-skills.git
cd life-writing-skills
powershell -ExecutionPolicy Bypass -File .\install.ps1 codex antigravity
```

加 `--link`（Windows 用 `-Link`）改为链接而不是复制，之后 `git pull` 即可更新技能。
加 `--uninstall`（`-Uninstall`）卸载。脚本只会创建或删除名为 `life-*` 的文件夹。

| Agent | 脚本参数 | 技能目录 |
|---|---|---|
| Claude Code | `claude` | `~/.claude/skills` |
| Codex（CLI、IDE、桌面端） | `codex` | `~/.agents/skills` |
| Gemini CLI | `gemini` | `~/.agents/skills` |
| Antigravity（桌面端和 CLI） | `antigravity` | `~/.gemini/config/skills` |
| Cursor | `cursor` | `~/.cursor/skills` |
| GitHub Copilot | `copilot` | `~/.copilot/skills` |
| OpenCode | `opencode` | `~/.config/opencode/skills` |
| Windsurf | `windsurf` | `~/.codeium/windsurf/skills` |
| Trae · Trae CN | `trae` · `trae-cn` | `~/.trae/skills` · `~/.trae-cn/skills` |
| 通义 Qwen Code | `qwen` | `~/.qwen/skills` |
| Kiro | `kiro` | `~/.kiro/skills` |
| Qoder | `qoder` | `~/.qoder/skills` |
| 腾讯 CodeBuddy | `codebuddy` | `~/.codebuddy/skills` |
| Kimi Code CLI、Cline、Warp、Zed、Amp 等读取 `~/.agents/skills` 的 agent | `universal` | `~/.agents/skills` |

Claude Code、Codex、Gemini CLI 和 Antigravity 的目录取自各自的官方文档，其余参照 skills CLI 的
[agent 列表](https://github.com/vercel-labs/skills/blob/main/docs/agents.md)。各 agent 偶尔会调整目录，
如果技能没有出现，请查阅该 agent 的文档。安装后请重启 agent。

**只给某个项目用：** 把 `life-*` 文件夹复制到项目的 `.agents/skills/`。Codex、Antigravity、
Gemini CLI、Cursor 和 GitHub Copilot 都会读取这个目录。

### claude.ai 网页版

把单个技能文件夹（例如 `skills/life-paragraph-burger/`）压缩成 zip，在
**Settings → Capabilities → Skills** 上传。

## ✦ 我们怎么测试

每个技能都在 `skills/<名称>/evals/` 里附了虚构的测试用例：一条提示词加若干条可判定通过与否的检查项。
每个用例分别在有、无技能的情况下各跑一次，共 16 个用例：

| 技能 | 用例数 | 有技能 | 无技能 |
|---|:-:|:-:|:-:|
| life-paragraph-burger | 3 | **100%** | 96% |
| life-lit-map | 3 | **100%** | 85% |
| life-paper-skeleton | 3 | **100%** | 91% |
| life-figure-plan | 3 | **100%** | 82% |
| life-revise-respond | 4 | **100%** | 92% |

基础模型本身已经不错，差别主要在**克制**：没有技能时，模型容易用看似合理的数值、机制或结果
填补作者没给的信息；有技能时，它会留下占位符，并告诉你需要核实什么。这些是规模很小、
由我们自己评分的测试，不是正式基准。用 Claude Code 重跑：在某个技能的文件夹里运行
`claude plugin eval . --allow-tools Write,Edit,Bash`（`life-figure-plan` 需另加 `--scaffold`）。
这会产生真实的、计费的模型调用。

## ✦ 关于 Pan's LiFE 课题组

<img src="assets/pan-life-icon.svg" width="44" align="left" alt="">

**Pan's LiFE · 潘义明课题组（Light interaction with Free Electron，光与自由电子）**<br>
上海科技大学 物质科学与技术学院 · 负责人：潘义明（Yiming Pan）

我们研究光与自由电子之间能量、动量和信息的交换，理论与实验兼修：

- **超快、强场与自由电子量子光学**：介质激光加速（DLA）与自由电子辐射、光子诱导近场电子显微镜（PINEM）、阿秒动力学调控、量子弱测量。
- **拓扑光子学、光子时间晶体与量子模拟**：Floquet 工程、合成维度、动量带隙孤子与非线性时空动力学。
- **凝聚态、量子工程与 AI4Science**：Weyl 半金属与量子输运、神经算子与 Koopman 算子。

🌐 [life-group.cn](https://life-group.cn) · 🎓 [Google Scholar](https://scholar.google.com/citations?user=tDrBbUsAAAAJ) ·
📺 [B 站](https://space.bilibili.com/1264763684) · ✍️ [知乎专栏](https://www.zhihu.com/people/yimingpan-1204/columns)

**欢迎加入。** 欢迎对物理、光学、电子信息与工程感兴趣的同学，联系方式见 [life-group.cn](https://life-group.cn)。

## ✦ 参与贡献

欢迎提 Issue 和 Pull Request：更好的例子、遗漏的检查项、能让技能出错的测试用例都很有价值。

请**不要**提交未发表的稿件或审稿意见。私人测试材料请放在已被 git 忽略的 `local-evals/`
文件夹。来自已发表论文的例子应是教学性改写，而非原文照搬。

## ✦ 许可与致谢

文字与技能：[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)；脚本（如有）：MIT。详见 [LICENSE](LICENSE)。

写作课与教学材料：潘义明。技能：Pan's LiFE 课题组。部分技能与本仓库内容在 Claude（Anthropic）
辅助下起草，并经课题组审核。
