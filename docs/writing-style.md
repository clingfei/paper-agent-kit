# Systems/Security Paper Writing Rules

These conventions govern English research-paper prose. Lead with the strongest supported scientific contribution and explain its evidence. Accuracy and explicit author instructions take precedence. [AGENTS.md](../AGENTS.md) defines editing authority. This file is the single source of writing-style rules. Critical review follows [reviewer-checklist.md](reviewer-checklist.md) independently.

## 1. Argument and contribution

- Give each paragraph one identifiable purpose. Use the section's job to choose the opening, such as a fact, constraint, assumption or supported takeaway. Connect it to the reasoning that follows.
- Explain **why** a design decision is needed before **what** it does, followed by enough **how** to substantiate it. Use concrete paths or examples before opaque abstractions when useful.
- Organize around the strongest **supported** insight, boundary, invariant, or system model. Do not substitute a mechanism zoo, challenge taxonomy, or implementation chronology for a contribution.
- Explain real dependencies and composition between mechanisms. Avoid describing unrelated optimizations as a unified design merely because they share a name.
- Distinguish established motivation, author-proposed design, measured outcomes, and interpretation. Do not turn intended benefits or hypotheses into results.
- Identify differentiation against the closest relevant prior work precisely, without caricature or unsupported superlatives.

## 2. Claim-driven writing: the keynote principle

- **Present the result, not the work log.** Tell the story of the final insight and its evidence, not a diary of what was implemented, tried, or discarded. Discuss failed approaches only when they establish a necessary technical insight or evaluation boundary.
- **Put the contribution in the foreground.** State the strongest defensible claim explicitly rather than expecting the reviewer to discover it in a table. Prefer *claim → evidence → implication* to a sequence of measurements.
- **Remove gratuitous self-weakening language.** Do not reflexively open sentences with *unfortunately*, *merely*, *only*, *still lags*, *limited improvement*, or apologetic *although* clauses. Reframe accurately around the demonstrated result and relevant design goal. Retain such terms when they carry necessary scientific meaning.
- **Do not lead with a drawback unless it motivates a mechanism or is central to the claim.** Explain genuine tradeoffs at the point where readers need them; do not repeatedly append defensive caveats to every contribution statement.
- **Choose metrics to answer the research question, not to manufacture a win.** Explain why a metric matters; compare against relevant, credibly tuned baselines with consistent workloads and accounting. Never change metrics, exclusions, denominators, or comparison criteria opportunistically after seeing results.
- **Interpret non-leading results, do not disguise them.** If an evaluated dimension is not the main objective, explain the design goal and tradeoff rather than calling a relevant result a victory. Report material disadvantages, negative outcomes, and boundary conditions accurately where they affect the conclusion.
- **Make every evaluation subsection prove or delimit something.** Open with the question or supported takeaway, report the decisive results, and state their implication. Remove or relocate measurements with no argumentative role only when they are not essential for reproducibility, fairness, or material limitations.
- **Write a memorable opening and closing.** Abstract and Introduction should foreground **problem → gap → insight → approach → strongest verified evidence**. Conclusion reinforces the supported central contribution; do not introduce unrelated self-criticism or new claims at the end.
- **Strength is not hype.** Use confident declarative language when evidence warrants it, but never invent a benefit, hide counterevidence, overstate generality or security, or imply an untested mechanism is proven.

## 3. Section roles

| Section | What the reader should learn |
|---|---|
| Abstract | The problem, key insight, approach, strongest substantiated result and accurately bounded takeaway |
| Introduction | Why the gap matters, how the insight addresses it, the contributions and representative evidence |
| Background / Motivation | Established facts about the setting and consequences, with observed costs or risks distinguished from hypotheses |
| Threat Model | Protected assets, adversary capabilities, trusted components, assumptions, enforced properties and exclusions |
| Design | Why the decision follows from the constraint, how it works and which property it preserves |
| Implementation | How actual implementation choices, platform constraints, unsupported cases and deviations relate to the model |
| Evaluation | The question, fair comparison, decisive result and interpretation, including absolute values, units, relevant workloads and tradeoffs |
| Discussion / Limitations | Implications, scope, costs and unresolved cases, with proposed extensions distinguished from demonstrated generality |
| Related Work | What the strongest alternatives achieve and which difference matters under comparable assumptions |
| Conclusion | The central evidence-backed insight and demonstrated scope, without new guarantees or unrelated caveats |

