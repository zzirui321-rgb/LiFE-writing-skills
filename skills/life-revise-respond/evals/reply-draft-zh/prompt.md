---
tags: [skill-creator]
max_turns: 20
timeout_seconds: 600
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit, Bash]
---

审稿意见回来了，大修。下面是两位审稿人的意见和我们的打算，帮我起草回复信。

论文题目：Thermal annealing raises the intrinsic Q of silicon nitride microrings threefold

Referee 1
1. The authors claim that annealing increases the intrinsic Q by a factor of three. However, only one device is shown before and after annealing. How reproducible is this? Measurement artifacts (e.g., coupling changes) could explain part of the change.
2. The abstract states that annealing "eliminates hydrogen-related absorption". The data only show a reduction of the 1520 nm absorption feature. Please tone down this statement.
3. Fig. 2 is hard to read; the bar chart hides the spread of the data.
4. The authors should cite and discuss the recent works [A] and [B] on annealed SiN resonators.

Referee 2
1. The novelty is limited. Annealing of SiN to remove N–H bonds is well known (e.g., Ref. [C]). What is new here?
2. Did the annealing change the ring dimensions or the coupling gap? A change in coupling could be mistaken for a change in intrinsic Q.
3. Please provide the annealing temperature profile and atmosphere.

我们的情况：
- R1.1：我们后来又测了 2 个器件，趋势一样，但数据还没整理。本征 Q 和耦合 Q 是用欠耦合模型拟合透射谱同时得到的。
- R1.2：同意，改。
- R1.3：同意，打算改成每次测量的散点图。
- R1.4：[A] 确实相关；[B] 讲的是 LPCVD 厚膜，我们是 PECVD 薄膜，关系不大。
- R2.1：不同意。[C] 是 1200 °C 高温退火，和 CMOS 后端工艺不兼容；我们的退火温度在 400 °C 以下。
- R2.2：和 R1.1 有关。退火前后的 SEM 照片我们有，但没有做定量对比。
- R2.3：可以补，放在 Methods。
