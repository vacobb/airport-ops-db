-- In this SQL file, write (and comment!) the schema of your database, including the CREATE TABLE, CREATE INDEX, CREATE VIEW, etc. statements that compose it

-- Tracks the aircrafts owned and flown by the airlines.
CREATE TABLE "aircraft" (
    "id" INTEGER,
    "model" TEXT,
    "manufacturer" TEXT,
    "capacity" INTEGER,
    PRIMARY KEY("id")
);

-- Tracks available fare classes
CREATE TABLE "aircraft_fare_class" (
    "id" INTEGER,
    "aircraft_id" INTEGER,
    "fare_class_id" INTEGER,
    PRIMARY KEY("id"),
    FOREIGN KEY("aircraft_id") REFERENCES "aircraft"("id"),
    FOREIGN KEY("fare_class_id") REFERENCES "fare_class"("id")
);

-- Tracks the airlines flown through this airport.
CREATE TABLE "airline" (
    "id" INTEGER,
    "name" TEXT,
    "country" TEXT,
    PRIMARY KEY("id")
);

-- Tracks departure/destination airports for flights
CREATE TABLE "airport" (
    "id" INTEGER,
    "airport_code" TEXT,
    "name" TEXT,
    "city" TEXT,
    "country" TEXT,
    PRIMARY KEY("id")
);

CREATE TABLE "fare_class" (
    "id" INTEGER,
    "fare_class" TEXT,
    PRIMARY KEY("id")
);

-- Tracks all flights through this airport
CREATE TABLE "flight" (
    "id" INTEGER,
    "airline_id" INTEGER,
    "origin_airport_id" INTEGER,
    "destination_airport_id" INTEGER,
    "departure_datetime" DATETIME,
    "arrival_datetime" DATETIME,
    "flight_number" INTEGER,
    "status" NOT NULL DEFAULT 'on time' CHECK (status IN ('on time', 'delayed', 'cancelled')),
    "aircraft_id" INTEGER,
    PRIMARY KEY("id"),
    FOREIGN KEY("airline_id") REFERENCES "airline"("id"),
    FOREIGN KEY("origin_airport_id") REFERENCES "airport"("id"),
    FOREIGN KEY("destination_airport_id") REFERENCES "airport"("id"),
    FOREIGN KEY("aircraft_id") REFERENCES "aircraft"("id")
);

-- Tracks identification types used by passengers
CREATE TABLE "identification_type" (
    "id" INTEGER,
    "type_name" TEXT,
    "issuer" TEXT,
    "number" TEXT,
    "issue_date" DATE,
    "expiration_date" DATE,
    PRIMARY KEY("id")
);

-- Tracks which passengers are on which flights
CREATE TABLE "manifest" (
    "id" INTEGER,
    "flight_id" INTEGER,
    "passenger_id" INTEGER,
    "seat_number" TEXT,
    PRIMARY KEY("id"),
    FOREIGN KEY("flight_id") REFERENCES "flight"("id"),
    FOREIGN KEY("passenger_id") REFERENCES "passenger"("id")
);

-- Tracks passengers flying through the airport
CREATE TABLE "passenger" (
    "id" INTEGER,
    "first_name" TEXT,
    "last_name" TEXT,
    "identification_type_id" INTEGER,
    PRIMARY KEY("id"),
    FOREIGN KEY("identification_type_id") REFERENCES "identification_type"("id")
);

-- Tracks tickets sold
CREATE TABLE "ticket" (
    "id" INTEGER,
    "flight_id" INTEGER,
    "passenger_id" INTEGER,
    PRIMARY KEY("id"),
    FOREIGN KEY("flight_id") REFERENCES "flight"("id"),
    FOREIGN KEY("passenger_id") REFERENCES "passenger"("id")
);

-- An index that shows the times and status of flights
CREATE INDEX "flight_index" ON "flight" ("flight_number", "departure_datetime", "arrival_datetime", "status");

-- A view to show flight routes
CREATE VIEW "flight_route" AS
SELECT "f"."flight_number", "oa"."airport_code" AS "origin_airport", "da"."airport_code" AS "destination_airport" FROM "flight" AS "f"
JOIN "airport" AS "oa" ON "f"."origin_airport_id" = "oa"."id"
JOIN "airport" AS "da" ON "f"."destination_airport_id" = "da"."id";

-- A trigger that updated the status when the departure time of a flight changes
CREATE TRIGGER "mark_flight_delayed"
AFTER UPDATE OF "departure_datetime" ON "flight"
FOR EACH ROW
WHEN NEW."departure_datetime" > OLD."departure_datetime"
     AND NEW."status" = 'on time'
BEGIN
    UPDATE "flight"
    SET "status" = 'delayed'
    WHERE "id" = NEW."id";
END;
