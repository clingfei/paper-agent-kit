---
name: paper-review
description: Critically review a systems/security paper or section as a skeptical, fair PC reviewer. Use to assess novelty, storyline, security, design, evidence, evaluation, limitations, or publication readiness. Read-only unless editing is explicitly requested.
---

# Paper Review

Use `docs/reviewer-checklist.md` for the **review criteria, severity levels, and report format**. Apply it selectively to the material at hand; do not repeat that checklist here.

## Workflow

1. **Read independently:** Inspect the paper or selected section with enough context to judge what it actually communicates before consulting defenses or intended rebuttals.
2. **Reconstruct the case:** Extract the problem, central insight, operational mechanism, claim scope, and actual evidence.
3. **Challenge it fairly:** Test the strongest relevant prior-work alternative, simpler explanations, hidden assumptions, and whether mechanisms jointly realize the stated model.
4. **Verify pivotal objections:** Where feasible, inspect source code, raw results, or primary publications. Separate demonstrated defects from unverified concerns and plausible counterarguments.
5. **Cross-check:** Compare the paper's major claims with figures, evaluation, and limitations. Build a temporary Claim → Evidence mapping when useful, without maintaining a second design document.
6. **Prioritize and report:** Follow the severity and output conventions in `docs/reviewer-checklist.md`; suggest the smallest meaningful remedy for each issue.

Do not automatically run experiments, change the thesis, or rewrite the manuscript. The author decides which substantive feedback to accept.
