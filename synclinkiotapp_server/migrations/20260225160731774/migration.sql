BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "device_feature_name" ADD COLUMN "min" double precision DEFAULT 0;
ALTER TABLE "device_feature_name" ADD COLUMN "max" double precision DEFAULT 1000;

--
-- MIGRATION VERSION FOR synclinkiotapp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('synclinkiotapp', '20260225160731774', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260225160731774', "timestamp" = now();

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
