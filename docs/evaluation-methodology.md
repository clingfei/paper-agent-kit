# Reviewing empirical evidence

Apply the checks needed for the requested claims. Preserve the paper's questions and comparisons. An implicit question can be paraphrased for analysis without introducing a new research question into the manuscript.

## 1. Question and design

Identify the outcome, unit of analysis, workload, comparison, mechanism and population the conclusion concerns. Explain which observation would support or weaken it. Match each relevant baseline to its purpose.

| Comparison | What it can establish |
|---|---|
| Native or unmodified system | End-to-end cost or benefit of adopting the system |
| Closest comparable prior system | Progress under comparable goals, guarantees and assumptions |
| Matched ablation | Incremental effect of the component varied |
| Simpler alternative | Whether the added complexity buys a meaningful benefit |
| Justified upper or lower bound | Remaining headroom under the bound's assumptions |

Request a comparison only if it would distinguish competing interpretations. Account for infeasible comparisons and differences in functionality, security guarantees or supported hardware. Give credit for a justified alternative.

Check versions, tuning, input size, concurrency, CPU and memory budgets, placement, batching, warmup, cache state, measurement interval and costs excluded from accounting where relevant. Does the workload actually exercise the mechanism? Identify material differences between groups and how they affect interpretation.

## 2. Recompute and qualify

Trace decisive numbers to the source table, plot, analysis code or raw observations. Keep versions, units, trial counts, exclusions, aggregation and precision attached to each number. Distinguish measured values, calculations, estimates and extrapolation.

For positive baseline `B` and candidate `C` in matching units, check the paper's definition against these common conventions.

| Quantity | Formula |
|---|---|
| Time or cost overhead | `100 × (C/B − 1)%` |
| Throughput loss or footprint reduction | `100 × (1 − C/B)%` |
| Throughput gain or footprint increase | `100 × (C/B − 1)%` |
| Speedup for fixed work | `B/C` for elapsed time, `C/B` for rate |

- Check the direction and denominator. A rate dropping from 100 to 80 loses 20% and requires a 25% increase to recover. For rates already expressed as percentages distinguish percentage points from relative change. Report absolute differences if the ratio is undefined.
- Match the unit being averaged. Distinguish pooled throughput (total work divided by total time), a mean of rates, a ratio of means and a mean of paired ratios. For a geometric mean of positive ratios take `exp(mean(log(Cᵢ/Bᵢ)))` before converting the ratio into overhead. Preserve weighting.
- Distinguish trials from samples within a trial, mean from median, per-run percentiles from pooled percentiles, and typical behavior from a maximum. Check variability, tails or confidence intervals when they affect the conclusion. Never infer a distribution or significance from a point estimate.
- Compare like with like across figures and sections. Check rounding intervals and configuration differences before declaring a contradiction. A calculation from published rounded values verifies only arithmetic at that precision. A plotted point read visually is approximate.

## 3. Attribution and scope

Ask which variable changed and what else varied. A whole-system comparison may establish end-to-end cost while leaving attribution to one optimization open. For each pivotal causal claim, identify the strongest plausible alternative explanation and the smallest existing comparison or proposed measurement that would discriminate between them.

Compare the tested devices, workloads, scales and adverse cases with the population named in the conclusion. Keep proxies, synthetic cases, real deployments and projected outcomes distinct. Surface meaningful costs, regressions, missing cases and selection effects. Explain how a tie or loss changes the claim. Do not silently change the experiment, run a new one or discard inconvenient observations.
