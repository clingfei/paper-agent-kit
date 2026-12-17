---
name: citation-check
description: Retrieve BibTeX entries from Google Scholar or official conference websites, check LaTeX citation keys and bibliography metadata, and verify whether cited primary sources support the paper's assertions.
---

# Citation Check

**A valid reference is not proof of its citing claim.** Never invent sources or imply full-text verification from metadata alone.

## Workflow

Match the checks to the request. For key or syntax diagnostics alone, use the local sources and build records. Perform metadata verification or claim analysis only when in scope.

1. Follow [AGENTS.md](../../../AGENTS.md) to identify the active text, included files and actual bibliography. For a supplied paragraph, restrict the check accordingly. Account for multiple citation keys, inactive branches and venue macros. Use matching build records when available. A source search is preliminary.
2. **Check mechanics:** Report undefined and duplicate keys, missing fields, malformed entries, and suspicious author/title/year/venue/DOI combinations.
3. Follow the [external query rules](../../../AGENTS.md#external-queries) for all lookups. Use public bibliographic fields or a published DOI. Keep the citing sentence, local BibTeX notes and anonymous self-citation mappings private. Publisher records, DBLP and Crossref may help locate a work or cross-check metadata. Do not import BibTeX from these services. Distinguish verified records from inaccessible or unverified ones.
4. For substantive checks, separate each assertion and locate the relevant passage in each cited primary source. Use the support statuses in [claim-evidence.md](../../../docs/claim-evidence.md). Flag an irrelevant citation as a mismatch and leave the claim unverified unless other evidence resolves it. Reserve `CONTRADICTED` for contrary evidence. For an author-derived statistic, a database citation alone cannot establish the calculation. Look for the snapshot, population, selection and counting method, denominator and calculation.
5. **Check omissions:** Flag significant uncited external claims, unfair negative comparisons, and double-blind self-reference issues under the venue's rules. Do not demand citations for original design statements.

## BibTeX retrieval

When asked to supply, add or replace an entry, use Google Scholar's **Cite → BibTeX** export or the BibTeX provided on the conference's official paper or proceedings page.

1. Match the title, authors, venue and year to the intended publication. Check the DOI when available. Watch for a preprint or journal version grouped with a conference paper.
2. If neither approved source yields a matching entry, report it as unavailable or unresolved. Do not synthesize BibTeX from metadata, search snippets or memory. Continue with other references.
3. Identify the source and link to the record in the response. Preserve existing citation keys when replacing entries. Edit the bibliography only when requested. A local key or syntax fix alone requires no new export.

## Output

Return only the parts requested. Keep the two results separate when both checks are in scope.

- For **citation and metadata issues**, list the TeX or BibTeX locations, key if available, error or affected field, observed value if applicable, diagnostic or authoritative record inspected, and suggested correction. For an undefined key, cite its use site. For duplicates, identify all conflicting entries. No manuscript assertion is required.
- For **claim support**, use a table with one row per assertion and source. Include the manuscript location, exact assertion, citation key (or “uncited”), primary passage inspected or access gap, support status from [claim-evidence.md](../../../docs/claim-evidence.md), and any needed qualification or correction. Metadata alone leaves substantive support `UNVERIFIED`.

Default to read-only. Do not insert speculative BibTeX entries.
