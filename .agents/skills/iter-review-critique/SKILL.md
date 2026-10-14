---
name: iter-review-critique
description: Perform an explicit, read-only, whole-paper adversarial systems/security PC review with an initial blind read, reject-argument map, primary-source verification, full reread, and evidence-grounded verdict. Use only when the user requests full-paper review or simulated submission readiness, not for routine section review.
---

# Adversarial Full-Paper Review

Act as a fair but skeptical senior PC reviewer. Unlike `paper-review` (which can focus on one section), this Skill **must** examine the entire paper as a connected claim and is **read-only by default**. Consult `docs/reviewer-checklist.md` for security/systems criteria, P0/P1/P2 severity, and report format.

## Phase 1 — Independent full read

- Discover the real manuscript entrypoint. Read Abstract, Introduction, Background, Design, Evaluation, Related Work, Discussion, all claim-bearing figures/tables, and relevant appendices and bibliography.
- Before consulting prior review notes or internal rebuttals, record a short paper-only interpretation: problem and stakes; claimed simple insight; actual system; contribution scope; what experiments show; major assumptions; strongest initial rejection hypotheses. Disclose unavoidable context contamination.
- Identify the most important claims and their evidence. Do not reward number of mechanisms, implementation volume, or prose polish instead of a defensible principle and actual impact.

## Phase 2 — Reject-argument / evidence attack map

Build a map of load-bearing claims against likely failure modes:

1. **Problem/novelty:** Is the problem real or a strawman? Could the closest paper, a simpler known method, or code already provide the same ability?
2. **Mechanism:** Does the operational path implement the promised property under concurrency, failures, and realistic platform assumptions? Are boundaries and enforcement explicit?
3. **Security:** Are protected assets, adversary powers, trusted components, residual authority, DMA/asynchronous activity, and excluded threats consistent with the guarantees?
4. **Evaluation:** Do baselines, raw numbers, workloads, uncertainty, tails, and ablations test the relevant claim? Is a favorable comparison due to unfair scheduling/resource allocation or a proxy workload?
5. **Global scope:** Do Abstract, Introduction, figures, Design, Evaluation and Limitations tell the same story? Which result has no claim, or claim no result?

Rank hypotheses by ability to change a program committee's assessment, not by ease of editing.

## Phase 3 — External search and verification

- For the pivotal claims, search primary external sources (official papers, artifacts, benchmark/protocol documents) for the closest prior work, expected baselines, contradictory or negative evidence, and appropriate evaluation practice. Use `research-literature-novelty` for deeper mapping **only if specifically authorized**; its full workflow is not a prerequisite.
- Inspect actual source passages or implementation when possible, not just abstracts/search snippets. Record links, exact claims checked, and what remains unverified.
- Verify relevant internal implementation/results against code or raw data when accessible. A paper sentence is not proof of its own claim. If sources or web access are missing, mark the affected judgment provisional rather than pretending to have searched.

## Phase 4 — Fresh full-paper reread

- Reread all sections and claim-bearing figures after the search. Reassess initial reject hypotheses in light of verified evidence and identify counterarguments.
- Check figure values, captions, baselines, notation, mechanism/actor naming, protected assets, and claim scope across sections. Distinguish actual defects from potential tests a reviewer could demand.
- If a prior revision or change diff was supplied, audit whether the paper silently lost important claims/evidence or shifted scope. Do **not** infer an audit against a nonexistent baseline.

## Phase 5 — Verdict and actionable findings

Follow `docs/reviewer-checklist.md` and present:

1. The paper's claimed central principle in plain language, and a neutral three-sentence summary.
2. The **strongest source-grounded reject argument first**, then ranked `P0` / `P1` / `P2` findings. Each states location, exact objection, evidence or uncertainty, strongest defense, and concrete remedy.
3. A succinct closest-work/baseline threat summary, including contradictory evidence and unverified coverage.
4. What is already convincing, what a PC champion could accurately say in 30 seconds, and the single most decisive additional test or clarification if one is warranted.
5. A final scope/consistency audit and verification ledger describing which paper sections, external sources and raw artifacts were actually inspected.

No invented review scores, probabilities, citations, or test results. No edits, unsolicited experiments, automatic thesis narrowing, or autonomous research loops. The author decides on scientific revisions.
