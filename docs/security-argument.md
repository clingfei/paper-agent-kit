# Reviewing security arguments

For each central guarantee, trace the reasoning below in the active manuscript. Use [claim-evidence.md](claim-evidence.md) for evidence status. A compact explanation of the decisive link is usually enough.

| Link | Question to resolve |
|---|---|
| Threat model | What asset is protected from which actor, with which capabilities, assumptions, exclusions and trusted components? |
| Property | What action or observation is ruled out, for whom, under what conditions and for how long? |
| Invariant | What relation among identities, authority, state or ownership must hold for the property to follow? |
| Enforcement | Which trusted component establishes and maintains that relation, when, and using what trusted information? |
| Evidence | Where does the paper justify this argument? What independent implementation evidence or observations were actually checked? |
| Limits | What authority remains, which conditions are essential, and where does the argument stop? |

## Check the reasoning

- Distinguish a premise, a mechanism and a consequence. If an invariant is inferred by the reviewer, label it as an interpretation. Never add an assumption to complete the authors' argument.
- Keep memory access, control flow, delegated authority and availability separate when the paper makes distinct promises. A smaller interface measures exposure by count. A least-privilege conclusion also needs an argument about the authority associated with those operations.
- For a guarantee that depends on multiple mechanisms, identify what each provides and what the next assumes. Check whether the explanation covers relevant changes of ownership, asynchronous work, failure, revocation and optimizations. Use the cases relevant to this paper.
- Distinguish a model or proof with stated premises, correspondence of the implementation to the design, observations under tested conditions and indirect metrics. State which question each answers. An observation alone cannot justify an unrestricted safety claim.

## Report the link that matters

Identify the exact guarantee, supporting passages, first missing or disputed premise, strongest available defense and effect on the conclusion. Distinguish an unclear explanation, missing evidence, a scope mismatch and an established contradiction. Give the smallest clarification or evidence request that would resolve the issue. Treat a revised threat model or guarantee as an author decision.
