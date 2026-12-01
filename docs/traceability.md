# Requirement traceability

The requirement and check IDs are those in the source chapter. All listed checks are planned.

| Requirement | Expected behaviour | Design | Acceptance checks |
| --- | --- | --- | --- |
| SC01 | Author and validate typed questionnaires, stable option IDs, bounded repeated groups and acyclic visibility dependencies. | [Questionnaire authoring and publication](design/authoring.md) | SC-A01 |
| SC02 | Preview all question states with sample answers and explain TRUE, FALSE and UNKNOWN activation decisions. | [Three-valued visibility and impact preview](design/visibility.md) | SC-A02 |
| SC03 | Capture response values with explicit statuses and immutable response revisions after wave freeze. | [Response capture, review and wave freeze](design/responses.md) | SC-A03 |
| SC04 | Recompute downstream visibility after an earlier answer changes, retaining inactive historical answers and showing an impact preview. | [Three-valued visibility and impact preview](design/visibility.md) | SC-A02, SC-A03 |
| SC05 | Compare questionnaire versions by semantic digest and identify every question needing cross-wave review. | [Semantic revision and compatibility diff](design/semantic-diff.md) | SC-A04 |
| SC06 | Define explicit unit, choice and row-identity migration rules, rejecting ambiguous mappings and invented values. | [Explicit wave migrations](design/migration.md) | SC-A04, SC-A05 |
| SC07 | Produce wave comparisons that separate comparable, converted, unresolved and excluded responses with exact denominators. | [Comparison denominators and export](design/comparison.md) | SC-A05, SC-A06 |
| SC08 | Support field review and correction without changing a previously frozen response or comparison report. | [Response capture, review and wave freeze](design/responses.md) | SC-A03, SC-A06 |
| SC09 | Apply revision-controlled edits, retry-safe response submission and atomic migration publication under the common protocol. | [Response capture, review and wave freeze](design/responses.md) | SC-A07 |
| SC10 | Export a questionnaire/wave package with active and historical response views, migration decisions and reproducible comparison counts. | [Comparison denominators and export](design/comparison.md) | SC-A08 |

The [engineering contracts](engineering-contracts.md) cover offline operation, collaboration, acceptance evidence and recovery across every component.
