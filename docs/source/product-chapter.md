# SurveyContinuum source chapter

## Purpose and intended users

SurveyContinuum is a questionnaire and change-management workspace for fictional longitudinal field studies. It is for questionnaire designers, field coordinators and data reviewers who need to collect comparable answers over several waves. Designers can build branching forms, test them, revise questions and understand which older responses can still be compared. The central challenge is preserving the meaning of an answer when the wording, options, units or skip conditions change.

## Complete workflow and core records

A designer prepares a typed questionnaire, validates branching and publishes a wave package. Field desks enter generated adult responses through local browser forms. Reviewers resolve invalid or inconsistent entries and freeze a wave. The designer then prepares a new version, reviews compatibility changes and publishes explicit migration and comparison rules. Reports show which responses are directly comparable and which require separate treatment.

Core records are question ID, semantic revision, type, option ID, unit, visibility expression, repeated-group definition, questionnaire package, respondent alias, response version, review decision, migration plan and wave comparison. All identities and answers are invented. No real personal, health or children's data is needed. No AI, remote collection service or statistical inference about real populations is required.

## Exact domain contracts

Question types are integer, exact decimal, Boolean, single choice, multiple choice and text. Visibility expressions use typed equality, membership, AND, OR and NOT over earlier question IDs in an acyclic dependency graph. A missing dependency evaluates to UNKNOWN. AND is FALSE if either input is FALSE, otherwise UNKNOWN if either is UNKNOWN. OR is TRUE if either input is TRUE, otherwise UNKNOWN if either is UNKNOWN. NOT preserves UNKNOWN. Only TRUE activates a question; FALSE and UNKNOWN remain distinct visibility reasons. Repeated groups have stable row IDs, not positions, with bounded nesting depth of one.

Answer status is ANSWERED, NOT_ASKED, DECLINED, UNKNOWN or INVALID. Numeric zero is an answer. A response to a question that later becomes inactive is retained as historical but excluded from the active view. Editing an earlier answer recomputes downstream visibility and displays affected responses before commit; it cannot delete them automatically.

A question semantic digest includes wording, type, options, unit and visibility rule. Any change requires explicit cross-wave review. Automatic carry-forward is allowed only for an identical semantic digest and exact repeated-row identity. A unit conversion or option mapping needs a versioned migration rule. Unmapped values remain unresolved; a migration must never fabricate an answer. Comparison reports pin questionnaire and migration versions and label excluded or non-comparable records explicitly.

## Mandatory functional requirements

- SC01 Author and validate typed questionnaires, stable option IDs, bounded repeated groups and acyclic visibility dependencies. (A01)

- SC02 Preview all question states with sample answers and explain TRUE, FALSE and UNKNOWN activation decisions. (A02)

- SC03 Capture response values with explicit statuses and immutable response revisions after wave freeze. (A03)

- SC04 Recompute downstream visibility after an earlier answer changes, retaining inactive historical answers and showing an impact preview. (A02, A03)

- SC05 Compare questionnaire versions by semantic digest and identify every question needing cross-wave review. (A04)

- SC06 Define explicit unit, choice and row-identity migration rules, rejecting ambiguous mappings and invented values. (A04, A05)

- SC07 Produce wave comparisons that separate comparable, converted, unresolved and excluded responses with exact denominators. (A05, A06)

- SC08 Support field review and correction without changing a previously frozen response or comparison report. (A03, A06)

- SC09 Apply revision-controlled edits, retry-safe response submission and atomic migration publication under the common protocol. (A07)

- SC10 Export a questionnaire/wave package with active and historical response views, migration decisions and reproducible comparison counts. (A08)

## Browser experience

Provide a form designer, visibility debugger, respondent desk, correction review, questionnaire diff and wave comparison. A field user sees why a required field is missing and can deliberately record DECLINED. A reviewer can inspect an old inactive answer without mistaking it for a current response. Charts must expose the selected denominator and comparison category behind every count.

## Acceptance cases

- SC-A01 Import wrong option IDs, type mismatches, repeated-group identity collisions and visibility cycles. Rejected packages remain unpublished.

- SC-A02 Compare visibility with an independent truth-table evaluator on 500 small generated forms. Include missing dependencies, nested Boolean expressions and an answer that deactivates a later question.

- SC-A03 Enter zero, DECLINED and NOT_ASKED in separate records. After changing an earlier answer and freezing a wave, verify historical retention and the correct active view.

- SC-A04 Change wording, unit and an option label in separate revisions. Each semantic digest changes, and no old approval or carry-forward is silently retained.

- SC-A05 Migrate a measurement from centimetres to millimetres with an exact declared factor, then test an unmapped choice and renamed repeated-row label. Only explicit identity and conversion rules apply.

- SC-A06 Independently count comparable, converted, unresolved and excluded answers. A corrected frozen-wave response creates a successor report with new counts while the old report remains reproducible.

- SC-A07 Race response edits, retry a submission after a lost response and terminate migration publication. No answer is duplicated and no partial migration becomes selected.

- SC-A08 Restore the package into an empty workspace and independently reproduce visibility, active response selection and all comparison denominators.

## Delivery milestones and growth

First build questionnaire types and the independent visibility checker. Add respondent forms, statuses and impact previews. Then implement semantic diffs, explicit migrations and frozen wave comparisons. Target 2,000 questions, 20,000 fictional respondents and 500,000 response cells; visibility for one response should update below 500 ms and one comparison below 20 seconds. Optional growth includes coordinated multi-form modules and reviewed cross-study question mappings with explicit comparability decisions.
