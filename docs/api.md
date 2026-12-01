# SurveyContinuum API version 1

| Method | Path under /v1 | Component | Contract |
| --- | --- | --- | --- |
| POST | /questionnaires/imports | [Questionnaire authoring and publication](design/authoring.md) | Validate types, reference scopes and acyclic visibility before selecting a draft. |
| POST | /questionnaires/{id}/publish | [Questionnaire authoring and publication](design/authoring.md) | Freeze validated package and semantic digests. |
| POST | /responses/{id}/preview | [Three-valued visibility and impact preview](design/visibility.md) | Evaluate proposed answer change without persisting it, with base revision and affected rows. |
| POST | /responses/{id}/commit | [Response capture, review and wave freeze](design/responses.md) | Recheck current revision and preview under a transaction, then append response. |
| POST | /waves/{id}/freeze | [Response capture, review and wave freeze](design/responses.md) | Pin the reviewed response revision set. |
| GET | /questionnaires/{id}/diff | [Semantic revision and compatibility diff](design/semantic-diff.md) | Compare with an explicit older package and return change reasons. |
| POST | /migrations | [Explicit wave migrations](design/migration.md) | Validate explicit identities, unit factors and option mappings. |
| POST | /comparisons | [Comparison denominators and export](design/comparison.md) | Start bounded comparison pinned to waves and reviewed migration. |
| POST | /comparisons/{id}/publish | [Comparison denominators and export](design/comparison.md) | Freeze the selected counts and package evidence. |

GET /v1/jobs/{id} returns progress and a terminal result. POST /v1/jobs/{id}/cancel requests cancellation before selection. GET /v1/commands/{id} resolves an uncertain mutation using its exact receipt. GET /v1/publications/{id} returns the immutable payload and manifest status. Limit lists with a cursor pinned to a snapshot and include affected stable IDs in detailed diagnostics.

## Command handling

Every mutating request supplies schema_version, command_id, actor_id and expected_revision where applicable. Validate the local session role and target identity. Compare canonical payload digest with stored receipt before any new write. Same ID, actor and payload returns the original response. Changed payload returns COMMAND_CONFLICT. VERSION_CONFLICT returns current_revision without modifying the domain record. Commit the domain changes, audit, sequence and receipt together. On a dropped response, the client reuses the original command ID and body or reads the receipt.

## Results

Return 200 for reads and accepted commands and 202 for bounded jobs. Use 400 for malformed JSON, 403 for role denial, 404 for missing identity, 409 for stale revision, conflicting command or unmet state, 422 for schema/domain diagnostics, 413 for request limits, and 503 for bounded writer contention. Errors return code, message, field path, related stable IDs and current_revision where relevant. A job status is independent of HTTP acceptance of its start command.

[JSON Schemas](../schemas/README.md) cover command and report structure. A schema-valid payload still needs server-side role, record and domain checks.
