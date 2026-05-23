-- In this SQL file, write (and comment!) the typical SQL queries users will run on your database

-- Displays the information of every flight for Delta Air Lines
SELECT * FROM "flight"
WHERE "airline_id" =
    SELECT * FROM "airline"
    WHERE "name" = "Delta";

-- Used to look up the passport information of a passenger
SELECT * FROM "passeger"
WHERE "identification_type_id" = (
    SELECT * FROM "identification_type"
    WHERE "type_name" = "passport"
);

-- Used to input the information of any new passenger
-- In this case, the passenger is John Smith
INSERT INTO "passenger" ("first_name", "last_name", "identification_type_id")
VALUES ('John', 'Smith', '2');

-- Used to update the status of a flight when the time is updated
-- Completed via trigger
UPDATE "flight"
SET "departure_datetime" = '2026-01-30 10:30:00';

-- Used to remove defunct airlines
DELETE FROM "airline"
WHERE "name" = 'Northwest Airlines';

