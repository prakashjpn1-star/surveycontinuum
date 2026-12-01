# Offline operation and command contracts

The reference deployment is one Linux desktop with CPU, disk, an installed Python standard library, SQLite and bundled HTML, CSS and JavaScript. Confirm the available toolchain before implementation. Browser windows and the headless acceptance interface use identical application operations. Local role checks use the actor assigned to the browser session. Bind the server to loopback, check browser request origin and escape imported text. All examples use fictional Indian settings and original records.

## Versions and retries

Use stable IDs independent of labels and sort order. Use integer UTC milliseconds for stored instants, explicit units for quantities and canonical decimal strings for values outside JavaScript's exact range. The shared wire envelope uses decimal strings for revisions and event sequences. Reject unsupported schema versions before changes. Preserve unknown, missing and invalid as distinct states.

Hash the canonical schema version, operation, actor, target, expected revision and payload. Use sorted UTF-8 JSON object keys and preserve semantically ordered arrays and exact source text. Persist the command receipt, audit and domain state together in a SQLite write transaction. Read a matching receipt first, then recheck expected revisions and domain rules for any new command. A repeated ID with different canonical input returns COMMAND_CONFLICT. A stale revision returns VERSION_CONFLICT with current revision and affected records. Commit order decides competing writes. A lost HTTP response is resolved by the original command ID; refreshing a desk performs no write.

## Bounded jobs and restoration

Import preview pins staged bytes and the selected base revision. Commit revalidates that identity and the complete batch. Background work pins immutable revisions, reports progress and checks cancellation at bounded steps. Use at most two background workers and target at most 1 GiB process memory. Admission, cancellation and limits give explicit status. Reject untrusted paths and manually supplied file destinations.

Publish a fixed payload with exact input/rule versions, then stage file exports and verify byte lengths and SHA-256 digests before selecting the complete manifest. A failed file export leaves the prior complete selection readable and can be retried against the committed payload. Use file and directory sync where supported and record actual filesystem assumptions. Restore a consistent SQLite backup and all referenced attachments/packages into an empty workspace, verify health and digests, then admit readers and writers.

~~~mermaid
sequenceDiagram
    actor B as Browser desk
    participant A as Application operation
    participant S as SQLite writer
    participant W as Export job
    B->>A: Command ID and expected revision
    A->>S: Check receipt then recheck current inputs
    S-->>A: Commit changes audit receipt and fixed payload
    A-->>B: Accepted receipt or exact conflict
    S->>W: Read committed immutable payload
    W->>W: Verify staged files and select complete manifest
~~~

The [shared JSON schemas](../schemas/shared/README.md) describe the transport shape. Domain invariants and permissions are enforced by the relevant service. See the [planned evidence](acceptance-report.md) for release checks.
