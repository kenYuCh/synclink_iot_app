BEGIN;

--
-- ACTION DROP TABLE
--
DROP TABLE "data_feature" CASCADE;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "data_feature" (
    "id" bigserial PRIMARY KEY,
    "time" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deviceId" text DEFAULT ''::text,
    "featureValue" json NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "data_point_time_idx" ON "data_feature" USING btree ("time");


--
-- MIGRATION VERSION FOR synclinkiotapp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('synclinkiotapp', '20260218051526173', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260218051526173', "timestamp" = now();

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
