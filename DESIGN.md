# Design Document

By Vaughn Cobb

Video overview: <URL HERE>

## Scope

In this section you should answer the following questions:

* What is the purpose of your database?
This database is meant to model the operations of an airport. This includes keeping track of aircraft, flight plans,
and passenger.

* Which people, places, things, etc. are you including in the scope of your database?
I have included airlines, aircrafts flown by those airlines, flight plans, and passengers.

* Which people, places, things, etc. are *outside* the scope of your database?
With regards to normal airport operations, this database does not account for food and beverage operations on flights or
ground crew needed to help the flights run.

## Functional Requirements

In this section you should answer the following questions:

* What should a user be able to do with your database?
A user should be able to search basic info about a flight or passenger who is traveling through the airport.

* What's beyond the scope of what a user should be able to do with your database?
This database does not account for things such as flights with multiple flight numbers (i.e. a flight operated by Delta,
that also acts as a flight for Air France, KLM, Aeromexico, etc.) or specifying how many of which fare classes are available
on each flight.

## Representation

### Entities

In this section you should answer the following questions:

* Which entities will you choose to represent in your database?
* What attributes will those entities have?
* Why did you choose the types you did?
* Why did you choose the constraints you did?

### Relationships

In this section you should include your entity relationship diagram and describe the relationships between the entities in your database.

![ER Diagram](FILENAME)

## Optimizations

In this section you should answer the following questions:

* Which optimizations (e.g., indexes, views) did you create? Why?
I chose to make an index thats shows all of the information for a flight that is commonly found on a departures board. This information is
commonly and frequestion accessed by both passengers and workers and it is essential for basic operation of an airport. I also created a
view that displays flight routes.

## Limitations

In this section you should answer the following questions:

* What are the limitations of your design?
My design is limited by the suggested departure and arrival times. It does not take into account that flights require time to taxi from
the gate to the runway. So, the departure time is ambiguous: does it refer to when it leaves the gate or when it leaves the ground? The
arrival time is similarly ambiguous.

* What might your database not be able to represent very well?
My design assumes optimal function of an airport. The only variation covered by my database is a trigger that will update the status of a
flight when the time is manually changed. If anything out of the ordinary happens, there is probably not a way to account for that in the
current iteration of the database.
