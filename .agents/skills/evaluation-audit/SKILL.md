---
name: evaluation-audit
description: Audit experimental design, baseline fairness, reported numbers, statistical summaries, causal attribution or generality in systems/security papers. Use for empirical checks of a result, table, dataset or evaluation section. Use paper-review for an ordinary section critique and paper-writing for wording alone.
---

# Evaluation audit

Work read-only on the requested comparisons. Follow [AGENTS.md](../../../AGENTS.md) for the active manuscript and [evaluation-methodology.md](../../../docs/evaluation-methodology.md) for the checks below. A narrow arithmetic question needs only the relevant calculation. Do not run experiments or modify data.

## Procedure

1. Identify the claim, question, expected comparison and evidence available under [claim-evidence.md](../../../docs/claim-evidence.md). Locate the setup, table or figure, analysis code and matching data where accessible. Treat a supplied excerpt as the scope unless more is requested.
2. Match baselines to the question. Check workload relevance, configuration differences, resource budgets and equal accounting. Explain which comparison would distinguish the author's interpretation from the strongest alternative. Do not demand every baseline type.
3. Recompute decisive values where inputs permit. Record original inputs, units, formula, direction, aggregation, reported value, recalculated value and rounding. Preserve trial grouping. If only a summary is available, say which quantities cannot be recovered. For plotted evidence follow [figure-review.md](../../../docs/figure-review.md).
4. Separate descriptive results from causal attribution and generalization. Reconcile apparent inconsistencies across configurations, versions and trial sets. Keep unresolved discrepancies open and report adverse outcomes that affect the conclusion.

For positive, matched pairs, the optional [compare.py](scripts/compare.py) helper takes the metric and baseline/candidate pairs in that order. Use `--geomean` only when the paper uses an equally weighted geometric mean of ratios. The helper prints up to 12 significant digits and does not read datasets or establish measurement validity.

```sh
python3 .agents/skills/evaluation-audit/scripts/compare.py throughput 100 80
python3 .agents/skills/evaluation-audit/scripts/compare.py time 100 125 100 80 --geomean
python3 .agents/skills/evaluation-audit/scripts/compare.py footprint 100 125
```

The footprint example gives `footprint_ratio=1.25` (candidate divided by baseline), `footprint_increase_pct=25.00` and `footprint_reduction_pct=-25.00`. Report this as a 25% increase. The two percentages describe the same change with opposite signs.

## Report

Lead with the consequence for the requested claim. Show the decisive calculation or comparison, the evidence inspected and its support status. Distinguish checks against published values, reanalysis of existing raw data and measurements that would require a new experiment. For several issues, rank them using [reviewer-checklist.md](../../../docs/reviewer-checklist.md). Propose the smallest discriminating check and what a tie or loss would mean, if needed.
