CREATE TABLE IF NOT EXISTS "migrations"(
  "id" integer primary key autoincrement not null,
  "migration" varchar not null,
  "batch" integer not null
);
CREATE TABLE IF NOT EXISTS "users"(
  "id" varchar not null,
  "name" varchar not null,
  "user_slug" varchar not null,
  "email" varchar not null,
  "email_verified_at" datetime,
  "password" varchar,
  "location" varchar,
  "force_password_change" tinyint(1) not null default '0',
  "disable_account" tinyint(1) not null default '0',
  "locale" varchar not null default 'en',
  "last_login_at" datetime,
  "last_login_ip" varchar,
  "password_changed_at" datetime,
  "password_expiry_at" datetime,
  "remember_token" varchar,
  "deleted_at" datetime,
  "created_at" datetime,
  "updated_at" datetime,
  "two_factor_secret" text,
  "two_factor_recovery_codes" text,
  primary key("id")
);
CREATE UNIQUE INDEX "users_user_slug_unique" on "users"("user_slug");
CREATE UNIQUE INDEX "users_email_unique" on "users"("email");
CREATE TABLE IF NOT EXISTS "password_reset_tokens"(
  "email" varchar not null,
  "token" varchar not null,
  "created_at" datetime,
  primary key("email")
);
CREATE TABLE IF NOT EXISTS "failed_jobs"(
  "id" integer primary key autoincrement not null,
  "uuid" varchar not null,
  "connection" text not null,
  "queue" text not null,
  "payload" text not null,
  "exception" text not null,
  "failed_at" datetime not null default CURRENT_TIMESTAMP
);
CREATE UNIQUE INDEX "failed_jobs_uuid_unique" on "failed_jobs"("uuid");
CREATE TABLE IF NOT EXISTS "personal_access_tokens"(
  "id" integer primary key autoincrement not null,
  "tokenable_type" varchar not null,
  "tokenable_id" integer not null,
  "name" varchar not null,
  "token" varchar not null,
  "abilities" text,
  "last_used_at" datetime,
  "expires_at" datetime,
  "created_at" datetime,
  "updated_at" datetime
);
CREATE INDEX "personal_access_tokens_tokenable_type_tokenable_id_index" on "personal_access_tokens"(
  "tokenable_type",
  "tokenable_id"
);
CREATE UNIQUE INDEX "personal_access_tokens_token_unique" on "personal_access_tokens"(
  "token"
);
CREATE TABLE IF NOT EXISTS "permissions"(
  "id" integer primary key autoincrement not null,
  "name" varchar not null,
  "guard_name" varchar not null,
  "description" varchar,
  "created_at" datetime,
  "updated_at" datetime
);
CREATE UNIQUE INDEX "permissions_name_guard_name_unique" on "permissions"(
  "name",
  "guard_name"
);
CREATE TABLE IF NOT EXISTS "roles"(
  "id" integer primary key autoincrement not null,
  "name" varchar not null,
  "guard_name" varchar not null,
  "description" varchar,
  "created_at" datetime,
  "updated_at" datetime
);
CREATE UNIQUE INDEX "roles_name_guard_name_unique" on "roles"(
  "name",
  "guard_name"
);
CREATE TABLE IF NOT EXISTS "model_has_permissions"(
  "permission_id" integer not null,
  "model_type" varchar not null,
  "model_id" varchar not null,
  foreign key("permission_id") references "permissions"("id") on delete cascade,
  primary key("permission_id", "model_id", "model_type")
);
CREATE INDEX "model_has_permissions_model_id_model_type_index" on "model_has_permissions"(
  "model_id",
  "model_type"
);
CREATE TABLE IF NOT EXISTS "model_has_roles"(
  "role_id" integer not null,
  "model_type" varchar not null,
  "model_id" varchar not null,
  foreign key("role_id") references "roles"("id") on delete cascade,
  primary key("role_id", "model_id", "model_type")
);
CREATE INDEX "model_has_roles_model_id_model_type_index" on "model_has_roles"(
  "model_id",
  "model_type"
);
CREATE TABLE IF NOT EXISTS "role_has_permissions"(
  "permission_id" integer not null,
  "role_id" integer not null,
  foreign key("permission_id") references "permissions"("id") on delete cascade,
  foreign key("role_id") references "roles"("id") on delete cascade,
  primary key("permission_id", "role_id")
);
CREATE TABLE IF NOT EXISTS "audits"(
  "id" integer primary key autoincrement not null,
  "user_type" varchar,
  "user_id" varchar,
  "event" varchar not null,
  "auditable_id" varchar,
  "auditable_type" varchar not null,
  "old_values" text,
  "new_values" text,
  "url" text,
  "ip_address" varchar,
  "user_agent" varchar,
  "tags" varchar,
  "created_at" datetime,
  "updated_at" datetime,
  "deleted_at" datetime
);
CREATE INDEX "audits_user_id_user_type_index" on "audits"(
  "user_id",
  "user_type"
);
CREATE TABLE IF NOT EXISTS "personalisations"(
  "id" varchar not null,
  "app_name" varchar,
  "app_logo" varchar,
  "app_logo_dark" varchar,
  "favicon" varchar,
  "copyright_text" varchar,
  "created_at" datetime,
  "updated_at" datetime,
  primary key("id")
);
CREATE TABLE IF NOT EXISTS "settings"(
  "id" varchar not null,
  "password_expiry" tinyint(1) not null default '0',
  "passwordless_login" tinyint(1) not null default '0',
  "two_factor_authentication" tinyint(1) not null default '0',
  "created_at" datetime,
  "updated_at" datetime,
  primary key("id")
);
CREATE TABLE IF NOT EXISTS "login_history"(
  "id" integer primary key autoincrement not null,
  "user_type" varchar not null,
  "user_id" varchar not null,
  "ip_address" varchar,
  "user_agent" text,
  "login_successful" tinyint(1) not null default '0',
  "login_at" datetime not null,
  "logout_at" datetime,
  "created_at" datetime,
  "updated_at" datetime
);
CREATE INDEX "login_history_user_type_user_id_index" on "login_history"(
  "user_type",
  "user_id"
);
CREATE TABLE IF NOT EXISTS "sessions"(
  "id" varchar not null,
  "user_id" varchar,
  "ip_address" varchar,
  "user_agent" text,
  "payload" text not null,
  "last_activity" integer not null,
  primary key("id")
);
CREATE INDEX "sessions_user_id_index" on "sessions"("user_id");
CREATE INDEX "sessions_last_activity_index" on "sessions"("last_activity");
CREATE TABLE IF NOT EXISTS "financial_metrics"(
  "id" varchar not null,
  "date" date not null,
  "category" varchar not null,
  "amount" numeric not null,
  "type" varchar,
  "description" varchar,
  "created_at" datetime,
  "updated_at" datetime,
  primary key("id")
);
CREATE TABLE IF NOT EXISTS "health_check_result_history_items"(
  "id" integer primary key autoincrement not null,
  "check_name" varchar not null,
  "check_label" varchar not null,
  "status" varchar not null,
  "notification_message" text,
  "short_summary" varchar,
  "meta" text not null,
  "ended_at" datetime not null,
  "batch" varchar not null,
  "created_at" datetime,
  "updated_at" datetime
);
CREATE INDEX "health_check_result_history_items_created_at_index" on "health_check_result_history_items"(
  "created_at"
);
CREATE INDEX "health_check_result_history_items_batch_index" on "health_check_result_history_items"(
  "batch"
);
CREATE TABLE IF NOT EXISTS "system_notices"(
  "id" varchar not null,
  "title" varchar not null,
  "content" text not null,
  "is_active" tinyint(1) not null default '1',
  "is_dismissible" tinyint(1) not null default '0',
  "type" varchar not null default 'info',
  "visible_from" datetime,
  "expires_at" datetime,
  "created_by" varchar not null,
  "created_at" datetime,
  "updated_at" datetime,
  foreign key("created_by") references "users"("id"),
  primary key("id")
);
CREATE TABLE IF NOT EXISTS "cache"(
  "key" varchar not null,
  "value" text not null,
  "expiration" integer not null,
  primary key("key")
);
CREATE TABLE IF NOT EXISTS "cache_locks"(
  "key" varchar not null,
  "owner" varchar not null,
  "expiration" integer not null,
  primary key("key")
);

