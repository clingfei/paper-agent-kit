# Paper Agent Kit（Codex / Claude Code）

Paper Agent Kit 面向系统与安全会议，提供十个 Skill，支持作者主导的论文写作、文献核查、实验审计、模拟审稿、投稿检查与审稿回复。

写作和学术评审无需预先选定会议。评审重点由论文的研究问题、核心主张和证据决定。涉及篇幅、匿名、材料提交或审稿回复限制时，按目标会议当年对应投稿方向、轮次和阶段的官方要求核实。

## 文件结构

```text
AGENTS.md                           # 唯一的全局权限和准确性规则
CLAUDE.md                           # Claude Code 入口，遵循 AGENTS.md
install.sh                          # 将工具包按标准布局软链接到论文仓库
docs/
  writing-style.md                  # 唯一的详细论文写作规范（发布会原则）
  reviewer-checklist.md             # 审稿标准、严重程度、可信度与质疑复核
  claim-evidence.md                 # 主张与证据的双向核对
  security-argument.md              # 安全属性、前提、不变量与执行机制
  evaluation-methodology.md         # 实验设计、指标、归因和适用范围
  figure-review.md                  # 绘图字体、图表论证、实际版面和数据一致性
.agents/skills/
  paper-writing/SKILL.md            # 局部撰写、润色和结构调整
  paper-review/SKILL.md             # 章节级批判性审稿
  evaluation-audit/SKILL.md         # 实验方法和定量结果核查
    scripts/compare.py              # 可选的成对指标复算工具
  citation-check/SKILL.md           # 获取 BibTeX，分别核验文献条目与论断支持度
  rewrite-abstract-intro/SKILL.md   # Introduction 结构重组、Abstract 对齐
    references/intro-structure.md   # 可复用的段落角色与逻辑映射
  research-literature-novelty/SKILL.md  # 最近相关工作及创新性核查
  iter-refine-writing/SKILL.md      # 显式调用的全文 12 轮写作精修
  iter-review-critique/SKILL.md     # 显式调用的全文对抗性 PC 评审
  submission-check/SKILL.md         # 会议、轮次与投稿阶段的合规检查
  rebuttal-response/SKILL.md        # 审稿意见分析、回复撰写与核对
```

每个 Skill 都有 `agents/openai.yaml` 元数据。实际自动发现能力取决于所用客户端；必要时明确要求读取对应 `SKILL.md`。

## 安装

推荐使用 `install.sh` 将工具包软链接到论文仓库根目录（后续更新本仓库即可对所有论文自动生效）：

```bash
/path/to/paper-agent-kit/install.sh /path/to/paper-repo
# 可选：--claude 同时建立 .claude/skills；--git-exclude 写入 .git/info/exclude；--force 备份冲突文件后替换
```

脚本会将 `AGENTS.md`、`CLAUDE.md`、`docs` 和 `.agents/skills` 软链接到目标目录（保留 `.agents/` 为本地真实目录，以便在 `.agents/rules/` 中存放单篇论文独有的规则）。也可手动将上述文件合并到 LaTeX 论文仓库根目录；`main.tex` 可以位于子目录，无需修改论文、数据、BibTeX 或编译配置。

- **Codex：** 打开整个论文仓库；重新开始 Codex 会话以加载指令，明确调用 `$skill-name`，或要求读取对应 Skill 文件。
- **Claude Code：** `CLAUDE.md` 引用全局规则；如果希望原生使用 `/skill-name`，可在仓库根目录执行 `mkdir -p .claude && ln -s ../.agents/skills .claude/skills`（`.claude/skills` 未存在时）。也可让 Claude 直接读取指定 `SKILL.md`。

<details>
<summary>从七个 Skill 的版本迁移</summary>

合并现有文件的改动时，补齐 `evaluation-audit`、`submission-check` 和 `rebuttal-response` 三个 Skill，以及 `docs/` 下的 `claim-evidence.md`、`security-argument.md`、`evaluation-methodology.md` 和 `figure-review.md`。

