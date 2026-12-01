# SurveyContinuum data model

| Record | Identity | Pinned or versioned fields |
| --- | --- | --- |
| questionnaire_package | package_id | questionnaire_id, revision, digest, state |
| question_revision | question_revision_id | package_id, question_id, semantic_digest, question_type, visible_if_json |
| wave | wave_id | package_id, predecessor_wave_id, frozen_snapshot_digest, revision, state |
| response_revision | response_revision_id | wave_id, respondent_alias, predecessor_id, accepted_sequence |
| answer_cell | cell_id | response_revision_id, question_id, repeat_row_id, status, value_json, activation |
| migration_revision | migration_id | source_package_id, target_package_id, reviewed_rules_json, reviewer_id, digest |
| comparison_report | comparison_id | source_wave_id, target_wave_id, migration_id, output_digest, denominator_json |

Use append-only revisions for evidence, rules and decisions. A mutable selection points to an immutable revision and carries an increasing version for comparison. Keep stable IDs distinct from labels. Use a foreign key wherever a typed reference targets a stored revision and check application-level invariants across rows during the write transaction.

A false or unknown visibility result never activates a question. Inactive historical values survive edits; they cannot enter the active denominator or be silently migrated.

## Common records

| Record | Essential fields |
| --- | --- |
| command_receipt | Workspace, command ID, actor, canonical payload digest, result, revision and commit sequence |
| audit_event | Monotonic sequence, actor, command ID, timestamp, domain event and evidence references |
| job | Job ID, input references, algorithm version, progress, cancellation and result status |
| publication | Publication ID, parent, pinned input IDs and immutable result payload digest |
| export_manifest | Publication ID, schema version, file names, sizes and file digests |

## Persistence rules

Enable foreign keys on every connection and use a bounded busy timeout. Store version and UTC milliseconds as signed Int64 after bounds checks. Put exact mathematical rationals in canonical reduced form. Canonical JSON uses UTF-8, sorted object keys, array order where meaningful, no NaN, and digest inputs which exclude presentation-only formatting. Keep successful command receipts and matching audit entries inside the same SQLite transaction as selected domain changes. A background export reads the immutable publication payload after commit.

Use exact decimal strings and rational conversion factors. If a target decimal cannot represent a rational result in its declared scale, return unresolved. Restrict visibility to typed equality, membership, AND, OR and NOT. Global questions may read earlier global questions. A repeat-row question may read earlier global questions or earlier questions in the same row. Cross-row and nested group references are out of the baseline.

[Structured JSON contracts](../schemas/README.md) define file and API payloads. Cross-record invariants are checked by the application and the independent oracle.

## Relationships

```mermaid
erDiagram
    QUESTIONNAIRE_PACKAGE ||--|{ QUESTION_REVISION : contains
    QUESTIONNAIRE_PACKAGE ||--o{ WAVE : governs
    WAVE ||--o{ RESPONSE_REVISION : accepts
    RESPONSE_REVISION ||--o{ ANSWER_CELL : records
    WAVE ||--o{ WAVE_SNAPSHOT : freezes
    WAVE_SNAPSHOT ||--o{ FROZEN_RESPONSE : selects
    WAVE_SNAPSHOT ||--o{ COMPARISON_REPORT : supplies
    MIGRATION_REVISION ||--o{ COMPARISON_REPORT : converts
```

The [SQLite contract](../database/README.md) records the proposed relational DDL and transaction constraints.
