BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "rule_timer_model" ADD COLUMN "interval" bigint;
ALTER TABLE "rule_timer_model" ADD COLUMN "frequency" bigint;
ALTER TABLE "rule_timer_model" ADD COLUMN "mode" bigint;

--
-- MIGRATION VERSION FOR synclinkiotapp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('synclinkiotapp', '20260221144031021', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260221144031021', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20251208110333922-v3-0-0', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20251208110333922-v3-0-0', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20260109031533194', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260109031533194', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20251208110412389-v3-0-0', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20251208110412389-v3-0-0', "timestamp" = now();


COMMIT;
