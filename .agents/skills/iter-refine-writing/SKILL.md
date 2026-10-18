---
name: iter-refine-writing
description: Run a deliberate 12-round serial writing refinement of an entire systems/security paper, covering structure, argument, cross-section consistency, language, citation support, and final semantic-drift audit. Use only when the user explicitly requests whole-paper iterative refinement, not for an ordinary paragraph or section polish.
---

# Twelve-Round Whole-Paper Writing Refinement

This is a **special, opt-in** whole-manuscript workflow. It improves communication, not the scientific contract. Follow `AGENTS.md` for edit authority, `docs/writing-style.md` for prose, and `docs/reviewer-checklist.md` only for relevant consistency/evidence criteria. Avoid treating a missing explicit RQ list as permission to invent RQs.

## Entry and safeguards

- Discover the actual LaTeX entrypoint and `\input` / `\include` structure. Read the **entire** manuscript, including figures/tables, references, and limitations. Do not assume `docs/paper/`, `docs/idea-story.md`, or any run-log directory exists.
- Record an entry snapshot or an accurate pre-edit diff of files to be changed so the final pass can compare against the **actual starting text**, including uncommitted edits. Never discard the user's existing changes; do not commit, stash-pop, or switch branches.
- Identify the central claim, author-approved contributions, evaluation questions **if present**, and source of every major number. Treat their scientific meaning as read-only. Any new RQ, threat model, measurement, mechanism, or claim scope requires separate author approval.
- If asked for a **read-only audit**, run all relevant checks and report prioritized edits without changing files. For an explicitly authorized refinement, apply small traceable edits in order, inspecting the diff after each round.

## Twelve serial rounds

Run rounds in order; do not conceal skipped checks. Multiple-agent delegation is *optional*, never a dependency. No autonomous new experiments or research-direction changes.

| Round | Focus | Required check |
|---|---|---|
| 0 | Macro structure | Section order; problem → insight → mechanism → evidence; whether sections carry the claimed contribution |
| 1 | Paragraph structure | Topic sentences, each paragraph's job, coherence within subsections, misplaced detail |
| 2 | Section conventions | Abstract/Intro/Background/Design/Evaluation/Related Work/Limitations roles, venue-specific length and evidence layout |
| 3 | Logic chain | Missing premises, circular arguments, unjustified causal links, mismatch between stated tradeoff and design |
| 4 | Abstract + Introduction | Apply the role-map and correspondence checks of `rewrite-abstract-intro`; restructure only if justified and authorized |
| 5 | Cross-section consistency | Architecture paths, actors, security boundaries, claims, figures, baselines, units, result qualifiers, citations |
| 6 | Language: sentences | Split overloaded sentences, fix ambiguous subjects/referents and awkward clause connections |
| 7 | Language: words | Remove filler, redundant terminology, vague verbs and needless jargon without changing technical nouns |
| 8 | Terminology + defensive-writing audit | Definition order, one name per concept; flag buried strengths, needless self-weakening, and un-interpreted numbers; keep warranted qualifiers and real limitations |
| 9 | Readability/flow | Old-to-new information, transitions, claim-first paragraphs, decisive evidence-led takeaways, consistent academic voice |
| 10 | Citations and bibliography | Apply `citation-check` to high-impact assertions, unverified entries and missing references; preserve legitimate keys |
| 11 | Meaning-preservation audit | Compare final text to entry snapshot: claims, numbers, RQs if present, threats, baselines/metrics, implementation semantics, citations, negative evidence, limitations and unintended deletions |

## Per-round loop

1. Record findings as `MUST FIX`, `SHOULD FIX`, or `OPTIONAL`, with locations and reasons.
2. Apply edits **only within the authorized scope**. Keep changes local and attributable; never automatically rewrite the entire source tree or modify raw results.
3. Check the diff, citations, macros, units, and changes in technical meaning. If the change implies a scientific decision, leave a flagged question instead of silently editing it.
4. Run the existing LaTeX build/check after substantive edits when available (at minimum at the end); disclose compilation failures and checks skipped. Do not claim the paper compiled from merely inspecting TeX.
5. Advance to the next round. If an essential evidence source is unavailable, continue with qualified findings instead of inventing a result.

## Completion

- Round 11 is **restoration/audit only**: undo unauthorized drift; do not start another style rewrite there.
- Return a concise round-by-round change log, the most consequential remaining issues, and an explicit preservation audit (changed/unchanged claims, numbers, references, scope).
- Report build status and affected files. The workflow is done when no unaddressed writing blocker remains; scientific/evidence blockers must be reported to the author rather than cosmetically rewritten.

Do not generate mandatory logs or call nonexistent project-specific Skills, subagents, or research gates. A user's request for an ordinary sentence polish should use `paper-writing`, not this workflow.
