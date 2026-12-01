# Explicit wave migrations

## Contract

| Input | Output |
| --- | --- |
| Pinned source/target package revisions, migration rules and response snapshots | Converted, unresolved, excluded or identical records with lineage |

```mermaid
flowchart TD
    A[Read pinned inputs] --> B["Resolve identity or approved explicit mapping"]
    B --> C{All applicable checks satisfied?}
    C -->|No| D[Return exact diagnostics and evidence IDs]
    C -->|Yes| E[Prepare result and lineage]
    E --> F{Does this action persist a result?}
    F -->|No| G[Return read-only result]
    F -->|Yes| H[Recheck revision and command inside writer transaction]
    H --> I[Commit state, audit and receipt]
```

## Processing

Allow automatic carry-forward only for equal semantic digests and exact repeat row IDs. Select an approved mapping with explicit source/destination identities, rational conversion or choice map. Evaluate the converted value against destination type and visibility. Keep unmapped, ambiguous, or non-representable values in the review queue.

No best guess or implicit rounding. Two mappings for the same source identity block publication unless a reviewed deterministic rule disambiguates them.

For a read or preview, use a consistent snapshot and return its revision with the evidence. For an accepted command, validate the same domain predicates against the named input revisions and check the expected mutable revision before committing the record, event and receipt. A long-running job may checkpoint progress, but a partial calculation cannot satisfy publication gates.

## Failures and recovery

Keep each domain blocker tied to its input IDs and rule version. Attempted changes that fail validation preserve the last selected revision. Resolve an uncertain HTTP result by reading the original command receipt. A different intent needs a new command ID. A worker failure leaves its staging files outside the selected manifest and records the last safe progress marker.

## Requirement coverage

| ID | Behaviour | Checks |
| --- | --- | --- |
| SC06 | Define explicit unit, choice and row-identity migration rules, rejecting ambiguous mappings and invented values. | SC-A04, SC-A05 |
