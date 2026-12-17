---
name: iter-refine-writing
description: Run twelve serial rounds of writing refinement and a final semantic preservation check for an entire systems/security manuscript. Use only on explicit request for iterative whole-paper refinement or its read-only audit. Exclude ordinary polishing and PC reviews.
---

# Twelve-round whole-paper writing refinement

Follow [AGENTS.md](../../../AGENTS.md) for edit authority and [writing-style.md](../../../docs/writing-style.md) for prose. Treat the thesis, questions, threat model, mechanisms, evidence and interpretation as author decisions. A missing explicit research-question list does not warrant creating one.

## Before editing

- Identify the actual build target and active manuscript. Include figures, tables, references, relevant appendices and limitations. Record the exact starting text of affected files, including uncommitted changes, before any edit. Protect the user's work throughout. Do not switch branches, stash or commit.
- In read-only mode, perform the checks and propose changes without writing files. Otherwise make small, attributable edits only within the authorized scope. Run the rounds serially. Multi-agent work requires an explicit request.
- Use the references below only where applicable. They supply checks within a round. They do not authorize new experiments, literature surveys, submission checks or separate review cycles.

## Twelve serial rounds

| Round | Focus | What to verify |
|---|---|---|
| 0 | Read and establish the baseline | Read the entire paper. Use [claim-evidence.md](../../../docs/claim-evidence.md) to trace central promises, major numbers, evidence and scope at entry. |
| 1 | Insight and structure | Identify the central insight, contribution hierarchy, paragraph roles and causal links. Flag missing premises and circular arguments. |
| 2 | Abstract and Introduction | Use [intro-structure.md](../rewrite-abstract-intro/references/intro-structure.md) for roles and correspondence. Reorganize only when authorized. |
| 3 | Background and motivation | Establish the significance of the problem, concrete constraints and an accurate account of alternatives. |
| 4 | Threat model and guarantees | Use [security-argument.md](../../../docs/security-argument.md) for pivotal properties. Preserve actors, assumptions, authority, enforcement, exclusions and limits. |
| 5 | Design and implementation | Explain why each decision follows, trace the operational sequence and distinguish proposed, implemented and unsupported cases. |
| 6 | Evaluation | Use [evaluation-methodology.md](../../../docs/evaluation-methodology.md) for questions, fair comparisons, aggregation, causal claims, adverse results and limits of generality. |
| 7 | Related work and citations | Check novelty wording, significance and simpler alternatives. Use [citation-check](../citation-check/SKILL.md) for pivotal claims, missing support and key integrity. |
| 8 | Figures and tables | Use [figure-review.md](../../../docs/figure-review.md) for rendered readability, data, captions, panels and references. Record unavailable visual checks. |
| 9 | Cross-section consistency | Reconcile names, definition order, mechanisms, numbers, units, scope and qualifications from the opening through Discussion and Conclusion. |
| 10 | Language and flow | Refine topic sentences, agency, transitions and overloaded sentences. Apply the defensive-writing audit, retaining material qualifications and negative evidence. |
| 11 | Final preservation audit | Compare with the entry snapshot and claim map. Check for changed meaning or omissions, restore unintended drift from this pass, and verify the final diff and available build. |

## Execution and completion

- After each round, prioritize writing fixes as `MUST FIX`, `SHOULD FIX` or `OPTIONAL` and keep evidence gaps and author decisions separate. Inspect each edit against its starting text, including macros, labels, units, citations and technical meaning. Continue where possible if a source is unavailable and identify affected conclusions.
- Round 11 is for verification and restoration only. Check specifically for changed quantifiers, research questions, baselines, statistical summaries, ordering, trust boundaries and lost limitations. Undo only the agent's own unintended changes. Preserve concurrent author edits.
- After substantive edits use the existing build or checks when available, including on the final version. A successful build establishes compilation only. In a read-only audit compare the proposed changes with the original and state that no edits were applied.
- Return a concise account of each round, affected paths, preservation findings, build status, skipped checks and unresolved scientific decisions. Avoid permanent logs. Report an incomplete pass explicitly if the full manuscript or required rounds were unavailable.
