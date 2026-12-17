# Checking claims against evidence

Use this for pivotal claims in the requested scope. Keep the mapping in working notes or the response. Do not create a second description of the system. Ordinary sentence polishing needs only a meaning check.

## Trace each claim in both directions

1. Record the exact statement and location in the active version selected under [AGENTS.md](../AGENTS.md). Split compound assertions when their evidence differs. Preserve the actor, property, population, conditions, quantifier, metric, comparator and scope that affect its truth.
2. Trace each promise to the relevant argument, method, figure, table or citation. Then start from the decisive results and limitations and check that their conditions survive in the abstract, introduction and conclusions within scope. Flag missing support, unacknowledged counterevidence or an unjustified inference.
3. Separate **what a reviewer can establish from the submission** from **what independent inspection establishes**. Label material in an optional appendix or artifact separately from the main text. Private code can confirm implementation while leaving a gap in the paper. Agreement between two sections establishes consistency alone.

| Claim | What to inspect | Boundary of the inference |
|---|---|---|
| Design | Operational sequence, actors, preconditions and diagrams | An intended behavior still needs separate implementation evidence |
| Implementation | Relevant source revision, configuration and execution path | Code presence alone cannot establish the evaluated configuration |
| Security | Threat model, property, invariant and enforcement argument | Use [security-argument.md](security-argument.md) to distinguish argument, implementation and observation |
| Measurement | Setup, data, scripts, units, aggregation and comparator | Use [evaluation-methodology.md](evaluation-methodology.md) to separate arithmetic checks from raw-data verification |
| Novelty | Closest primary publications and applicable artifact versions | A bounded search leaves unexamined work open |
| Generality | Evaluated cases, selection method, assumptions and excluded cases | Separate demonstrated scope from extrapolation and portability arguments |

## Assign support per source

- `SUPPORTED` means the inspected evidence establishes the claim at its stated scope.
- `PARTIAL` means it establishes a narrower condition, weaker property or only part of the assertion. State exactly which part.
- `UNVERIFIED` means the needed evidence was unavailable, ambiguous, irrelevant or unchecked. Say what is missing.
- `CONTRADICTED` requires affirmative incompatible evidence for the same version, conditions and definition. Reconcile differences in scope, aggregation and rounding first.

For material findings give the claim and location, manuscript evidence and status, independent source and status where applicable, consequence, and smallest clarification or missing check. Cite a page, table, code revision/path, dataset slice or primary passage. Combine repeated findings. Keep proposed changes to scientific scope separate for the author.

A table reporting a 22 ms median supports “the median was below 23 ms.” If the paper also claims that every run finished within 23 ms, the combined statement is `PARTIAL`. The maximum remains `UNVERIFIED` without further evidence. A matching trial of 27 ms would contradict the bound.
