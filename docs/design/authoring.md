# Questionnaire authoring and publication

## Contract

| Input | Output |
| --- | --- |
| Typed question definitions, option IDs, repeat scopes and visibility AST | Immutable package or field-path diagnostics |

```mermaid
flowchart TD
    A[Read pinned inputs] --> B["Validate types, row scope and graph"]
    B --> C{All applicable checks satisfied?}
    C -->|No| D[Return exact diagnostics and evidence IDs]
    C -->|Yes| E[Prepare result and lineage]
    E --> F{Does this action persist a result?}
    F -->|No| G[Return read-only result]
    F -->|Yes| H[Recheck revision and command inside writer transaction]
    H --> I[Commit state, audit and receipt]
```

## Processing

Validate type and unit metadata. Check duplicate IDs and option references, and confirm each predicate points to an earlier question in a compatible row or global scope. Validate the dependency DAG and repeat nesting depth one before freezing the semantic package digest.

Display labels and row positions do not identify answers. Reject cyclic graphs, ambiguous repeat scope and mismatched typed predicates.

For a read or preview, use a consistent snapshot and return its revision with the evidence. For an accepted command, validate the same domain predicates against the named input revisions and check the expected mutable revision before committing the record, event and receipt. A long-running job may checkpoint progress, but a partial calculation cannot satisfy publication gates.

## Failures and recovery

Keep each domain blocker tied to its input IDs and rule version. Attempted changes that fail validation preserve the last selected revision. Resolve an uncertain HTTP result by reading the original command receipt. A different intent needs a new command ID. A worker failure leaves its staging files outside the selected manifest and records the last safe progress marker.

## Requirement coverage

| ID | Behaviour | Checks |
| --- | --- | --- |
| SC01 | Author and validate typed questionnaires, stable option IDs, bounded repeated groups and acyclic visibility dependencies. | SC-A01 |
