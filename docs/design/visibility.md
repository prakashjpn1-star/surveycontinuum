# Three-valued visibility and impact preview

## Contract

| Input | Output |
| --- | --- |
| Pinned package, respondent answers and stable row IDs | Per-question TRUE, FALSE or UNKNOWN with causal dependency trace |

```mermaid
flowchart TD
    A[Read pinned inputs] --> B["Evaluate predicates and descendant activation"]
    B --> C{All applicable checks satisfied?}
    C -->|No| D[Return exact diagnostics and evidence IDs]
    C -->|Yes| E[Prepare result and lineage]
    E --> F{Does this action persist a result?}
    F -->|No| G[Return read-only result]
    F -->|Yes| H[Recheck revision and command inside writer transaction]
    H --> I[Commit state, audit and receipt]
```

## Processing

Evaluate in topological order. Read ANSWERED values only from active predecessor rows; declined, unknown, invalid, not asked or inactive dependencies yield UNKNOWN. For AND, FALSE dominates; for OR, TRUE dominates; NOT preserves UNKNOWN. Recompute affected descendant instances after an edit and present visibility changes before acceptance.

Only TRUE activates the question. An inactive historic value stays in storage but cannot act as an active dependency. Missing and false reasons remain distinguishable.

For a read or preview, use a consistent snapshot and return its revision with the evidence. For an accepted command, validate the same domain predicates against the named input revisions and check the expected mutable revision before committing the record, event and receipt. A long-running job may checkpoint progress, but a partial calculation cannot satisfy publication gates.

## Failures and recovery

Keep each domain blocker tied to its input IDs and rule version. Attempted changes that fail validation preserve the last selected revision. Resolve an uncertain HTTP result by reading the original command receipt. A different intent needs a new command ID. A worker failure leaves its staging files outside the selected manifest and records the last safe progress marker.

## Requirement coverage

| ID | Behaviour | Checks |
| --- | --- | --- |
| SC02 | Preview all question states with sample answers and explain TRUE, FALSE and UNKNOWN activation decisions. | SC-A02 |
| SC04 | Recompute downstream visibility after an earlier answer changes, retaining inactive historical answers and showing an impact preview. | SC-A02, SC-A03 |
