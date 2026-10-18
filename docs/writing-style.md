# Systems/Security Paper Writing Rules

These conventions govern English research-paper prose. Write **claim-first, confidently, and with evidence**: a paper presents its strongest scientific contribution, not a chronological work report. Accuracy and explicit author instructions take precedence. `AGENTS.md` defines editing authority; this file is the single source of writing-style rules. Critical review follows `docs/reviewer-checklist.md` independently of the advocacy style used for prose.

## 1. Argument and contribution

- Give each paragraph one identifiable argumentative purpose. Lead with its main takeaway, then support it; connect it causally to the next paragraph.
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

- **Abstract:** problem, key insight, approach, strongest substantiated headline evidence, and accurately bounded takeaway. No invented or unevaluated numbers.
- **Introduction:** establish why the gap matters, the structural insight, differentiated approach, contributions, and representative evidence. Avoid implementation history and repeated self-qualification.
- **Background / Related Work:** describe alternatives accurately and neutrally; compare them on the claimed novelty dimension rather than minimizing prior contributions.
- **Motivation / Threat Model:** state assumptions, adversary, protected assets, and demonstrated versus hypothesized risks when relevant.
- **Design:** use motivation → operational sequence → enforcement/invariants → consequence; give enough detail to make the claim credible without recounting every implementation step.
- **Evaluation:** question or claim → fair baseline/setup → decisive metric/result → interpretation/tradeoff. Preserve absolute values, units, relevant workloads, and material limitations.
- **Limitations:** state meaningful exclusions and costs once, clearly and without apologetic repetition; do not disguise them as future accomplishments.
- **Conclusion:** reinforce the paper's central evidence-backed insight and demonstrated scope; do not add new, unsupported guarantees or unrelated caveats.

## 4. Sentences and terminology

- Prefer connected academic prose over fragments and disconnected bullet lists. Split overloaded sentences without losing their reasoning.
- Use precise verbs and agency: *propose* for designs, *observe/measure* for results, and *show/demonstrate* only when supported.
- Avoid LaTeX em dashes (`---`) and semicolons joining unrelated independent clauses; prefer commas, parentheses, or sentences.
- Remove filler and unsupported absolutes such as *always*, *fully*, *impossible*, *negligible*, and *zero overhead*. Keep them only with adequate support and scope.
- Prefer direct positive claims to repetitive “not X, but Y” formulations unless the contrast is important. Do not weaken a justified conclusion with unnecessary hedging.
- Define acronyms on first substantive use and maintain consistent terminology; do not invent synonyms during polishing.

## 5. Evidence and technical precision

- Match empirical statements to actual measurements and comparisons to checked primary sources. Preserve necessary conditions such as *under the evaluated workloads* or *in this implementation*.
- Do not generalize from one configuration or platform without evidence. Separate correlation from causation, empirical results from security arguments, and goals from achievements.
- Preserve fair reporting of relevant baselines, denominators, confidence/variability when needed, absolute costs, unfavorable cases, and limits that materially affect the main claim.
- Distinguish memory isolation, control-flow constraints, and privileged authority where relevant; identify trusted enforcement rather than treating a claimed guarantee as self-evident.
- Describe cross-domain operations, asynchronous effects, resource ownership, and lifetime constraints precisely when they affect correctness or security.

## 6. LaTeX and submission

- Preserve macros, `\cite{}`, `\label{}`, cross-references, equations, parameter names, numbers, units, and datasets. Follow existing manuscript conventions instead of hard-coding macro-defined names.
- Check anonymity and formatting against current venue rules; do not assume one venue's requirements apply to another.

## Defensive-writing audit

When the author requests a polish or defensive-writing audit, check whether the text: (1) buries its strongest supported result, (2) reports numbers without explaining their significance, (3) starts with unnecessary apologies or disadvantages, (4) repeats nonessential caveats, (5) reads like an implementation log, or (6) ends by diluting the key contribution. For each substantive issue, propose a stronger **LaTeX-compatible** revision that preserves factual scope. In an explicit audit, report **original → why it weakens the argument → proposed d**.

**Final safeguard:** compare the revision to the input. Preserve all material facts, negative evidence, baselines, qualifiers, technical semantics, and citation integrity. Never use confident writing as permission to hide a meaningful result or change the scientific claim.
