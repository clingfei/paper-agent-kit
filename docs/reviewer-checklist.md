# Reviewer Checklist: Systems and Security Papers

Use this checklist for **critical review**, not as a template that every section must mechanically repeat. Prioritize issues that could change the paper's acceptance decision. Maintain a distinction between **observed manuscript defects**, **unverified suspicions**, and **proposed improvements**.

Apply [claim-evidence.md](claim-evidence.md) to the pivotal claims in scope. For a section or a single figure, follow only the dependencies needed to judge that material. For a full review, connect the claims across the submitted paper.

## A. Thesis and contribution

- Can a PC member explain the system, the core insight, and why it matters in roughly 30 seconds?
- Does the paper challenge a real existing assumption or solve a meaningful problem, rather than merely applying an existing tool in a new setting?
- Is the contribution a coherent design principle/model rather than a list of mechanisms, desired properties, or a three-item challenge taxonomy?
- Do the actual operational semantics support the claimed model? If components are called layers, do they compose as described?
- Is the Introduction's promise consistent with the actual implementation, evaluated devices, and limitations?
- **Significance.** What changes for users, practitioners or researchers if the contribution holds? Could that consequence matter even if the techniques are familiar?
- **Necessity.** Under the same assumptions and goals, what would a simpler design lose? Separate the central idea, mechanisms essential to it and optimizations needed for practicality. Treat apparent necessity as a question when no comparison is available.

## B. Closest prior work and novelty

- Which two or three existing systems are **closest on the claimed novelty dimension**? Are those the paper's actual comparisons?
- What capability or tradeoff differs, precisely? Is the difference already achievable with existing mechanisms or modest engineering?
- Could an existing paper, library, source file, or unmentioned implementation feature invalidate the asserted gap?
- Are negative claims about alternatives backed by their documentation or measurements rather than hearsay?
- Does the paper fairly distinguish new conceptual insight from implementation effort?

## C. Security model and enforcement (when relevant)

Use [security-argument.md](security-argument.md) for each pivotal guarantee. Select relevant checks from the questions below.

- Are adversary capabilities, trusted components, assumptions, protected assets, and excluded attack classes explicit?
- Is it clear what a compromised component can do within its own domain, and what it cannot do to other domains or privileged resources?
- Are *data access*, *instruction/control-flow access*, and *authority via privileged services* distinguished where they differ?
- Are crossing gates, capability checks, instance/task associations, memory sharing, and device permissions enforced by a trusted party?
- Have nested calls, re-entrancy, concurrency, interrupts, task preemption/migration, resource teardown, and asynchronous completion been considered where relevant?
- Can DMA, MMIO, device configuration, or external writable references bypass CPU-enforced protections? Are copy-on-write interactions and permissions specified?
- Are untrusted identifiers, buffer bounds, object ownership, and resource lifetimes validated to prevent cross-domain confusion and stale-reference abuse?
- Do attack evaluations actually match the stated threat model, rather than weaker bugs or excluded attacker powers?
- Is the distinction between memory protection and confused-deputy resistance both stated and enforced, not merely asserted?

## D. Design and correctness

- Does the execution sequence make clear who runs code, where it runs, and who retains scheduling, resource, and authorization control?
- Is the architectural isolation boundary consistently described across text, diagrams, and adapters?
- Is every optimization linked to the bottleneck it addresses and the correctness/security invariant it preserves?
- Are platform-specific assumptions, resource limits, compatibility constraints, and failure modes acknowledged?
- Are the most important edge cases and negative interactions between mechanisms discussed?

## E. Evaluation and empirical support

Use [evaluation-methodology.md](evaluation-methodology.md) when the judgment turns on experiment design, arithmetic, statistical interpretation or attribution.

- Does each major question have a directly relevant experiment and an explicit answer, or an honest evidence gap?
- Are baselines credible and configured fairly? Are native/alternate paths, overhead decomposition, and ablation used when necessary?
- Are absolute values, units, hardware, workloads, trials, and aggregation visible wherever normalized ratios alone are misleading?
- Are throughput and latency both considered when they affect the claim, including tail latency under relevant concurrency/load?
- Does the chosen benchmark exercise the mechanism? Are representative real devices/applications used where claimed?
- Do reported improvements follow from raw data, without cherry-picking, hidden exclusions, or overgeneralization across platforms?
- Are tradeoffs (memory footprint, initialization, CPU utilization, contention, portability) honestly reported?
- Are sensitivity tests or counterexamples needed to distinguish the claimed cause from simpler explanations?

## F. Writing, figures, citations, and submission

- Are central terms defined before use and used consistently across Abstract, Introduction, Design, and Evaluation?
- Does the background describe existing systems neutrally before criticism appears in the appropriate section?
- For claim-bearing figures and tables, apply [figure-review.md](figure-review.md). Does the rendered evidence support the caption and surrounding interpretation?
- Does every important citation both exist and support the exact surrounding assertion?
- If submission compliance is in scope, use [submission-check](../.agents/skills/submission-check/SKILL.md) for the requested venue and stage. Keep compliance findings separate from scientific merit.

## Weigh each objection

- **Severity** describes the impact if the concern holds. `P0` jeopardizes the central thesis, guarantee or evidence. `P1` requires a substantial correction or justification. `P2` affects clarity or presentation.
- **Confidence** describes the basis for the objection. `HIGH` has direct, matching evidence. `MEDIUM` needs a limited inference or has incomplete coverage. `LOW` depends on a material unresolved premise. State the reason, particularly for a high-impact uncertainty.
- **Disposition** tracks a challenged objection after reconsidering the strongest defense. `CONFIRMED` stands on evidence. `PARTIALLY RESOLVED` retains only the stated residual concern. `DISMISSED` has been answered. `UNRESOLVED` needs a specific missing fact. This judgment concerns the objection, independently of the support status of the authors' claim.

An omitted explanation can be confirmed while the implementation remains unknown. Report potential consequences conditionally. Keep dismissed objections out of the ranked defects. Never manufacture a rejection argument or scores to fill the format.

## Expected review output

1. For focused reviews, lead with findings on the requested material. For a full review, introduce the problem, approach and strongest evaluated result or evidence gap in three neutral sentences.
2. Rank the consequential issues first. Include location, objection, severity, confidence, evidence or uncertainty, strongest defense, remaining impact and minimal remedy. Give a disposition for reassessed objections. Separate what the existing text can clarify from what requires evidence or an author decision.
3. State what holds up and what remains unchecked. Reserve the 30-second champion statement and accept/reject discussion for full reviews. If no substantive defect survives, say so.
4. Keep read-only reviews separate from editing. Do not invent acceptance probabilities, external reviews or test outcomes.
