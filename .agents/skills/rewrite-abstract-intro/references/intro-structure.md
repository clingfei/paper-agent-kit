# Abstract and Introduction: Argument Roles

Use these roles as an **argument map**, not a fixed seven-paragraph template. Match current venue constraints, paper type, and existing manuscript; a paragraph may combine adjacent roles if doing so strengthens the argument. Do not invent a new insight merely to fill a role.

## Introduction roles

| Role | Question answered | Required connection |
|---|---|---|
| Context and importance | What real setting makes this matter? | Reader knows why the issue deserves attention |
| Problem and consequence | What fails or costs too much, and for whom? | Concrete consequence follows from the setting |
| Root cause (when useful) | What structural reason produces this problem? | Explains why symptoms recur |
| Existing approaches and gap | What do the closest alternatives do, and where do they fall short for this goal? | Criticism supported by sources, not strawmen |
| Key insight | What different boundary, principle, or observation makes progress possible? | Responds to the actual root cause/gap |
| Realization challenges (optional) | Why is the insight nontrivial to implement? | Only substantive barriers, each tied to the design |
| Approach/system | What is proposed at a high level, and how does it realize the insight? | Mechanisms follow from insight and challenges |
| Contributions and evidence | What was built, evaluated, or established? | Contributions are deliverables, not a renamed taxonomy |

Different venues and article types may combine, reorder, or omit roles where justified. Avoid inflating a brief Introduction into fixed paragraph counts. A systems/security paper should still make its causal chain readable.

## Abstract roles

- Context / why the area matters, followed by the problem and its cost.
- Gap or structural cause sufficient to motivate the change.
- Key insight and concise description of the approach.
- Substantiated headline evidence or scope of validation, plus an accurately bounded takeaway.

Give the strongest supported insight and evidence prominence, avoiding defensive preambles. Treat the abstract as the completed Introduction compressed, **not** as an independent sales pitch. Align names, claims, conditions, baselines, and numbers with the Introduction and verified manuscript body. Do not add unmeasured performance figures or security guarantees.

## Correspondence and causal checks

1. For each abstract claim, locate its supporting Introduction passage and its source (body, data, or primary citation). Mark absent links.
2. For each Introduction paragraph, identify its role and one-sentence claim; split mixed roles only when clarity improves.
3. Follow the full causal chain: context → problem → why alternatives leave a gap → insight → mechanism → credible evidence. Locate every unargued jump.
4. The abstract must not claim more generality, stronger security, or better results than the body; qualifications survive compression.
5. The Introduction should not drown the insight in implementation history, unnecessary apologetic caveats, or un-interpreted result lists; move excess detail to Background/Design/Evaluation rather than silently deleting necessary evidence.
6. Preserve venue length, anonymity, definitions, macros, bibliography keys, and section references.
