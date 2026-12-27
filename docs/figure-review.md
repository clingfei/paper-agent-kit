# Figure and table review

## Review scope

For each relevant figure, table or panel, identify the main point a reader should be able to recover and the specific claim it supports. Prioritize problems that change the interpretation.

- In routine PC reviews, section reviews and evaluation audits, skip font-family checks. Report concrete problems such as illegible labels, missing glyphs or indistinguishable symbols regardless of the typeface.
- When explicitly asked to check project typography, report deviations separately from scientific findings. Keep the artwork unchanged during review.
- In a submission check, report a font deviation only if an applicable official rule explicitly covers text inside figures. Cite the rule. A body-text requirement alone does not establish a figure-font requirement.

## Inspect the submission

- View the relevant page of a matching rendered PDF at the intended column or page size. Check that labels, units, legends, arrows, footnotes and line styles remain legible. Check grayscale where required or when color alone conveys meaning. Inspect the rendered result before claiming visual verification.
- If only a source file, extracted text or standalone asset is available, check the content it exposes. State which layout, color or readability judgments remain unverified. A caption cannot establish whether the plotted series are distinguishable.
- For diagrams, compare boundaries, execution context, actor names, ownership, arrow direction and order with the corresponding prose. Distinguish logical groupings from enforcement boundaries.
- For results, reconcile axes, scales, units, normalization, omitted ranges, uncertainty, panel labels, symbols and baselines with the text and underlying numbers when available. Use [evaluation-methodology.md](evaluation-methodology.md) for quantitative checks. Flag visually estimated values as approximate.
- Read caption and figure together, then compare them with the surrounding claim and cross-references. Check whether the primary text reference walks through the figure rather than leaving a bare parenthetical pointer, whether a key qualifier or unfavorable case disappears, or whether two figures repeat the same point without adding evidence.

Report the page, figure/table and panel, what a reader could infer, why that matters, and a minimal remedy. Keep design suggestions separate from factual discrepancies. Do not alter figures or underlying data during review.

## Project typography

Use this section only for creating or revising the artwork itself or for an explicit project typography check. Editing a caption alone does not trigger it.

Use **Times New Roman** for axis titles, tick labels, units, legends, panel letters, annotations and diagram labels. Leave manuscript captions and surrounding text under the document template's control.

- When drawing, set the family explicitly in the source, including bold and italic variants. For Matplotlib, set `font.family` after loading styles. Check availability with `font_manager.findfont("Times New Roman", fallback_to_default=False)`. Inspect local overrides and TeX-rendered labels separately.
- Embed fonts in PDF exports where supported. Verify the standalone export with `pdffonts figure.pdf` or an equivalent tool. A subset name such as `ABCDEF+TimesNewRomanPSMT` is valid.
- Report missing glyphs or substitutions. For rasterized or outlined text, inspect the source and rendering environment when possible and mark the font unverified if evidence is insufficient.
