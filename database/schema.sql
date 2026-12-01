-- Proposed SQLite relational structure, schema version 1.
PRAGMA foreign_keys = ON;

CREATE TABLE command_receipt (
  workspace_id TEXT NOT NULL, command_id TEXT NOT NULL, actor_id TEXT NOT NULL,
  payload_sha256 TEXT NOT NULL, result_json TEXT NOT NULL, revision INTEGER NOT NULL,
  PRIMARY KEY (workspace_id, command_id)
);
CREATE TABLE audit_event (
  sequence INTEGER PRIMARY KEY, workspace_id TEXT NOT NULL, command_id TEXT NOT NULL,
  occurred_utc_ms INTEGER NOT NULL, kind TEXT NOT NULL, subject_id TEXT NOT NULL,
  details_json TEXT NOT NULL,
  FOREIGN KEY (workspace_id, command_id) REFERENCES command_receipt(workspace_id, command_id)
);
CREATE TABLE publication (
  publication_id TEXT PRIMARY KEY, input_revision_id TEXT NOT NULL,
  payload_json TEXT NOT NULL, payload_sha256 TEXT NOT NULL,
  manifest_sha256 TEXT, export_status TEXT NOT NULL
    CHECK (export_status IN ('PENDING','READY','FAILED'))
);
CREATE TABLE job (
  job_id TEXT PRIMARY KEY, input_revision_id TEXT NOT NULL, kind TEXT NOT NULL,
  status TEXT NOT NULL CHECK (status IN ('QUEUED','RUNNING','CANCELLED','FAILED','VALIDATED','SELECTED')),
  progress INTEGER NOT NULL CHECK (progress BETWEEN 0 AND 100), result_id TEXT
);

CREATE TABLE questionnaire_package (
  package_id TEXT PRIMARY KEY, questionnaire_id TEXT NOT NULL, revision INTEGER NOT NULL,
  digest TEXT NOT NULL, definition_json TEXT NOT NULL, UNIQUE (questionnaire_id, revision)
);
CREATE TABLE question_revision (
  package_id TEXT NOT NULL REFERENCES questionnaire_package(package_id), question_id TEXT NOT NULL,
  display_order INTEGER NOT NULL, semantic_digest TEXT NOT NULL, definition_json TEXT NOT NULL,
  PRIMARY KEY (package_id, question_id), UNIQUE (package_id, display_order)
);
CREATE TABLE wave (
  wave_id TEXT PRIMARY KEY, package_id TEXT NOT NULL REFERENCES questionnaire_package(package_id),
  predecessor_id TEXT REFERENCES wave(wave_id), revision INTEGER NOT NULL,
  state TEXT NOT NULL CHECK (state IN ('OPEN','REVIEWED','FROZEN')),
  UNIQUE (wave_id, package_id)
);
CREATE TABLE response_revision (
  response_revision_id TEXT PRIMARY KEY, wave_id TEXT NOT NULL, package_id TEXT NOT NULL,
  respondent_alias TEXT NOT NULL, predecessor_id TEXT REFERENCES response_revision(response_revision_id),
  revision INTEGER NOT NULL, UNIQUE (wave_id, respondent_alias, revision),
  UNIQUE (response_revision_id, package_id),
  FOREIGN KEY (wave_id, package_id) REFERENCES wave(wave_id, package_id)
);
CREATE TABLE answer_cell (
  response_revision_id TEXT NOT NULL, package_id TEXT NOT NULL, question_id TEXT NOT NULL,
  row_key TEXT NOT NULL DEFAULT '',
  status TEXT NOT NULL CHECK (status IN ('ANSWERED','NOT_ASKED','DECLINED','UNKNOWN','INVALID')),
  value_json TEXT, activation TEXT NOT NULL CHECK (activation IN ('TRUE','FALSE','UNKNOWN')),
  PRIMARY KEY (response_revision_id, question_id, row_key),
  CHECK ((status = 'ANSWERED') = (value_json IS NOT NULL)),
  FOREIGN KEY (response_revision_id, package_id) REFERENCES response_revision(response_revision_id, package_id),
  FOREIGN KEY (package_id, question_id) REFERENCES question_revision(package_id, question_id)
);
CREATE TABLE wave_snapshot (
  snapshot_id TEXT PRIMARY KEY, wave_id TEXT NOT NULL REFERENCES wave(wave_id),
  predecessor_id TEXT REFERENCES wave_snapshot(snapshot_id), digest TEXT NOT NULL
);
CREATE TABLE frozen_response (
  snapshot_id TEXT NOT NULL REFERENCES wave_snapshot(snapshot_id), respondent_alias TEXT NOT NULL,
  response_revision_id TEXT NOT NULL REFERENCES response_revision(response_revision_id),
  PRIMARY KEY (snapshot_id, respondent_alias)
);
CREATE TABLE migration_revision (
  migration_id TEXT PRIMARY KEY, source_package_id TEXT NOT NULL REFERENCES questionnaire_package(package_id),
  target_package_id TEXT NOT NULL REFERENCES questionnaire_package(package_id),
  reviewer_id TEXT NOT NULL, rules_json TEXT NOT NULL, digest TEXT NOT NULL
);
CREATE TABLE comparison_report (
  comparison_id TEXT PRIMARY KEY, source_snapshot_id TEXT NOT NULL REFERENCES wave_snapshot(snapshot_id),
  target_snapshot_id TEXT NOT NULL REFERENCES wave_snapshot(snapshot_id),
  migration_id TEXT REFERENCES migration_revision(migration_id), report_json TEXT NOT NULL, digest TEXT NOT NULL
);

PRAGMA user_version = 1;
