# SurveyContinuum product requirements

Maintain comparable answers across questionnaire waves while preserving past answers and the reasons questions were or were not asked. The intended users are the questionnaire designer, field coordinator, respondent desk operator and data reviewer.

## Workflow

A fictional Nagpur neighbourhood workshop follows its repair-and-reuse habits over two waves. The designer changes a measurement from centimetres to millimetres and asks the reviewer to inspect exactly which records can be compared.

A designer prepares a typed questionnaire, validates branching and publishes a wave package. Field desks enter generated adult responses through local browser forms. Reviewers resolve invalid or inconsistent entries and freeze a wave. The designer then prepares a new version, reviews compatibility changes and publishes explicit migration and comparison rules. Reports show which responses are directly comparable and which require separate treatment.

## Domain rules


Question types are integer, exact decimal, Boolean, single choice, multiple choice and text. Visibility expressions use typed equality, membership, AND, OR and NOT over earlier question IDs in an acyclic dependency graph. A missing dependency evaluates to UNKNOWN. AND is FALSE if either input is FALSE, otherwise UNKNOWN if either is UNKNOWN. OR is TRUE if either input is TRUE, otherwise UNKNOWN if either is UNKNOWN. NOT preserves UNKNOWN. Only TRUE activates a question; FALSE and UNKNOWN remain distinct visibility reasons. Repeated groups have stable row IDs, not positions, with bounded nesting depth of one.

Answer status is ANSWERED, NOT_ASKED, DECLINED, UNKNOWN or INVALID. Numeric zero is an answer. A response to a question that later becomes inactive is retained as historical but excluded from the active view. Editing an earlier answer recomputes downstream visibility and displays affected responses before commit; it cannot delete them automatically.

A question semantic digest includes wording, type, options, unit and visibility rule. Any change requires explicit cross-wave review. Automatic carry-forward is allowed only for an identical semantic digest and exact repeated-row identity. A unit conversion or option mapping needs a versioned migration rule. Unmapped values remain unresolved; a migration must never fabricate an answer. Comparison reports pin questionnaire and migration versions and label excluded or non-comparable records explicitly.

## Functional requirements

| ID | Required behaviour | Component | Acceptance |
| --- | --- | --- | --- |
| SC01 | Author and validate typed questionnaires, stable option IDs, bounded repeated groups and acyclic visibility dependencies. | [Questionnaire authoring and publication](design/authoring.md) | SC-A01 |
| SC02 | Preview all question states with sample answers and explain TRUE, FALSE and UNKNOWN activation decisions. | [Three-valued visibility and impact preview](design/visibility.md) | SC-A02 |
| SC03 | Capture response values with explicit statuses and immutable response revisions after wave freeze. | [Response capture, review and wave freeze](design/responses.md) | SC-A03 |
| SC04 | Recompute downstream visibility after an earlier answer changes, retaining inactive historical answers and showing an impact preview. | [Three-valued visibility and impact preview](design/visibility.md) | SC-A02, SC-A03 |
| SC05 | Compare questionnaire versions by semantic digest and identify every question needing cross-wave review. | [Semantic revision and compatibility diff](design/semantic-diff.md) | SC-A04 |
| SC06 | Define explicit unit, choice and row-identity migration rules, rejecting ambiguous mappings and invented values. | [Explicit wave migrations](design/migration.md) | SC-A04, SC-A05 |
| SC07 | Produce wave comparisons that separate comparable, converted, unresolved and excluded responses with exact denominators. | [Comparison denominators and export](design/comparison.md) | SC-A05, SC-A06 |
| SC08 | Support field review and correction without changing a previously frozen response or comparison report. | [Response capture, review and wave freeze](design/responses.md) | SC-A03, SC-A06 |
| SC09 | Apply revision-controlled edits, retry-safe response submission and atomic migration publication under the common protocol. | [Response capture, review and wave freeze](design/responses.md) | SC-A07 |
| SC10 | Export a questionnaire/wave package with active and historical response views, migration decisions and reproducible comparison counts. | [Comparison denominators and export](design/comparison.md) | SC-A08 |

## Browser workspace

Provide a form designer, visibility debugger, respondent desk, correction review, questionnaire diff and wave comparison. A field user sees why a required field is missing and can deliberately record DECLINED. A reviewer can inspect an old inactive answer without mistaking it for a current response. Charts must expose the selected denominator and comparison category behind every count.

## Offline environment and resource targets

The baseline runs on one offline Linux desktop using the installed Python standard library, SQLite, CPU and disk. Local browser windows represent multiple roles. Inventory the installed tools before runtime implementation. Ship static HTML, CSS and browser JavaScript locally. Headless checks and browser features use the same application commands.

First build questionnaire types and the independent visibility checker. Add respondent forms, statuses and impact previews. Then implement semantic diffs, explicit migrations and frozen wave comparisons. Target 2,000 questions, 20,000 fictional respondents and 500,000 response cells; visibility for one response should update below 500 ms and one comparison below 20 seconds. Optional growth includes coordinated multi-form modules and reviewed cross-study question mappings with explicit comparability decisions.

The resource budget is at most 1 GiB process memory and two background workers. Limits produce a clear incomplete or failure result. These are targets. Capture actual machine, interpreter, workload, seed, five measured runs, median, slowest run and peak RSS after implementation.

## Shared correctness requirements

Keep stable identities independent of display names and order. Use UTC integer milliseconds for stored audit instants and decimal strings for integers outside exact JavaScript range. Record command receipts with domain changes and audit, resolve duplicate command IDs by canonical payload and reject stale revisions. Preview input batches before atomic selection. Pin published output to input and rule revisions. Keep missing, invalid and unresolved evidence distinct. Store backups with verified referenced files.

Use fabricated adult respondent aliases and household-free examples. No real addresses, children’s, health or other sensitive survey data belongs in a public fixture.
