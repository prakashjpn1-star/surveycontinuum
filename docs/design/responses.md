# Response capture, review and wave freeze

## Contract

| Input | Output |
| --- | --- |
| Expected response revision, explicit statuses and reviewed corrections | Accepted response revision or concurrency diagnostic |

```mermaid
flowchart TD
    A[Read pinned inputs] --> B["Validate statuses and append response"]
    B --> C{All applicable checks satisfied?}
    C -->|No| D[Return exact diagnostics and evidence IDs]
    C -->|Yes| E[Prepare result and lineage]
    E --> F{Does this action persist a result?}
    F -->|No| G[Return read-only result]
    F -->|Yes| H[Recheck revision and command inside writer transaction]
    H --> I[Commit state, audit and receipt]
```

## Processing

Validate active fields against exact integer, decimal, Boolean, choice and text types. Store stable respondent, question and repeat-row identity with every answer. Track inactive histories separately from the active view. Freeze a wave with one explicit response revision per respondent; corrections append successor snapshots.

Zero is an answered value. Non-ANSWERED status never masquerades as a numeric zero. Retry cannot duplicate a response or overwrite a competing edit.

For a read or preview, use a consistent snapshot and return its revision with the evidence. For an accepted command, validate the same domain predicates against the named input revisions and check the expected mutable revision before committing the record, event and receipt. A long-running job may checkpoint progress, but a partial calculation cannot satisfy publication gates.

## Failures and recovery

Keep each domain blocker tied to its input IDs and rule version. Attempted changes that fail validation preserve the last selected revision. Resolve an uncertain HTTP result by reading the original command receipt. A different intent needs a new command ID. A worker failure leaves its staging files outside the selected manifest and records the last safe progress marker.

## Requirement coverage

| ID | Behaviour | Checks |
| --- | --- | --- |
| SC03 | Capture response values with explicit statuses and immutable response revisions after wave freeze. | SC-A03 |
| SC08 | Support field review and correction without changing a previously frozen response or comparison report. | SC-A03, SC-A06 |
| SC09 | Apply revision-controlled edits, retry-safe response submission and atomic migration publication under the common protocol. | SC-A07 |
