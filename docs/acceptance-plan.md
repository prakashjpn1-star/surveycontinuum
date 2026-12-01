# SurveyContinuum acceptance plan

## Independent checker

Build the reference truth evaluator from a 3×3 table for AND and OR and a three-entry NOT table, with a different graph traversal. Compare all instances on 500 small generated forms. Use a second simple group-by over canonical response keys to recount all category denominators from exported records.

## Source catalogue

| Case | Planned check | Observed evidence |
| --- | --- | --- |
| SC-A01 | Import wrong option IDs, type mismatches, repeated-group identity collisions and visibility cycles. Rejected packages remain unpublished. | NOT RUN |
| SC-A02 | Compare visibility with an independent truth-table evaluator on 500 small generated forms. Include missing dependencies, nested Boolean expressions and an answer that deactivates a later question. | NOT RUN |
| SC-A03 | Enter zero, DECLINED and NOT_ASKED in separate records. After changing an earlier answer and freezing a wave, verify historical retention and the correct active view. | NOT RUN |
| SC-A04 | Change wording, unit and an option label in separate revisions. Each semantic digest changes, and no old approval or carry-forward is silently retained. | NOT RUN |
| SC-A05 | Migrate a measurement from centimetres to millimetres with an exact declared factor, then test an unmapped choice and renamed repeated-row label. Only explicit identity and conversion rules apply. | NOT RUN |
| SC-A06 | Independently count comparable, converted, unresolved and excluded answers. A corrected frozen-wave response creates a successor report with new counts while the old report remains reproducible. | NOT RUN |
| SC-A07 | Race response edits, retry a submission after a lost response and terminate migration publication. No answer is duplicated and no partial migration becomes selected. | NOT RUN |
| SC-A08 | Restore the package into an empty workspace and independently reproduce visibility, active response selection and all comparison denominators. | NOT RUN |

## Browser walkthrough

A fictional Nagpur neighbourhood workshop follows its repair-and-reuse habits over two waves. The designer changes a measurement from centimetres to millimetres and asks the reviewer to inspect exactly which records can be compared. Open two local windows with separate actors. Follow the example from input preview through review to the immutable report, then open the report’s evidence references. Ask the other actor to change the same draft before submitting a stale action. The first accepted revision stays selected and the second receives VERSION_CONFLICT with a current revision.

## Failure and recovery walkthrough

Install barriers before and after the writer commit. Terminate the process at each barrier, reopen the workspace and compare the persisted domain revision, audit and receipt with the committed boundary. Retry with the original command ID and payload, then deliberately change the payload. A matching retry reproduces the original outcome, and the changed payload produces COMMAND_CONFLICT. Repeat around manifest selection and verify the last complete export. Use a controlled clock where a rule depends on time.

## Evidence

Implementation must provide executable per-case commands. Retain fixture seed and bytes, input SHA-256, software revision, rules/configuration, actual command, expected result, observed result and stable evidence path. Mark PASSED, FAILED or NOT RUN. Run each defined performance fixture five times, report median, slowest and peak memory, and retain failures. These static fixtures do not establish measured results.
