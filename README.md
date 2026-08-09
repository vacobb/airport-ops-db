# Airport Operations Database

## Overview

The Airport Operations Database is a relational database designed to manage and track information related to airline operations at an airport. The system stores information about airlines, aircraft, airports, flights, passengers, tickets, and passenger manifests. It provides a centralized structure for managing flight schedules, passenger records, and aircraft assignments.

This project was developed using SQL and demonstrates the use of database design concepts including:

* Relational database modeling
* Primary and foreign key relationships
* Indexes for query optimization
* Views for simplified reporting
* Triggers for automated updates
* Common CRUD (Create, Read, Update, Delete) operations

---

## Database Features

### Airline Management

Stores information about airlines operating through the airport, including:

* Airline name
* Country of origin

### Aircraft Management

Tracks aircraft used by airlines, including:

* Aircraft model
* Manufacturer
* Passenger capacity
* Available fare classes

### Airport Management

Maintains information about airports used as origins and destinations for flights, including:

* Airport code
* Airport name
* City
* Country

### Flight Management

Stores flight-related information such as:

* Airline assignment
* Origin and destination airports
* Flight number
* Departure and arrival times
* Aircraft assignment
* Flight status

Flight statuses include:

* On Time
* Delayed
* Cancelled

### Passenger Management

Tracks passenger information and identification records.

Passenger records include:

* First name
* Last name
* Identification type

Identification records include:

* Document type
* Issuing authority
* Document number
* Issue date
* Expiration date

### Ticketing System

Tracks ticket purchases and links passengers to specific flights.

### Passenger Manifest

Maintains seating assignments and passenger lists for each flight.

---

## Database Schema

### Main Tables

| Table               | Purpose                                 |
| ------------------- | --------------------------------------- |
| aircraft            | Stores aircraft information             |
| aircraft_fare_class | Associates aircraft with fare classes   |
| airline             | Stores airline information              |
| airport             | Stores airport information              |
| fare_class          | Stores available fare classes           |
| flight              | Stores flight schedules and status      |
| identification_type | Stores passenger identification records |
| passenger           | Stores passenger information            |
| manifest            | Stores passenger flight assignments     |
| ticket              | Stores ticket purchases                 |

---

## Relationships

### Airline → Flight

One airline may operate many flights.

### Airport → Flight

Each flight has:

* One origin airport
* One destination airport

An airport may be associated with many flights.

### Aircraft → Flight

One aircraft may be assigned to multiple flights over time.

### Passenger → Ticket

A passenger may hold multiple tickets.

### Passenger → Manifest

A passenger may appear on multiple flight manifests.

### Flight → Manifest

A flight may contain many passengers.

---

## Indexes

### flight_index

The database includes an index on the `flight` table:

```sql
CREATE INDEX flight_index
ON flight (
    flight_number,
    departure_datetime,
    arrival_datetime,
    status
);
```

This index improves the performance of common flight lookup operations.

---

## Views

### flight_route

The `flight_route` view provides a simplified display of flight routes by joining flight information with origin and destination airport records.

Example output:

| Flight Number | Origin Airport | Destination Airport |
| ------------- | -------------- | ------------------- |
| 1234          | ATL            | LAX                 |
| 5678          | JFK            | DFW                 |

---

## Triggers

### mark_flight_delayed

A trigger automatically updates a flight's status to **Delayed** whenever the departure time is moved later than its previous scheduled departure time.

This helps maintain data consistency without requiring manual status updates.

---

## Example Queries

### Find Flights for a Specific Airline

```sql
SELECT *
FROM flight
WHERE airline_id = ?;
```

### Look Up Passenger Identification Information

```sql
SELECT *
FROM passenger
WHERE identification_type_id = ?;
```

### Add a New Passenger

```sql
INSERT INTO passenger (
    first_name,
    last_name,
    identification_type_id
)
VALUES (
    'John',
    'Smith',
    2
);
```

### Update a Flight Departure Time

```sql
UPDATE flight
SET departure_datetime =
    '2026-01-30 10:30:00';
```

### Remove an Airline

```sql
DELETE FROM airline
WHERE name =
    'Northwest Airlines';
```

---

## Sample Use Cases

This database could be used by:

* Airport operations personnel
* Airline scheduling departments
* Gate agents
* Customer service representatives
* Airport management systems

Typical tasks include:

* Tracking flight schedules
* Managing passenger records
* Viewing flight routes
* Maintaining aircraft information
* Creating passenger manifests
* Recording ticket sales

---

## Future Enhancements

Potential improvements include:

* Employee management tables
* Gate assignment tracking
* Baggage handling records
* Real-time flight tracking
* Loyalty program management
* Online reservation integration
* Payment processing records
* Flight delay reporting dashboards

---

## Technologies Used

* SQL
* Relational Database Design
* Indexes
* Views
* Triggers
* Foreign Key Constraints

---

## Author

Vaughn Cobb

Columbus State Community College

Computer Science – Software Development

Created for CS50 SQL - HarvardX Online
