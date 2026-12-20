# Event Booking System (EventHive) – SQL Queries

## Project Overview

The Event Booking System is a database-based project designed to manage events, users, and ticket bookings. This project uses SQL queries to retrieve booking information, identify events without booking records, find available technology events, and calculate ticket sales and revenue.

The main goal of this project is to demonstrate the practical use of SQL queries, including JOIN, WHERE, NOT EXISTS, GROUP BY, HAVING, COUNT(), and SUM().

## Objectives

- Retrieve complete booking history with user and event information.
- Find events that have no booking records.
- Display published technology events with available seats.
- Calculate confirmed bookings, total tickets sold, and revenue for each event.
- Practice SQL operations for retrieving and analyzing relational database information.

## Entity Relationship Diagram (ERD)

You can view the database ERD diagram here:

- **ERD Diagram:** [View EventHive ERD Diagram](https://drive.google.com/file/d/1t4YxNvDScvdgW-cJWPiGCYJ3Wa4rSWzh/view?usp=sharing)

## Viva Video Explanations

| Question | Topic | Video Link |
|---|---|---|
| Question 1 | Primary Keys | [Watch Video 1](https://drive.google.com/file/d/1XDx7Kk1Gm9yUn2U2dwelWJ3R7sHrANd_/view?usp=sharing) |
| Question 2 | Foreign Keys | [Watch Video 2](https://drive.google.com/file/d/11308d3TqL1ZQfs2MuEXDbj54lQENk0uV/view?usp=sharing) |
| Question 3 | WHERE vs HAVING | [Watch Video 3](https://drive.google.com/file/d/1z5d9MGaWIi8OgdsJpG4SO-1cQXVqRrHZ/view?usp=sharing) |
| Question 4 | INNER JOIN vs LEFT JOIN | [Watch Video 4](https://drive.google.com/file/d/1Xc_M4kk2amE1G1g3a06qE30Z-dtb90H-/view?usp=sharing) |

## Database Tables

This project uses three main tables:

### 1. Users

Stores information about registered users.

| Column | Description |
|---|---|
| id | Unique user ID |
| full_name | Full name of the user |

### 2. Events

Stores information about available events.

| Column | Description |
|---|---|
| id | Unique event ID |
| title | Event title |
| category | Event category |
| event_date | Event date |
| ticket_price | Price of each ticket |
| available_seats | Number of available seats |
| status | Event publication status |

### 3. Bookings

Stores information about user ticket bookings.

| Column | Description |
|---|---|
| id | Unique booking ID |
| user_id | Reference to the user |
| event_id | Reference to the event |
| quantity | Number of tickets booked |
| total_amount | Total booking amount |
| status | Booking status |
| booked_at | Booking date and time |

## SQL Queries

### Query 1: Booking History

**Objective:** Retrieve the complete booking history with user details and event information, including cancelled bookings.

**SQL Concepts Used:**
- INNER JOIN
- ORDER BY
- Table Aliases

**SQL Query:**

```sql
SELECT
    b.id AS booking_id,
    u.full_name AS user_name,
    e.title AS event_title,
    b.quantity AS tickets_booked,
    b.total_amount,
    b.status AS booking_status,
    b.booked_at
FROM bookings b
INNER JOIN users u ON b.user_id = u.id
INNER JOIN events e ON b.event_id = e.id
ORDER BY b.booked_at DESC, b.id DESC;