### Writing a design decision

For substantial Design drafting or restructuring, reconstruct the reasoning before rewriting. Use these questions selectively, without imposing a paragraph count or inventing a discarded alternative.

1. What goal and concrete constraint make the decision necessary? If a straightforward alternative is discussed, what limitation is supported by evidence?
2. What observation makes the proposed choice possible? Explain the decision before giving low-level details.
3. Who performs the operation, under whose authority, in what order and on which state? Follow one representative execution when it clarifies an abstraction.
4. Which invariant must survive, how is it maintained and what consequence follows? Explain the relevant cost or remaining limit. Preserve the distinction between an argument and measured evidence.

If a premise is absent, flag the missing link to the author. For local polishing, improve the supplied explanation without expanding the section.

## 4. Sentences and terminology

- Prefer connected academic prose over fragments and disconnected bullet lists. Split overloaded sentences without losing their reasoning.
- Use precise verbs and agency: *propose* for designs, *observe/measure* for results, and *show/demonstrate* only when supported.
- Match grammatical subjects to the actual actor: use the system name (e.g., `\sys`) for architectural mechanisms, invariants, and policies; name the specific component or role (e.g., the host, an instance, the caller, or the scheduler) for runtime operations to clarify execution boundaries and avoid repetitive `\sys` sentence openings; and reserve *we* for human actions such as observations, high-level design choices, codebase modifications, and experimental procedures.
- Avoid LaTeX em dashes (`---`) and semicolons joining unrelated independent clauses; prefer commas, parentheses, or sentences.
- Remove filler and unsupported absolutes such as *always*, *fully*, *impossible*, *negligible*, and *zero overhead*. Keep them only with adequate support and scope.
- Prefer direct positive claims to repetitive “not X, but Y” formulations unless the contrast is important. Do not weaken a justified conclusion with unnecessary hedging.
- Define acronyms on first substantive use and maintain consistent terminology; do not invent synonyms during polishing.
- When drafting from non-English or informal author notes, preserve every technical claim, actor, condition, ordering, and quantifier, not the source-language clause skeleton. Write idiomatic English systems prose rather than literal calques, using English mood and discourse markers to connect reasoning (e.g., subjunctive *would* for a rejected alternative followed by *instead* for the chosen design) instead of stringing bare translated clauses together.
- Integrate figure and table references into the explanation rather than appending a bare parenthetical pointer (e.g., `(\autoref{fig:x})`) to a general claim. On a visual's primary reference, walk the reader through the components, execution flow, or data trends it depicts using terms that match its labels (e.g., `As illustrated in~\autoref{fig:x}, ...`), reserving parenthetical cross-references for brief back-references to visuals explained elsewhere.

## 5. Evidence and technical precision

- Match empirical statements to actual measurements and comparisons to checked primary sources. Preserve necessary conditions such as *under the evaluated workloads* or *in this implementation*.
- Do not generalize from one configuration or platform without evidence. Separate correlation from causation, empirical results from security arguments, and goals from achievements.
- Preserve fair reporting of relevant baselines, denominators, confidence/variability when needed, absolute costs, unfavorable cases, and limits that materially affect the main claim.
- Distinguish memory isolation, control-flow constraints, and privileged authority where relevant; identify trusted enforcement rather than treating a claimed guarantee as self-evident.
- Describe cross-domain operations, asynchronous effects, resource ownership, and lifetime constraints precisely when they affect correctness or security.

## 6. LaTeX and submission

- Preserve macros, `\cite{}`, `\label{}`, cross-references, equations, parameter names, numbers, units, and datasets. Follow existing manuscript conventions instead of hard-coding macro-defined names.
- When venue constraints affect the requested edit, check the applicable official rules for that stage. Reserve a complete compliance audit for an explicit request.

## Defensive-writing audit

During polishing, check for buried results, unexplained numbers, unnecessary apologies, repetitive caveats, implementation chronology and endings that dilute the contribution. Preserve factual scope and material qualifications. In an explicit audit, report **original → why it weakens the argument → proposed revision** with LaTeX-compatible alternatives.

**Final safeguard:** compare the revision to the input. Preserve all material facts, negative evidence, baselines, qualifiers, technical semantics, and citation integrity. Never use confident writing as permission to hide a meaningful result or change the scientific claim.