INSERT INTO migrations VALUES(1,'2014_10_12_000000_create_users_table',1);
INSERT INTO migrations VALUES(2,'2014_10_12_100000_create_password_reset_tokens_table',1);
INSERT INTO migrations VALUES(3,'2014_10_12_200000_add_two_factor_columns_to_users_table',1);
INSERT INTO migrations VALUES(4,'2019_08_19_000000_create_failed_jobs_table',1);
INSERT INTO migrations VALUES(5,'2019_12_14_000001_create_personal_access_tokens_table',1);
INSERT INTO migrations VALUES(6,'2024_10_22_135648_create_permission_tables',1);
INSERT INTO migrations VALUES(7,'2024_10_24_123202_create_audits_table',1);
INSERT INTO migrations VALUES(8,'2025_02_02_183354_create_personalisations_table',1);
INSERT INTO migrations VALUES(9,'2025_02_02_205811_create_settings_table',1);
INSERT INTO migrations VALUES(10,'2025_02_24_161810_create_login_history_table',1);
INSERT INTO migrations VALUES(11,'2025_04_26_181756_create_sessions_table',1);
INSERT INTO migrations VALUES(12,'2025_06_16_075701_create_financial_metrics_table',1);
INSERT INTO migrations VALUES(13,'2025_06_26_082925_create_health_tables',1);
INSERT INTO migrations VALUES(14,'2025_07_06_171547_create_system_notices_table',1);
INSERT INTO migrations VALUES(15,'2025_08_08_111131_create_cache_table',2);
