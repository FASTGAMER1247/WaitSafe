BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "alert_event" (
    "id" bigserial PRIMARY KEY,
    "journeyId" bigint NOT NULL,
    "type" text NOT NULL,
    "deadlineKey" text NOT NULL,
    "lat" double precision,
    "lng" double precision,
    "sentAt" timestamp without time zone NOT NULL,
    "status" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "alert_event_idempotency_idx" ON "alert_event" USING btree ("journeyId", "type", "deadlineKey");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "check_in" (
    "id" bigserial PRIMARY KEY,
    "journeyId" bigint NOT NULL,
    "deadlineAt" timestamp without time zone NOT NULL,
    "confirmedAt" timestamp without time zone,
    "status" text NOT NULL
);

-- Indexes
CREATE INDEX "check_in_journey_deadline_idx" ON "check_in" USING btree ("journeyId", "deadlineAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "journey" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "destination" text NOT NULL,
    "state" text NOT NULL,
    "etaAt" timestamp without time zone NOT NULL,
    "checkInIntervalSeconds" bigint NOT NULL,
    "gracePeriodSeconds" bigint NOT NULL,
    "nextDeadlineAt" timestamp without time zone,
    "demoMode" boolean NOT NULL,
    "startedAt" timestamp without time zone,
    "endedAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "journey_user_state_idx" ON "journey" USING btree ("userId", "state");
CREATE INDEX "journey_state_deadline_idx" ON "journey" USING btree ("state", "nextDeadlineAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "journey_contact" (
    "id" bigserial PRIMARY KEY,
    "journeyId" bigint NOT NULL,
    "contactId" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "journey_contact_unique_idx" ON "journey_contact" USING btree ("journeyId", "contactId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "location_ping" (
    "id" bigserial PRIMARY KEY,
    "journeyId" bigint NOT NULL,
    "lat" double precision NOT NULL,
    "lng" double precision NOT NULL,
    "accuracyMeters" double precision,
    "recordedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "location_ping_journey_time_idx" ON "location_ping" USING btree ("journeyId", "recordedAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "trusted_contact" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "name" text NOT NULL,
    "email" text NOT NULL,
    "phone" text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "trusted_contact_user_idx" ON "trusted_contact" USING btree ("userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "waitsafe_user" (
    "id" bigserial PRIMARY KEY,
    "authUserId" text NOT NULL,
    "name" text NOT NULL,
    "email" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "waitsafe_user_auth_idx" ON "waitsafe_user" USING btree ("authUserId");


--
-- MIGRATION VERSION FOR waitsafe
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('waitsafe', '20261218164945404', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261218164945404', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
