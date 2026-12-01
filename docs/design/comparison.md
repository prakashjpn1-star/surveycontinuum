# Comparison denominators and export

## Contract

| Input | Output |
| --- | --- |
| Frozen wave snapshots and approved semantic mappings | Reproducible category counts and wave package |

```mermaid
flowchart TD
    A[Read pinned inputs] --> B["Partition pairs and recount denominators"]
    B --> C{All applicable checks satisfied?}
    C -->|No| D[Return exact diagnostics and evidence IDs]
    C -->|Yes| E[Prepare result and lineage]
    E --> F{Does this action persist a result?}
    F -->|No| G[Return read-only result]
    F -->|Yes| H[Recheck revision and command inside writer transaction]
    H --> I[Commit state, audit and receipt]
```

## Processing

Join by stable respondent, question and repeat row IDs. Partition considered answer pairs into directly comparable, converted, unresolved or excluded with exact reasons. Report the eligible pair denominator and each excluded/non-comparable count separately. Export package IDs, migration rules and original active/historical views.

Reports cite immutable response and rule versions. A later correction produces a successor with a count delta; the earlier package never recomputes itself.

Use one pair per canonical key after reviewed row mapping. For each key, first mark excluded when either wave definitively deactivates the question or a reviewed rule excludes it. Mark unresolved when required evidence, visibility or mapping is unknown. When both sides are active and answered, equal semantic digests and original row identity give directly comparable; an approved, successfully applied mapping gives converted. A declined or invalid answer preserves its distinct reason and stays outside the comparable denominator. Reject any mapping that joins two historical cells to one active destination. Report the considered count and the directly comparable plus converted denominator separately. Histories open from their own pinned wave snapshots.

For a read or preview, use a consistent snapshot and return its revision with the evidence. For an accepted command, validate the same domain predicates against the named input revisions and check the expected mutable revision before committing the record, event and receipt. A long-running job may checkpoint progress, but a partial calculation cannot satisfy publication gates.

## Failures and recovery

Keep each domain blocker tied to its input IDs and rule version. Attempted changes that fail validation preserve the last selected revision. Resolve an uncertain HTTP result by reading the original command receipt. A different intent needs a new command ID. A worker failure leaves its staging files outside the selected manifest and records the last safe progress marker.

## Requirement coverage

| ID | Behaviour | Checks |
| --- | --- | --- |
| SC07 | Produce wave comparisons that separate comparable, converted, unresolved and excluded responses with exact denominators. | SC-A05, SC-A06 |
| SC10 | Export a questionnaire/wave package with active and historical response views, migration decisions and reproducible comparison counts. | SC-A08 |
