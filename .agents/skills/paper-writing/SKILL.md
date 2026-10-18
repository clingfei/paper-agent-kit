---
name: paper-writing
description: Draft, polish, shorten, or restructure research-paper prose and LaTeX while preserving technical claims and author intent. Use for requests to write or revise abstracts, introductions, sections, paragraphs, and captions.
---

# Paper Writing

Use `docs/writing-style.md` as the sole detailed prose guide and `AGENTS.md` for authority and accuracy. Do not duplicate their rules here.

## Workflow

1. **Establish scope:** Is this a local polish, structural rewrite, or new draft? Read the supplied excerpt and enough adjacent manuscript context; for a self-contained excerpt, no repository search is required.
2. **Identify the strongest supported takeaway:** Note the paragraph's argumentative purpose, reader context, intended claim, and what mechanism detail belongs here. Make the contribution explicit instead of reporting a sequence of steps or numbers.
3. **Revise to the requested depth:** Use the claim-driven and defensive-writing checks in `docs/writing-style.md`. Remove gratuitous apologies, hedging, and result-listing; lead with justified strengths. A local polish should not restructure the science. A larger rewrite may reorder explanations while keeping approved claims, material tradeoffs, and boundaries intact.
4. **Check against sources where necessary:** Use the current manuscript for the described design, code for implementation, data for results, and primary references for prior work. Flag contradictions or author decisions rather than resolving them silently.
5. **Compare the result:** Check that meaning, qualifications, notation, citations, and relevant LaTeX are preserved and no new factual claims appeared.

## Output

Return ready-to-paste LaTeX. If the user specifically asks for a defensive-writing audit, list the affected phrases with **original → issue → stronger revision**, then give the integrated revised text. Briefly explain substantial structural changes or unresolved factual issues only when useful. If editing files, verify the diff and report any build/check performed. Do not turn routine polishing into an unsolicited full review.
