# SurveyContinuum operation and recovery

## Offline runtime contract

Inventory the local Linux desktop before choosing interpreter and browser versions. Serve local static files over a loopback address and keep domain rules in a shared application layer. Use two background workers at most, bounded input and output sizes, and a single SQLite writer queue. Use SQLite WAL with foreign keys enabled on every connection, a bounded busy timeout and an explicit durability setting. Measure on the real storage configuration. Reserve stable local role IDs and return structured access and revision errors.

Use fabricated adult respondent aliases and household-free examples. No real addresses, children’s, health or other sensitive survey data belongs in a public fixture.

## Jobs and publication

```mermaid
stateDiagram-v2
    [*] --> QUEUED
    QUEUED --> RUNNING
    QUEUED --> CANCELLED
    RUNNING --> CANCELLED
    RUNNING --> FAILED
    RUNNING --> VALIDATED
    VALIDATED --> SELECTED
    VALIDATED --> FAILED
```

Use job input IDs and digests rather than latest mutable state. Honour cancellation during processing and before publication. Write candidate files to a sibling staging location, verify each byte digest, flush through the local filesystem and atomically select a complete manifest. Readers follow that manifest without scanning staging. A failed or interrupted stage preserves the prior selection. If the domain publication committed first, retry export using the same immutable payload and publication ID.

## Backup and restore

Create a consistent SQLite backup using its backup API. Pin attachment revisions and include their digest manifest while copying. Restore into an empty directory, verify SQLite integrity and foreign keys, verify all referenced attachment and export hashes, then compare the latest complete publication with the independent checker. Admit writes after validation completes. Keep stages and published files in controlled local paths, reject traversal, and never render imported text as executable markup.

Offline launch and acceptance commands are implementation deliverables. [Acceptance plan](acceptance-plan.md) records the proposed evidence and recovery scenarios.