若项目仍保留旧版的 `docs/paper-contract.md` 或 `docs/evidence-map.md`，先保留其中独有的内容。确认没有其他文件引用它们后，可按需清理。

</details>

## 写作风格：发布会原则（Claim-Driven Writing）

写作时把论文视为**最强科学贡献的清晰展示，而不是实验过程的工作汇报**：突出关键洞察、先下可证实的论点再给数据、主动解释优势、避免无谓的防御性措辞。Abstract/Introduction 按问题 → 缺口 → 洞察 → 方法 → 最硬证据组织；Evaluation 的每个实验都应承担论证职责；Conclusion 强化主要记忆点。

这是一条**表达规则**，不是改变证据的许可：必须报告影响主张的重要负面结果与权衡，不得事后调整比较口径或隐藏弱项。`paper-review` 与 `iter-review-critique` 仍保持独立、严格的审稿标准。

完整规则只维护在 `docs/writing-style.md`，避免在多个 Skills 中重复。

新绘或修改插图时，图内文字统一使用 **Times New Roman**，导出后核查实际字体。正文和图注沿用论文模板。只有明确要求检查项目排版时，才按这项约定核对已有插图。常规审稿和实验审计关注可读性与数据表达。投稿检查仅按明确适用于插图的官方规定判断字体是否合规。详见[绘图与字体检查](docs/figure-review.md)。

## 哪些任务调用哪个 Skill

| 任务 | Skill | 修改论文？ |
|---|---|---|
| 在 Design 中论证设计决策、重写单个开头段落、调整局部结构、润色正文或图注 | `$paper-writing` | 按请求 |
| 评审一个章节、论证、安全属性或图表 | `$paper-review` | 默认不修改 |
| 核查实验设计、统计口径、具体数字或因果归因 | `$evaluation-audit` | 只读 |
| 获取 BibTeX、核查引用格式与元数据，或评估原文对论断的支持程度 | `$citation-check` | 默认不修改 |
| 重构 Introduction 的整体论证，核对或调整 Abstract | `$rewrite-abstract-intro` | 按明确范围 |
| 调研最接近工作、检验创新性、建议 baseline | `$research-literature-novelty` | 默认不修改 |
| 对完整论文做 12 轮写作精修和语义漂移检查 | `$iter-refine-writing` | 仅显式调用，按授权 |
| 全文 PC 模拟审稿、反证核查与质疑复核 | `$iter-review-critique` | 显式请求，只读 |
| 检查特定会议、年份、轮次和阶段的投稿要求 | `$submission-check` | 只读 |
| 分析真实审稿意见、起草或检查回复 | `$rebuttal-response` | 默认只返回分析或回复草稿 |

以 Evaluation 为例，润色一段文字用 `$paper-writing`，评审整节是否讲清楚实验结论用 `$paper-review`，核对数据、对照组和因果归因用 `$evaluation-audit`。日常润色不会自动启动全文精修、全文审稿或系统性文献调研。多 Agent 协作和新实验均需作者明确要求。

## 可以直接使用的指令

以下示例使用 Codex 的 `$skill-name` 语法。Claude Code 用户按上文建立软链接后，将开头的 `$` 换成 `/` 即可，例如把 `$paper-writing` 换成 `/paper-writing`。

