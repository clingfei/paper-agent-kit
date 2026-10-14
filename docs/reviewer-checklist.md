# Reviewer Checklist: Systems and Security Papers

Use this checklist for **critical review**, not as a template that every section must mechanically repeat. Prioritize issues that could change the paper's acceptance decision. Maintain a distinction between **observed manuscript defects**, **unverified suspicions**, and **proposed improvements**.

## A. Thesis and contribution

- Can a PC member explain the system, the core insight, and why it matters in roughly 30 seconds?
- Does the paper challenge a real existing assumption or solve a meaningful problem, rather than merely applying an existing tool in a new setting?
- Is the contribution a coherent design principle/model rather than a list of mechanisms, desired properties, or a three-item challenge taxonomy?
- Do the actual operational semantics support the claimed model? If components are called layers, do they compose as described?
- Is the Introduction's promise consistent with the actual implementation, evaluated devices, and limitations?

## B. Closest prior work and novelty

- Which two or three existing systems are **closest on the claimed novelty dimension**? Are those the paper's actual comparisons?
- What capability or tradeoff differs, precisely? Is the difference already achievable with existing mechanisms or modest engineering?
- Could an existing paper, library, source file, or unmentioned implementation feature invalidate the asserted gap?
- Are negative claims about alternatives backed by their documentation or measurements rather than hearsay?
- Does the paper fairly distinguish new conceptual insight from implementation effort?

## C. Security model and enforcement (when relevant)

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
- Can each figure/table be read at paper-column size, and does its caption establish the comparison and takeaway without overstating it?
- Does every important citation both exist and support the exact surrounding assertion?
- Are anonymity, format, page limits, appendix rules, and artifact requirements checked against the *current* venue instructions?

## Expected review output

1. Start with a **three-sentence neutral summary** of the problem, proposed approach, and core evaluated result (or note missing evidence).
2. List the **top acceptance-threatening issues first**, with severity `P0` (thesis/security/evidence fatal), `P1` (major revision), or `P2` (clarity/editorial).
3. For each: give **location**, **precise objection**, **reason/evidence or uncertainty**, **strongest counterargument**, and **minimal actionable remedy**.
4. Close with **what is convincing**, **what remains unverified**, and a **30-second champion statement**. Do not invent acceptance probabilities, external reviews, or test outcomes.
5. Do not rewrite the paper as part of a read-only review unless expressly asked; the author decides whether to accept substantive changes.
