---
name: research-literature-novelty
description: Investigate closest related work and defensible novelty for a systems/security paper using claim-oriented, primary-source search. Use on explicit requests for literature review, novelty threats, competing baselines, or research-positioning evidence; do not autonomously change the thesis or start experiments.
---

# Research Literature and Novelty

This is an **on-demand, source-grounded investigation**, not an autonomous research planner. The author's manuscript states the target contribution; it does **not** prove novelty. Consult `AGENTS.md`, `docs/reviewer-checklist.md`, and the cited sources' own text/official artifacts.

## Procedure

1. **Identify the actual claims.** Read the requested Introduction/Related Work, contribution claims, and relevant design/evaluation context. Select the 1–3 pivotal novelty claims and retain their exact scope and assumptions.
2. **Remove terminology camouflage.** Restate each claim in ordinary technical words without system names, coined phrases, or architecture labels. Distinguish a new problem, method, mechanism, guarantee, interface, and measured tradeoff; an acronym alone is not a contribution.
3. **Build independent searches per claim.** Search at least the applicable axes: same **problem**, **claim**, **mechanism**, **evaluation metric**, workload/platform, and adjacent research communities. Include the strongest known candidate systems, not just similarly named work. Record important queries and known coverage gaps.
4. **Verify primary evidence.** Read relevant paper sections and/or official artifacts, not just snippets or abstracts. Verify identity and publication venue/year before recommending a citation. Check the **actual code or artifact** if a supposed limitation may already be implemented but unmentioned in a paper. Mark inaccessible sources unverified; do not infer absence from silence.
5. **Compare fairly.** For each serious candidate, state exactly what it claims/implements, what assumptions it needs, its relevant evaluation, where it overlaps, and what distinction survives. Separate *same problem*, *same mechanism*, *same evaluation*, and *same contribution*.
6. **Assess novelty risk.** Label each load-bearing claim `LOW`, `MEDIUM`, `HIGH`, or `UNVERIFIED` overlap risk, with evidence and the strongest plausible counterargument. Seek contradictory papers and simpler interpretations; distinguish demonstrated overlap from reviewer suspicion.
7. **Extract evaluation consequences.** Identify the few strongest reviewer-expected baselines, citation-only precedents, discriminating ablations, or decisive experiments. Explain what claim each would test and what a tie or loss would mean. **Suggest** these; do not run experiments or revise the thesis.
8. **Coverage pass.** Recheck whether any important claim/community/assumption is unexamined. If searches were limited, explicitly mark the coverage bound and avoid declaring global novelty.

## Output

Return an auditable summary with:

- **Claim table:** original claim, name-free restatement, closest work, overlap level, surviving distinction.
- **Source table:** primary link/identifier, inspected section or code path, supported fact, uncertainty.
- **Assessment:** strongest novelty threats and counterevidence, missing fair comparisons, likely reviewer objections.
- **Actionable options:** additional sources, baselines, and decisive tests ranked by importance; author-facing framing alternatives clearly labeled as proposals.

Do not invent references, silently shrink or enlarge contribution claims, write `reference.bib`, create permanent literature ledgers, or mutate the manuscript unless separately authorized. Research findings are advice, not a replacement for author intent.
