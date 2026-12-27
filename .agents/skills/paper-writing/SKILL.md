---
name: paper-writing
description: Draft, polish or shorten research-paper prose and LaTeX, including design explanations, individual opening paragraphs and captions. Preserve the author's technical meaning. Use rewrite-abstract-intro for rebuilding the opening argument and iter-refine-writing only for explicit iterative whole-paper refinement.
---

# Paper Writing

Use [writing-style.md](../../../docs/writing-style.md) as the sole detailed prose guide and [AGENTS.md](../../../AGENTS.md) for authority and accuracy. Do not duplicate their rules here.

## Workflow

1. **Establish scope:** Is this a local polish, structural rewrite, or new draft? Read the supplied excerpt and enough adjacent manuscript context; for a self-contained excerpt, no repository search is required.
2. Follow the section roles in [writing-style.md](../../../docs/writing-style.md). For a substantial Design rewrite use its “Writing a design decision” questions. When drafting or revising prose that references a figure or table, inspect the visual so the text walks through what it shows rather than attaching a bare parenthetical pointer. For a caption preserve the actual comparison, metric and conditions. Use [figure-review.md](../../../docs/figure-review.md) if the request includes checking the rendered figure.
3. Match the depth of revision to the request. Lead with the strongest supported takeaway where the section calls for it. Keep definitions, background and assumptions precise and neutral. For a larger rewrite, reorder explanations only within scope and retain approved claims, tradeoffs and boundaries.
4. When the revision changes the emphasis or scope of a pivotal claim, use [claim-evidence.md](../../../docs/claim-evidence.md) to check support. Flag missing premises, contradictions or proposed scientific changes separately. Do not silently narrow, generalize or replace the author's claim.
5. **Compare the result:** Check that meaning, qualifications, notation, citations, and relevant LaTeX are preserved and no new factual claims appeared.

## Output

Return ready-to-paste LaTeX. If the user specifically asks for a defensive-writing audit, list the affected phrases with **original → issue → stronger revision**, then give the integrated revised text. Briefly explain substantial structural changes or unresolved factual issues only when useful. If editing files, verify the diff and report any build/check performed. Do not turn routine polishing into an unsolicited full review.
