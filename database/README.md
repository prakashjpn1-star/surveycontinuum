# SQLite storage contract

[Schema version 1](schema.sql) contains domain records and the common receipt, audit, job and publication records. Initialise real migrations inside a transaction and enable foreign keys on every connection. The application service checks cross-record invariants that a row schema cannot enforce.

The blank row key identifies a global answer. Repeated rows use a real stable ID and never the blank key. Check row group belongs to the pinned question and verify each frozen response belongs to the wave and alias being frozen. Audit invalid raw imports separately from accepted answers. Store questioned historical values with their original statuses and keep activation as a separate view field.

Use a consistent SQLite backup with its referenced file-digest manifest. Store current selection pointers with expected mutable revisions and record their changes in the same writer transaction as the accepted audit and command receipt. Store a PENDING publication before asynchronous export and switch to READY only when all files have been validated.
