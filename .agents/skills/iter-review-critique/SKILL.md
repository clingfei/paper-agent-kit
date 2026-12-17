---
name: iter-review-critique
description: Perform a read-only adversarial PC review of an entire systems/security paper, with independent reading, primary-source checks, full rereading and a simulated PC discussion. Use only for an explicit full-paper review or whole-paper scientific readiness assessment. Use submission-check for venue compliance.
---

# Adversarial full-paper review

Review the entire active submission as a connected argument. Follow [reviewer-checklist.md](../../../docs/reviewer-checklist.md) for impact, confidence, disposition and reporting. Do not edit the paper or run experiments. The three perspectives below are serial checks by the same reviewer. Delegate only on explicit author request.

## Phase 1 — Independent full read

- Identify the submission version under [AGENTS.md](../../../AGENTS.md). Read the entire main paper, all claim-bearing figures and tables, relevant appendices and bibliography. Distinguish evidence the paper supplies directly from optional material and private author evidence.
- Before consulting prior reviews, author defenses or private artifacts, summarize the problem, stakes, insight, contribution, assumptions and actual results. Record the strongest plausible rejection hypotheses and what could resolve them. Disclose relevant prior context or missing material that limits an independent reading.
- Trace every pivotal claim using [claim-evidence.md](../../../docs/claim-evidence.md). Complete the independent verification part in phase 3. Keep the map temporary.

## Phase 2 — Challenge the case from three perspectives

1. **Systems.** Does the execution model realize the design under its stated conditions? Which comparisons distinguish end-to-end benefit from the contribution of a particular mechanism? Use [evaluation-methodology.md](../../../docs/evaluation-methodology.md) for decisive empirical questions.
2. **Security.** Use [security-argument.md](../../../docs/security-argument.md) to trace each pivotal guarantee, including the relevant assumptions, enforcement, composition and residual limits. Distinguish an incomplete argument from an established defect.
3. **General PC.** Explain the smallest surviving insight in ordinary language. Judge novelty, significance and the need for complexity separately. Could the closest work or a simpler alternative provide the same capability under comparable constraints? Would the main result still matter?

For each major objection identify the affected claim, possible impact, strongest defense and deciding evidence. Merge duplicates across perspectives. Prioritize by potential effect on the decision.

## Phase 3 — Targeted verification

- Apply the [external query rules](../../../AGENTS.md#external-queries) before each lookup. Keep submission-specific claims and review notes local. Search by published reference metadata or general technical concepts, then assess the sources against the objections locally.
- Check the strongest alternatives, expected comparisons and contrary evidence against primary publications, official artifacts and benchmark documentation. Record links and inspected passages. Reserve the broader `research-literature-novelty` investigation for an explicit request.
- Inspect matching code or raw data where available. Preserve the paper-only assessment alongside independent findings. If a source is inaccessible, a search is out of scope or a version is unclear, name the gap and qualify the affected judgment.

## Phase 4 — Reread and adjudicate

- Reread all sections and claim-bearing figures with the new evidence. Use [figure-review.md](../../../docs/figure-review.md) to check rendered panels, captions and interpretation. Reconcile actors, properties, notation, metrics, comparisons, qualifiers and limitations across sections. Compare revisions only when a baseline was supplied or identified.
- Revisit **every major initial objection** against the strongest defense. Give each a disposition under [reviewer-checklist.md](../../../docs/reviewer-checklist.md) and explain what changed. Retire answered objections, isolate the residual issue in partial cases and state what would resolve each open question.

## Phase 5 — Findings and PC discussion

1. Give a neutral three-sentence summary and state the central insight in plain language.
2. Present the strongest surviving rejection argument, if any, then ranked findings with severity and confidence. Include the closest-work and baseline implications. Briefly account for dismissed objections separately.
3. Give the strongest accurate 30-second case for acceptance. Weigh it against the rejection case and explain which consideration drives the judgment. Distinguish text-only clarifications from evidence gaps. Identify the single most decision-relevant additional check if warranted.
4. Report which sections, rendered figures, external sources, versions and raw artifacts were actually inspected, material scope changes and remaining uncertainty. If the complete read or reread was impossible, label the review partial. Do not invent votes or probabilities.
