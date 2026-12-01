# Acceptance evidence

This is the design baseline. Each check is scheduled for the application implementation stage. Store the actual command, input/build digests, seed, expected result, observed result and evidence path when a check is run. Use the [evidence schema](../schemas/shared/acceptance-evidence.schema.json).

| Check | Required result | Status | Observed evidence |
| --- | --- | --- | --- |
| SC-A01 | Import wrong option IDs, type mismatches, repeated-group identity collisions and visibility cycles. Rejected packages remain unpublished. | NOT RUN | Pending implementation |
| SC-A02 | Compare visibility with an independent truth-table evaluator on 500 small generated forms. Include missing dependencies, nested Boolean expressions and an answer that deactivates a later question. | NOT RUN | Pending implementation |
| SC-A03 | Enter zero, DECLINED and NOT_ASKED in separate records. After changing an earlier answer and freezing a wave, verify historical retention and the correct active view. | NOT RUN | Pending implementation |
| SC-A04 | Change wording, unit and an option label in separate revisions. Each semantic digest changes, and no old approval or carry-forward is silently retained. | NOT RUN | Pending implementation |
| SC-A05 | Migrate a measurement from centimetres to millimetres with an exact declared factor, then test an unmapped choice and renamed repeated-row label. Only explicit identity and conversion rules apply. | NOT RUN | Pending implementation |
| SC-A06 | Independently count comparable, converted, unresolved and excluded answers. A corrected frozen-wave response creates a successor report with new counts while the old report remains reproducible. | NOT RUN | Pending implementation |
| SC-A07 | Race response edits, retry a submission after a lost response and terminate migration publication. No answer is duplicated and no partial migration becomes selected. | NOT RUN | Pending implementation |
| SC-A08 | Restore the package into an empty workspace and independently reproduce visibility, active response selection and all comparison denominators. | NOT RUN | Pending implementation |

For performance, record the actual desktop, interpreter, fixture size and shape, configured limits, five runs, the median, slowest result and peak RSS. Preserve failures and interrupted runs with their status. Commands and evidence remain pending until the runtime and independent checker exist.
