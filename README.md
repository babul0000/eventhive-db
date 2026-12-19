# EventHive – Event & Ticket Booking Database

## About the Project

EventHive is a simple event and ticket booking database project using PostgreSQL. The main purpose of this project is to manage users, events, and ticket bookings.

## Database Tables

I created three tables for this project:

- **users:** Contains user information such as name, email, password, and role.
- **events:** Contains event details such as title, category, date, location, seats, and price.
- **bookings:** Contains booking details such as attendee, event, number of tickets, total price, and booking status.

## Table Relationships

- One user can organize multiple events.
- One user can make multiple bookings.
- One event can have multiple bookings.
- The bookings table connects users and events.

## Technologies Used

- PostgreSQL
- SQL
- Beekeeper Studio
- dbdiagram.io

## ERD Diagram

[View EventHive ERD](https://dbdiagram.io/d/EventHive-ERD-6b257247a0e1079a3a97127e)

## SQL Queries

This project includes four queries:

1. Show booking history with attendee and event details.
2. Find events that have no booking history.
3. Find available tech events based on category, date, and available seats.
4. Calculate confirmed bookings, tickets sold, and total revenue for events with more than two confirmed bookings.

## Repository

[GitHub Repository](https://github.com/babul0000/eventhive-db)

## Viva Video

Video Link: To be added.