```text
$paper-writing 按发布会原则精炼这段 LaTeX，突出最强且有证据的论点，避免不必要的自我削弱，保持技术语义、条件和引用。
$paper-review 检查 Design 的执行路径、最小权限与关键假设，按 P0/P1/P2 列出问题，不修改正文。
$evaluation-audit 检查这组实验的基线和统计口径，复算表中的开销，区分已核验的原始数据和仅从表格复算的结果。
$citation-check 检查 Introduction 中这些引用的元数据与实际支持范围，不自动修改 reference.bib。
$rewrite-abstract-intro 先标注每段承担的角色，再重构 Introduction，并在允许的范围内使 Abstract 与正文一致。
$research-literature-novelty 检索最接近的工作，分别评估核心主张的创新性、重要性和设计必要性。
$iter-refine-writing 对整篇论文完成 12 轮串行写作精修，其中包含 Defensive-Writing Audit，最后检查数字、比较口径、引用和技术语义是否偏离原文。
$iter-review-critique 从系统与安全会议 PC 成员的角度评审全文，查证并复核主要质疑，权衡论文的贡献与仍然成立的问题，不改论文。
$submission-check 根据目标会议本轮投稿的官方要求检查所附 PDF，区分已确认的问题和需要作者核实的表单项。
$rebuttal-response 根据原始投稿和收到的审稿意见，按本轮回复规则草拟英文逐点回复，将待作者确认的问题放在回复之外。
```

## 审稿时如何区分证据和判断

审查核心主张时，对照生效的正文、图表与限制条件，再单独说明实际查过的代码、原始数据或原始文献。`SUPPORTED`、`PARTIAL`、`UNVERIFIED` 和 `CONTRADICTED` 分别表示证据支持、部分支持、尚未核实和存在明确反证。映射只用于当前任务。

审稿意见的严重程度（P0/P1/P2）与证据可信度（HIGH/MEDIUM/LOW）分别判断。全文审稿依次从系统、安全、普通 PC 成员三个视角审视论文，复读后交代哪些质疑成立、部分解决、已排除或仍待核实。已排除的质疑不计入缺陷。全文精修保留 12 轮，安全论证、实验方法和图表各有单独一轮，最后一轮仅核对和恢复技术原意。

投稿检查按官方规则区分强制项、建议项、可选项和适用范围，再判断材料是否满足要求。回复审稿人时以实际投稿版本和分配到的回复形式为准。工具包不会自行上传材料、提交表单或发送回复。

## 单一事实来源与安全边界

对外检索文献时，只使用已发表文献的公开元数据或去标识化的通用技术关键词。未公开的标题、手稿原文、项目代号、审稿意见和能关联双盲投稿与作者身份的信息均保留在本地。若关键词组合仍可能暴露投稿信息，改用更概括的词分别查询，或仅核对本地证据并说明未核实的部分。

新增或替换的 BibTeX 条目只从 **Google Scholar** 或 **会议官方网站** 获取，并在回复中注明来源链接。DBLP、Crossref 和出版社记录只用于查找文献或交叉核对元数据。若两个指定来源都无法提供对应版本的条目，说明原因，保留原有引用，不自行生成条目。详见 [BibTeX 获取规则](.agents/skills/citation-check/SKILL.md#bibtex-retrieval)。

作者的设计描述以当前编译生效的 LaTeX 正文为准。核实实现时查代码，核实测量时查原始数据，核实已有工作时查原始文献。

[AGENTS.md](AGENTS.md) 规定权限与准确性要求。各 Skill 负责执行流程，按任务选用六份共享规范。

| 任务 | 共享规范 |
|---|---|
| 撰写和评审论文 | [写作规范](docs/writing-style.md) 指导表达，[审稿清单](docs/reviewer-checklist.md) 独立规定评审标准和问题分级 |
| 核对核心主张和安全保证 | [主张与证据](docs/claim-evidence.md) 区分正文支持与独立核验，[安全论证](docs/security-argument.md) 检查假设、不变量和执行机制 |
| 审查实验和图表 | [实验方法](docs/evaluation-methodology.md) 指导比较、复算与归因，[图表审查](docs/figure-review.md) 检查可读性与数据表达 |

全文精修不默认要求作者先定义 2–5 个 RQ，不会自动建立研究日志、调用多 Agent，也不强制写入 `docs/paper/`。缺失的科学证据应报告给作者，不得以润色为名编造或删除。
