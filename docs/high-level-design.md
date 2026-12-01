# SurveyContinuum high-level design

Maintain comparable answers across questionnaire waves while preserving past answers and the reasons questions were or were not asked. The browser presents previews and explanations. The application service makes authoritative decisions using a pinned SQLite revision and the applicable rules.

```mermaid
flowchart TB
    B[Browser workspaces] --> H[Loopback HTTP adapter]
    T[Headless test client] --> A[Application commands]
    H --> A
    A --> X[(SQLite and command receipts)]
    A --> J[Bounded job queue]
    J --> P[Staged package writer]
    P --> S[Verified selected manifest]
    A --> C0["Questionnaire authoring and publication"]
    A --> C1["Three-valued visibility and impact preview"]
    A --> C2["Response capture, review and wave freeze"]
    A --> C3["Semantic revision and compatibility diff"]
    A --> C4["Explicit wave migrations"]
    A --> C5["Comparison denominators and export"]
```

## Component ownership

| Component | Input | Output |
| --- | --- | --- |
| [Questionnaire authoring and publication](design/authoring.md) | Typed question definitions, option IDs, repeat scopes and visibility AST | Immutable package or field-path diagnostics |
| [Three-valued visibility and impact preview](design/visibility.md) | Pinned package, respondent answers and stable row IDs | Per-question TRUE, FALSE or UNKNOWN with causal dependency trace |
| [Response capture, review and wave freeze](design/responses.md) | Expected response revision, explicit statuses and reviewed corrections | Accepted response revision or concurrency diagnostic |
| [Semantic revision and compatibility diff](design/semantic-diff.md) | Old and new immutable questionnaire packages | Per-question direct carry-forward eligibility and change reasons |
| [Explicit wave migrations](design/migration.md) | Pinned source/target package revisions, migration rules and response snapshots | Converted, unresolved, excluded or identical records with lineage |
| [Comparison denominators and export](design/comparison.md) | Frozen wave snapshots and approved semantic mappings | Reproducible category counts and wave package |

## User journey and lifecycle

A fictional Nagpur neighbourhood workshop follows its repair-and-reuse habits over two waves. The designer changes a measurement from centimetres to millimetres and asks the reviewer to inspect exactly which records can be compared.

DRAFT → VALIDATED → PUBLISHED for questionnaire packages. Responses move OPEN → REVIEWED → FROZEN within each wave. Correction after freeze appends a successor response and comparison revision.

```mermaid
sequenceDiagram
    actor User
    participant UI as Browser
    participant API as Application service
    participant DB as SQLite writer
    participant Job as Bounded worker
    User->>UI: Review preview against selected revision
    UI->>API: Commit command ID and expected revision
    API->>DB: Begin immediate and check receipt
    alt Same accepted command and payload
        DB-->>UI: Original receipt
    else New command with valid current revision
        API->>DB: Persist domain changes, audit and receipt
        DB-->>UI: Committed sequence and new revision
        DB-->>Job: Pending export reference if required
        Job->>Job: Stage files, verify digests, publish manifest
    else Stale revision or conflicting command ID
        DB-->>UI: Conflict with current revision and affected IDs
    end
```

Run bounded calculation and export jobs on a pinned input revision. Capture that identity before queuing, build outside the SQLite write transaction and check the relevant current_revision before selecting a result. A frozen publication is always readable by its own ID. Show progress, a cancel action before selection, and an explicit terminal status.

## Decisions and risk

Use exact decimal strings and rational conversion factors. If a target decimal cannot represent a rational result in its declared scale, return unresolved. Restrict visibility to typed equality, membership, AND, OR and NOT. Global questions may read earlier global questions. A repeat-row question may read earlier global questions or earlier questions in the same row. Cross-row and nested group references are out of the baseline.

Ordinary Boolean short-circuiting and null coalescing can collapse unknown to false or treat zero as absent. Evaluate explicit typed values and three-valued truth, then classify comparison sets independently.

A false or unknown visibility result never activates a question. Inactive historical values survive edits; they cannot enter the active denominator or be silently migrated.

Read the [data model](data-model.md) for durable records and the [component designs](design/README.md) for narrower rules.
