---
name: research-literature-novelty
description: Investigate closest related work and defensible novelty for a systems/security paper using claim-oriented, primary-source search. Use on explicit requests for literature review, novelty threats, competing baselines, or research-positioning evidence; do not autonomously change the thesis or start experiments.
---

# Research Literature and Novelty

This is an **on-demand, source-grounded investigation**, not an autonomous research planner. The author's manuscript states the target contribution; it does **not** prove novelty. Consult [AGENTS.md](../../../AGENTS.md), [reviewer-checklist.md](../../../docs/reviewer-checklist.md), and the cited sources' own text/official artifacts.

## Procedure

1. **Identify the actual claims.** Read the requested Introduction/Related Work, contribution claims, and relevant design/evaluation context. Select the 1–3 pivotal novelty claims and retain their exact scope and assumptions.
2. **Remove terminology camouflage.** Restate each claim in ordinary technical words without system names, coined phrases, or architecture labels. Distinguish a new problem, method, mechanism, guarantee, interface, and measured tradeoff; an acronym alone is not a contribution.
3. When restricted to supplied sources, compare those sources only. Otherwise apply the [external query rules](../../../AGENTS.md#external-queries) before searching. Derive generic terms for the problem, mechanism, metric, workload, platform or adjacent field. Split distinctive combinations into broader searches. Compare the results with the exact claim locally. Include the strongest known alternatives and record the sanitized queries and coverage gaps.
4. **Verify primary evidence.** Read relevant paper sections and/or official artifacts, not just snippets or abstracts. Verify identity and publication venue/year before recommending a citation. Check the **actual code or artifact** if a supposed limitation may already be implemented but unmentioned in a paper. Mark inaccessible sources unverified; do not infer absence from silence.
5. **Compare fairly.** For each serious candidate, state exactly what it claims/implements, what assumptions it needs, its relevant evaluation, where it overlaps, and what distinction survives. Separate *same problem*, *same mechanism*, *same evaluation*, and *same contribution*.
6. **Assess novelty risk.** Label each load-bearing claim `LOW`, `MEDIUM`, `HIGH`, or `UNVERIFIED` overlap risk, with evidence and the strongest plausible counterargument. Seek contradictory papers and simpler interpretations; distinguish demonstrated overlap from reviewer suspicion.
7. **Extract evaluation consequences.** Identify the few strongest reviewer-expected baselines, citation-only precedents, discriminating ablations, or decisive experiments. Explain what claim each would test and what a tie or loss would mean. **Suggest** these; do not run experiments or revise the thesis.
8. **Coverage pass.** Recheck whether any important claim/community/assumption is unexamined. If searches were limited, explicitly mark the coverage bound and avoid declaring global novelty.

## Separate three judgments

For each pivotal claim, trace the surviving difference to evidence using [claim-evidence.md](../../../docs/claim-evidence.md). Remove system names, implementation size and optional optimizations from the explanation. State the smallest contribution that remains, or explain why a measured combination is itself the contribution.

- **Novelty.** What is genuinely different from the closest demonstrated capability under comparable assumptions? Give the source passage and overlap risk.
- **Significance.** Whose constraint changes, by how much or in what way, and what might another system reuse? Explain why the difference matters independently of its novelty.
- **Necessity.** Which design choices enable that difference, which make it practical, and what could a simpler alternative achieve under the same goals? Label an untested alternative as a hypothesis. Avoid claiming that the proposed design is uniquely necessary.

## Output

Return an auditable summary with:

- **Claim table:** original claim, name-free restatement, closest work, overlap level, surviving distinction.
- **Source table:** primary link/identifier, inspected section or code path, supported fact, uncertainty.
- Give distinct conclusions on novelty, significance and necessity, including counterevidence, missing fair comparisons and unresolved questions. The author decides how to frame the contributions.
- **Actionable options:** additional sources, baselines, and decisive tests ranked by importance; author-facing framing alternatives clearly labeled as proposals.

If the author also requests BibTeX, follow the [BibTeX retrieval rules](../citation-check/SKILL.md#bibtex-retrieval). A literature search alone does not authorize bibliography edits.

Do not invent references, silently shrink or enlarge contribution claims, write `reference.bib`, create permanent literature ledgers, or mutate the manuscript unless separately authorized. Research findings are advice, not a replacement for author intent.
