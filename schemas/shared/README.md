# Shared contracts

- [command-envelope](command-envelope.schema.json)
- [command-receipt](command-receipt.schema.json)
- [problem](problem.schema.json)
- [publication-manifest](publication-manifest.schema.json)
- [acceptance-evidence](acceptance-evidence.schema.json)

Each domain command additionally validates its own typed payload and dependencies. Use normalised relative paths, verify byte counts and reject duplicate or external paths when reading a publication manifest. A saved evidence report records observations from real runs.
