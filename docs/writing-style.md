# Systems/Security Paper Writing Rules

These conventions govern English research-paper prose. Accuracy and explicit author instructions take precedence. `AGENTS.md` defines editing authority; this file defines writing style.

## 1. Argument and contribution

- Give each paragraph one identifiable purpose and a meaningful topic sentence; make the causal transition to the next paragraph clear.
- Explain **why** a design decision is needed before **what** it does, followed by enough **how** to substantiate it. Use concrete execution paths or examples before opaque abstraction when helpful.
- Organize only the stages needed: constraint → limitation of the obvious approach → design choice → mechanism → outcome and scope. Avoid repeating background or implementation history.
- Present a unifying insight, boundary, invariant, or runtime model rather than a **mechanism zoo**, a challenge taxonomy, or a list of desirable properties. If describing layers, explain their real dependencies and composition.
- Separate motivation, design facts, observed outcomes, and interpretation. Do not turn a hypothesis or intended benefit into a measured result.
- State novelty against the **closest relevant prior work** without caricature, generic dismissal, or unsubstantiated superlatives.

## 2. Section roles

- **Abstract:** problem, key insight, approach, and substantiated headline evidence; no invented or unevaluated numbers.
- **Introduction:** explain the gap, high-level idea, differentiation, contributions, and representative results; defer implementation detail.
- **Background / related work:** describe existing systems accurately and neutrally; make technical comparisons on the dimension that matters.
- **Motivation / threat model:** define assumptions, adversary and protected assets when relevant; distinguish potential risks from demonstrated attacks.
- **Design:** present motivation and operational sequence, actors, enforcement points, invariants, and important constraints at an appropriate level.
- **Evaluation:** question → baseline/setup → metric/result → interpretation. Preserve absolute values, units, relevant workloads, and limitations.
- **Limitations:** state meaningful exclusions and tradeoffs rather than disguising them as future achievements.

## 3. Sentences and terminology

- Prefer clear, connected academic prose to fragments or lists of disconnected statements. Split overloaded sentences without losing reasoning.
- Use precise verbs and agency: *propose* for a design, *observe/measure* for results, and *show/demonstrate* only when supported.
- Avoid LaTeX em dashes (`---`) and semicolons joining unrelated independent clauses; prefer commas, parentheses, or sentences.
- Remove filler and unsupported absolutes such as *always*, *fully*, *impossible*, *negligible*, and *zero overhead*. Keep them only when supported within stated conditions.
- Prefer direct positive claims to repetitive “not X, but Y” formulations unless the distinction matters.
- Define acronyms on first substantive use; use one established name for each concept instead of inventing synonyms while polishing.

## 4. Evidence and technical precision

- Match empirical statements to measurements and comparisons of other systems to checked sources. Preserve qualifications such as *may*, *under*, *in our implementation*, and *for the evaluated workloads*.
- Do not generalize from one configuration or platform without evidence; separate correlation, causal explanations, and security arguments under assumptions.
- Distinguish memory isolation, control-flow constraints, and privileged authority where relevant. Identify trusted enforcement rather than treating a claimed guarantee as self-evident.
- Describe cross-domain operations, asynchronous effects, resource ownership, and lifetime constraints precisely when they affect correctness or security.

## 5. LaTeX and submission

- Preserve macros, `\cite{}`, `\label{}`, cross-references, math, parameters, units, and dataset names. Use existing manuscript conventions; do not hard-code names already defined by a macro.
- Check anonymity and formatting against the **current venue rules**, not assumptions from another conference. Cite prior work neutrally in a double-blind submission.

## Final check

Before delivering revised prose, check for changed technical meaning, newly introduced facts, unsupported scope, broken LaTeX, and a less coherent argument. Every sentence should earn its place.
