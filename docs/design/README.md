# SurveyContinuum component designs

Each component uses pinned inputs and returns explicit evidence or a reason it could not finish.

| Component | Requirements | Output |
| --- | --- | --- |
| [Questionnaire authoring and publication](authoring.md) | SC01 | Immutable package or field-path diagnostics |
| [Three-valued visibility and impact preview](visibility.md) | SC02, SC04 | Per-question TRUE, FALSE or UNKNOWN with causal dependency trace |
| [Response capture, review and wave freeze](responses.md) | SC03, SC08, SC09 | Accepted response revision or concurrency diagnostic |
| [Semantic revision and compatibility diff](semantic-diff.md) | SC05 | Per-question direct carry-forward eligibility and change reasons |
| [Explicit wave migrations](migration.md) | SC06 | Converted, unresolved, excluded or identical records with lineage |
| [Comparison denominators and export](comparison.md) | SC07, SC10 | Reproducible category counts and wave package |
