# Common requirements source extract

## Common product requirements

Every concept must provide a complete browser application. Its main workspace should help its intended user finish a real task, inspect difficult decisions and recover from a mistake. A record editor or dashboard alone does not satisfy the scope. Implement the domain behaviour described in each chapter; a generic workflow framework cannot substitute for it.

Use one offline Linux desktop, local disk and CPU. Several browser windows may connect to the same local server to demonstrate collaboration. Python with its standard library, SQLite and local HTML/CSS/JavaScript is the reference option. Confirm the actual interpreter and available packages before implementation. Another language is acceptable when its complete toolchain is already available offline. No mandatory feature may require internet, Docker, GPU, cloud accounts, external APIs, sound, downloaded packages or AI/ML.

Use original fictional organisations, actors, records and fixtures. No employer/client work, confidential material, real private data, real credentials, live production systems, biology or security projects are required. Where a concept uses permissions, academic rules or allocation policies, implement the explicitly defined fictional rules. The product must not claim compliance with real laws, institutional regulations or professional standards. Measurements and reports must not be presented as clinical or safety decisions.

## Shared architecture and correctness

Separate domain operations, persistence, import/export and browser presentation. Both the browser and a headless test interface must use the same application operations. Background work must expose progress, cancellation and a final status. A refresh must not accidentally resubmit a mutation. Local role checks are sufficient for fictional demonstrations; implementing a new authentication protocol is outside the core scope.

Assign stable IDs independently of display names and ordering. Version imported schemas, mutable records, rules and published packages. Use UTC integer milliseconds for stored instants and explicit units for quantities. Use decimal strings for integers beyond JavaScript's exact range. Invalid, ambiguous and missing values must remain distinguishable. Do not guess a replacement value during import or migration.

Every mutation carries a command ID and expected record revision where relevant. Commit the domain changes, audit event and command receipt in one database transaction. A retry with the same command ID and payload returns the original outcome. Reusing that ID with a different payload returns COMMAND_CONFLICT. A stale revision returns VERSION_CONFLICT and cannot overwrite another person's work. Demonstrate both rules using competing browser sessions.

Published results pin their input revision and rule versions. Later corrections create a new result or a visible impact delta; they cannot silently change a published report. Import preview is separate from commit. Invalid batches leave the selected revision unchanged. Exports use temporary files, digests and atomic publication so interruption preserves the last complete package. Backup and restore must use a consistent database snapshot and verify referenced attachments.

Each project requires at least one independent reference checker, defined in its chapter. It must use a meaningfully different implementation, not call the production decision path. Generated cases must retain their seed and failing input. Use controlled clocks for time-dependent cases and barriers for concurrency cases rather than relying on random sleep delays.

## Evidence and resource targets

All functional requirements and acceptance checks below are proposed work, not completed implementation. The performance numbers are initial targets, not measured claims. Record the actual machine, interpreter, fixture size, five measured runs, median, slowest run and peak resident memory. The default resource target is at most 1 GiB process memory and two background workers. A configured limit must produce a clear failure or incomplete status, never an apparently complete partial result.

Each release must include original fixtures, offline launch instructions, architecture and rule contracts, automated checks, reproducible evidence and known limitations. A result report records input digests, software revision, configuration and checks marked passed, failed or not run. Include a complete browser walkthrough and a separate failure/recovery walkthrough. The mandatory scope must work before optional growth features count towards completion.

## Requirement coverage convention

Each chapter contains ten functional requirements and eight acceptance cases. Every functional requirement names its covering case or cases in parentheses; A01 within a chapter means that chapter's prefixed case, such as DW-A01. This gives 100 functional requirements and 80 acceptance cases across the document. Each acceptance case must eventually link to a command, expected result and saved observed evidence. Meeting a record count or finishing a planned number of messages does not establish completion.
