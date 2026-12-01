# Semantic revision and compatibility diff

## Contract

| Input | Output |
| --- | --- |
| Old and new immutable questionnaire packages | Per-question direct carry-forward eligibility and change reasons |

```mermaid
flowchart TD
    A[Read pinned inputs] --> B["Hash semantic fields and classify changes"]
    B --> C{All applicable checks satisfied?}
    C -->|No| D[Return exact diagnostics and evidence IDs]
    C -->|Yes| E[Prepare result and lineage]
    E --> F{Does this action persist a result?}
    F -->|No| G[Return read-only result]
    F -->|Yes| H[Recheck revision and command inside writer transaction]
    H --> I[Commit state, audit and receipt]
```

## Processing

Canonicalise ID-independent question semantics including exact wording, type, option IDs and labels, units, visibility and repeat identity. Compare by stable question ID. Show field-specific differences before declaring an identical or changed digest.

A spelling or option-label change needs review even when only labels changed. Assign a new semantic revision without mutating the published source package.

For a read or preview, use a consistent snapshot and return its revision with the evidence. For an accepted command, validate the same domain predicates against the named input revisions and check the expected mutable revision before committing the record, event and receipt. A long-running job may checkpoint progress, but a partial calculation cannot satisfy publication gates.

## Failures and recovery

Keep each domain blocker tied to its input IDs and rule version. Attempted changes that fail validation preserve the last selected revision. Resolve an uncertain HTTP result by reading the original command receipt. A different intent needs a new command ID. A worker failure leaves its staging files outside the selected manifest and records the last safe progress marker.

## Requirement coverage

| ID | Behaviour | Checks |
| --- | --- | --- |
| SC05 | Compare questionnaire versions by semantic digest and identify every question needing cross-wave review. | SC-A04 |
