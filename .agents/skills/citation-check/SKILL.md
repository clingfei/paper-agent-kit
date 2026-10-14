---
name: citation-check
description: Check LaTeX citation keys, bibliography metadata, and whether cited primary sources support the paper's assertions. Use for reference audits, related-work accuracy, missing citations, and submission bibliography checks.
---

# Citation Check

**A valid reference is not proof of its citing claim.** Never invent sources or imply full-text verification from metadata alone.

## Workflow

1. **Collect references:** Identify the TeX root, included files, and actual bibliography. For a supplied paragraph, restrict the check accordingly. Account for multiple citation keys, comments, and venue macros; simple regex checks are preliminary.
2. **Check mechanics:** Report undefined and duplicate keys, missing fields, malformed entries, and suspicious author/title/year/venue/DOI combinations.
3. **Verify metadata:** When available, compare against official proceedings, publisher pages, DBLP, or Crossref. Distinguish a checked record from an unreachable or unverified one.
4. **Check claim support:** Identify the assertion near each important citation and inspect the relevant primary-source passage when accessible. Label `SUPPORTED`, `PARTIAL`, `MISMATCH`, or `UNVERIFIED`, with qualifiers needed.
5. **Check omissions:** Flag significant uncited external claims, unfair negative comparisons, and double-blind self-reference issues under the venue's rules. Do not demand citations for original design statements.

## Output

Report **location / assertion / key / evidence inspected / status / correction**; keep bibliographic issues separate from substantive support problems. Default to read-only, and do not insert speculative BibTeX entries.
