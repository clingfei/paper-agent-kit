---
name: rewrite-abstract-intro
description: Reorganize or rebuild a systems/security paper's abstract and introduction with explicit paragraph roles, causal logic, and abstract-to-introduction correspondence. Use for substantial opening-storyline edits, not routine sentence polishing.
---

# Rewrite Abstract and Introduction

This is a **structure-first** workflow. Follow [AGENTS.md](../../../AGENTS.md) for author authority, [writing-style.md](../../../docs/writing-style.md) for language, and [intro-structure.md](references/intro-structure.md) for opening-section roles. Never invent scientific claims to make the opening look complete.

## Inputs and scope

- Locate the LaTeX root from the repository, not from a fixed path. Read the current Abstract and Introduction, their relevant `\input` / `\include` files, then the Design, Evaluation, and Related Work needed to verify proposed claims.
- Map each central opening promise to its body passage and evidence using [claim-evidence.md](../../../docs/claim-evidence.md). Check in reverse whether the decisive results and limitations survive compression. Preserve comparators, statistical summaries, platform and workload bounds. Distinguish consistency with the body from independent verification. Flag unsupported promises for the author.
- Respect the user's editing scope: Introduction-only requests do not authorize silently changing the Abstract, and planning-only requests are read-only.

## Procedure

1. **Map current roles.** Label each existing Introduction paragraph and Abstract sentence with its intended argumentative role; identify missing, mixed, duplicated, premature, or out-of-order material.
2. **Diagnose the causal chain and emphasis.** For every transition, ask what the prior paragraph establishes and whether it motivates the next. Check that the insight answers the gap and the system realizes it. Identify where the strongest evidenced contribution is buried beneath implementation chronology, excessive caveats, or a list of results.
3. **Prepare a relocation plan.** Show `existing paragraph → target role / move / merge / keep / trim`. Distinguish editorial reordering from scientific changes that need author decisions. Prefer moving existing evidence before rephrasing it.
4. **Rebuild the Introduction when in scope.** Establish problem → gap → insight → approach → strongest supported evidence, adapting the order when the argument benefits. Explain why the difference matters and why the decision follows from the constraint. Preserve agency, conditions, numbers, `\cite{}`, labels and established terms. Keep concrete motivation and defer low-level implementation details.
5. **Derive or check the Abstract last.** If rewriting the Abstract is in scope, compress the resulting Introduction into an assertive, claim-led opening and give the strongest supported result appropriate prominence. Otherwise provide a mismatch report without changing the Abstract. Every central abstract assertion must match the Introduction and its underlying evidence.
6. **Verify end-to-end.** Read the opening as an uninterrupted argument; check the mapping, defensive-writing issues, new/unjustified claims, omitted material evidence, unchanged comparison criteria, macro/citation integrity, and submission length. Compile if files were edited and an existing build is available.

## Output

- A concise role/logic diagnosis and reorganization map.
- Revised LaTeX only for the authorized scope, or a proposed outline if edits were not requested.
- An explicit Abstract ↔ Introduction mismatch list (if any) and unresolved evidence or scientific decisions.
- If editing files, report changed paths, diff review, and build result. Do not claim compilation or evidence verification if not run.

Do not force a specific number of paragraphs, sentences, contributions, or experimental questions. Venue rules and coherent argument take precedence over rigid templates.
