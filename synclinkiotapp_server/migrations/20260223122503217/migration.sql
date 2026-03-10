BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "device" DROP CONSTRAINT "device_fk_2";
ALTER TABLE "device" DROP CONSTRAINT "device_fk_3";
ALTER TABLE "device" DROP CONSTRAINT "device_fk_4";
ALTER TABLE "device" DROP COLUMN "group";
ALTER TABLE "device" DROP COLUMN "area";
ALTER TABLE "device" DROP COLUMN "product";
ALTER TABLE "device" ADD COLUMN "groupId" bigint;
ALTER TABLE "device" ADD COLUMN "areaId" bigint;
ALTER TABLE "device" ADD COLUMN "productId" bigint;
--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "device"
    ADD CONSTRAINT "device_fk_2"
    FOREIGN KEY("groupId")
    REFERENCES "group"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "device"
    ADD CONSTRAINT "device_fk_3"
    FOREIGN KEY("areaId")
    REFERENCES "area"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "device"
    ADD CONSTRAINT "device_fk_4"
    FOREIGN KEY("productId")
    REFERENCES "product"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- MIGRATION VERSION FOR synclinkiotapp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('synclinkiotapp', '20260223122503217', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260223122503217', "timestamp" = now();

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
