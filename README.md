# Paper Agent Kit（Codex / Claude Code）

用于系统与安全论文的**作者主导写作、文献核查与按需审稿**。

## 文件结构

```text
AGENTS.md                           # 唯一的全局权限和准确性规则
CLAUDE.md                           # Claude Code 入口，遵循 AGENTS.md
docs/
  writing-style.md                  # 唯一的详细论文写作规范（发布会原则）
  reviewer-checklist.md             # 审稿标准、严重程度和报告格式
.agents/skills/
  paper-writing/SKILL.md            # 日常段落 / 章节润色
  paper-review/SKILL.md             # 章节级批判性审稿
  citation-check/SKILL.md           # 引用和 BibTeX 核验
  rewrite-abstract-intro/SKILL.md   # Introduction 结构重组、Abstract 对齐
    references/intro-structure.md   # 可复用的段落角色与逻辑映射
  research-literature-novelty/SKILL.md  # 最近相关工作及创新性核查
  iter-refine-writing/SKILL.md      # 显式调用的全文 12 轮写作精修
  iter-review-critique/SKILL.md     # 显式调用的全文对抗性 PC 评审
```

每个 Skill 都有 `agents/openai.yaml` 元数据。实际自动发现能力取决于所用客户端；必要时明确要求读取对应 `SKILL.md`。

## 安装

将本目录**内部内容**合并到 LaTeX 论文仓库根目录（不要求 `main.tex` 位于固定目录）。已有 `AGENTS.md`、`CLAUDE.md` 或 `.agents/skills/` 时请先合并，不要直接覆盖。无需修改现有论文、数据、BibTeX 或编译配置。

- **Codex：** 打开整个论文仓库；重新开始 Codex 会话以加载指令，明确调用 `$skill-name`，或要求读取对应 Skill 文件。
- **Claude Code：** `CLAUDE.md` 引用全局规则；如果希望原生使用 `/skill-name`，可在仓库根目录执行 `mkdir -p .claude && ln -s ../.agents/skills .claude/skills`（`.claude/skills` 未存在时）。也可让 Claude 直接读取指定 `SKILL.md`。

## 写作风格：发布会原则（Claim-Driven Writing）

写作时把论文视为**最强科学贡献的清晰展示，而不是实验过程的工作汇报**：突出关键洞察、先下可证实的论点再给数据、主动解释优势、避免无谓的防御性措辞。Abstract/Introduction 按问题 → 缺口 → 洞察 → 方法 → 最硬证据组织；Evaluation 的每个实验都应承担论证职责；Conclusion 强化主要记忆点。

这是一条**表达规则**，不是改变证据的许可：必须报告影响主张的重要负面结果与权衡，不得事后调整比较口径或隐藏弱项。`paper-review` 与 `iter-review-critique` 仍保持独立、严格的审稿标准。

完整规则只维护在 `docs/writing-style.md`，避免在多个 Skills 中重复。

## 哪些任务调用哪个 Skill

| 任务 | Skill | 修改论文？ |
|---|---|---|
| 简单英文润色、单段精炼、caption | `$paper-writing` | 按请求 |
| 对 Design / Evaluation 单章做问题检查 | `$paper-review` | 默认不修改 |
| 核验引用条目、文献是否支持论断 | `$citation-check` | 默认不修改 |
| 重新组织 Introduction，调整 Abstract | `$rewrite-abstract-intro` | 按明确范围 |
| 调研最接近工作、检验创新性、建议 baseline | `$research-literature-novelty` | 默认不修改 |
| 对完整论文做 12 轮写作精修和语义漂移检查 | `$iter-refine-writing` | 仅显式调用，按授权 |
| 投稿前全文 PC 模拟审稿和反证搜索 | `$iter-review-critique` | 默认不修改 |

**切记：** 日常润色不会自动触发全文 12 轮、全文对抗性审稿或系统性文献调研。新 Skills 不意味着 Agent 获得自主选择研究方向、运行实验或改写科学贡献的权限。

## 可以直接使用的指令

```text
$paper-writing 按发布会原则精炼这段 LaTeX，突出最强且有证据的论点，避免不必要的自我削弱，保持技术语义、条件和引用。
$paper-review 检查 Design 的执行路径、最小权限与关键假设，按 P0/P1/P2 列出问题，不修改正文。
$citation-check 检查 Introduction 中这些引用的元数据与实际支持范围，不自动修改 reference.bib。
$rewrite-abstract-intro 先标注每段承担的角色，再重构 Introduction，并在允许的范围内使 Abstract 与正文一致。
$research-literature-novelty 围绕当前的三个核心主张检索最接近工作，去除自造术语后比较机制和证据，给出创新性风险。
$iter-refine-writing 对整篇论文完成 12 轮串行写作精修，其中包含 Defensive-Writing Audit，最后检查数字、比较口径、引用和技术语义是否偏离原文。
$iter-review-critique 模拟 IEEE S&P PC Reviewer，对全文初读、建立拒稿论点、外部查证并重读，给出证据支持的最终评审，不改论文。
```

## 单一事实来源与安全边界

论文 `.tex` 是作者当前设计叙述的主要来源；代码和原始数据才能独立验证实现与测量，外部主要来源验证已有工作。`AGENTS.md` 定义权限与准确性，`docs/writing-style.md` 定义语言规则，`docs/reviewer-checklist.md` 定义审稿标准，Skills 只管执行流程。无需常驻 `paper-contract.md` 或 `evidence-map.md`。

全文精修不默认要求作者先定义 2–5 个 RQ，不会自动建立研究日志、调用多 Agent，也不强制写入 `docs/paper/`。缺失的科学证据应报告给作者，不得以润色为名编造或删除。

## 升级与检查

1. 确认七个 Skill 的 frontmatter、内部引用和 `agents/openai.yaml` 有效。
2. 如从旧版升级，手动清理已经不再使用的 `docs/paper-contract.md` 和 `docs/evidence-map.md`（若存在）。
3. 检查原有论文、数据、BibTeX 和项目自定义 AGENTS 规则均未被覆盖。
4. 如 Codex 未显示 Skill，重新加载工作区，或明确要求读取该 Skill 的 `SKILL.md`。
