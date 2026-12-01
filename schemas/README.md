# Structured contracts

JSON Schema 2020-12 describes file and request shape.

- [command.schema.json](command.schema.json) defines version 1 command envelope.
- [manifest.schema.json](manifest.schema.json) defines immutable publication manifest.
- [questionnaire.schema.json](questionnaire.schema.json) defines surveycontinuum questionnaire package.
- [response.schema.json](response.schema.json) defines surveycontinuum immutable response revision.
- [migration.schema.json](migration.schema.json) defines surveycontinuum reviewed migration rules.
- [expected-comparison.schema.json](expected-comparison.schema.json) defines surveycontinuum preview and comparison expectation.

The service checks AST depth, earlier references and scope, semantic digests, option membership, decimal scale, status/value fit and stable repeat-row identities. Values retained in answer history enter the active view only where visibility is TRUE. Comparison counts use one mutually exclusive category per considered key.

Validate canonical integer strings against storage bounds. File manifests use workspace-relative normalised paths, reject dot segments, path traversal, duplicate paths and symlinks, and verify byte counts and actual SHA-256 before selection.
