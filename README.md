# Event Booking System (EventHive) – SQL Queries

## Project Overview

EventHive is a PostgreSQL-based database project designed to manage events, registered users, and ticket bookings.

The system maintains information about users, available events, and their bookings. It also provides useful reports to identify booking history, events without bookings, available technology events, and ticket sales revenue.

This project demonstrates the practical use of relational database concepts and SQL operations, including:

- INNER JOIN
- NOT EXISTS
- WHERE
- AND
- ORDER BY
- GROUP BY
- HAVING
- COUNT()
- SUM()

The main objective is to design a simple relational database structure and use SQL queries to retrieve and analyze meaningful event booking information.

---

## Objectives

The primary objectives of this project are:

- Retrieve complete booking history with user and event information.
- Identify events that have never received any bookings.
- Find published technology events that still have available seats.
- Calculate confirmed bookings, total tickets sold, and total revenue for each event.
- Demonstrate relationships between users, events, and bookings.
- Practice SQL joins, filtering, existence checks, and aggregate functions.

---

## Database Design

EventHive uses three main relational database tables:

1. Users
2. Events
3. Bookings

The `bookings` table connects the `users` and `events` tables.

Each booking represents a user's ticket reservation for a particular event.

### 1. Users Table

The Users table stores information about registered users.

| Column | Description |
|---|---|
| id | Unique identifier of each user (Primary Key) |
| full_name | Full name of the registered user |

**Purpose:**

This table maintains user information and allows the system to identify which user created each booking.

### 2. Events Table

The Events table stores information about available events.

| Column | Description |
|---|---|
| id | Unique identifier of each event (Primary Key) |
| title | Name or title of the event |
| category | Category of the event, such as Tech, Business, or Entertainment |
| event_date | Scheduled date of the event |
| ticket_price | Price of an individual ticket |
| available_seats | Number of seats currently available |
| status | Publication status of the event, such as published or unpublished |

**Purpose:**

This table stores event information and provides the details required to manage event availability and ticket sales.

### 3. Bookings Table

The Bookings table stores ticket booking information.

| Column | Description |
|---|---|
| id | Unique identifier of each booking (Primary Key) |
| user_id | References the user who created the booking (Foreign Key) |
| event_id | References the booked event (Foreign Key) |
| quantity | Number of tickets booked |
| total_amount | Total amount associated with the booking |
| status | Current booking status, such as confirmed or cancelled |
| booked_at | Date and time when the booking was created |

**Purpose:**

This table connects users with events and records booking information, including ticket quantity, payment amount, booking status, and booking date.

---

## Table Relationships

The EventHive database contains the following relationships:

| Relationship | Type | Explanation |
|---|---|---|
| Users → Bookings | One-to-Many (1:N) | One user can create multiple bookings, but each booking belongs to one user. |
| Events → Bookings | One-to-Many (1:N) | One event can receive multiple bookings, but each booking belongs to one event. |
| Users ↔ Events | Many-to-Many (M:N) | A user can book multiple events, and an event can receive bookings from multiple users. The Bookings table connects them. |

### Primary Keys

A Primary Key uniquely identifies each record in a table.

EventHive uses:

- `users.id`
- `events.id`
- `bookings.id`

### Foreign Keys

Foreign Keys establish relationships between tables and maintain referential integrity.

EventHive uses:

- `bookings.user_id` references `users.id`.
- `bookings.event_id` references `events.id`.

These relationships allow booking records to be associated with the correct users and events.

---

## Entity Relationship Diagram (ERD)

The Entity Relationship Diagram illustrates the database structure and the relationships between Users, Events, and Bookings.

**ERD Diagram:** [View EventHive ERD Diagram](https://drive.google.com/file/d/1t4YxNvDScvdgW-cJWPiGCYJ3Wa4rSWzh/view?usp=sharing)

---

## SQL Queries and Explanations

The project contains four main SQL queries. Each query demonstrates a different SQL concept and solves a practical problem related to the EventHive system.

### Query 1: Booking History (INNER JOIN)

**Requirement:**

Retrieve the complete booking history with user names, event titles, ticket quantities, total amounts, booking statuses, and booking dates.

The result must include both confirmed and cancelled bookings.

**SQL Concepts Used:**

- INNER JOIN
- Table Aliases
- ORDER BY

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
```

**Explanation:**

The query retrieves booking information by joining three tables.

- `bookings b` is the main table containing ticket booking records.
- `INNER JOIN users u` connects each booking with its corresponding user using `user_id`.
- `INNER JOIN events e` connects each booking with its corresponding event using `event_id`.
- Selected columns display the booking ID, user name, event title, ticket quantity, total amount, booking status, and booking date.
- `ORDER BY b.booked_at DESC` displays the newest bookings first.
- `b.id DESC` provides a consistent secondary ordering when multiple bookings have the same timestamp.

Both confirmed and cancelled bookings are included because the query does not filter by booking status.

### Query 2: Events with No Booking History (NOT EXISTS)

**Requirement:**

Find all events that have never received any bookings.

Even if an event has only cancelled bookings, it should not appear in the result because it still has booking history.

**SQL Concepts Used:**

- NOT EXISTS
- Subquery
- WHERE
- ORDER BY

**SQL Query:**

```sql
SELECT
    e.id AS event_id,
    e.title AS event_title,
    e.category,
    e.event_date
FROM events e
WHERE NOT EXISTS (
    SELECT 1
    FROM bookings b
    WHERE b.event_id = e.id
)
ORDER BY e.event_date ASC, e.id ASC;
```

**Explanation:**

This query identifies events that do not have any related booking records.

- The outer query retrieves event information from the `events` table.
- The subquery searches the `bookings` table for records belonging to the current event.
- `b.event_id = e.id` checks whether a booking exists for that event.
- `NOT EXISTS` returns an event only when the subquery finds no matching booking record.
- Both confirmed and cancelled bookings count as booking history.
- `ORDER BY e.event_date ASC` sorts the events by their scheduled dates, with the earliest dates first.
- `e.id ASC` provides consistent ordering when event dates are identical.

This query is useful for identifying events that have not attracted any bookings.

### Query 3: Available Technology Events (WHERE)

**Requirement:**

Retrieve all published technology events that have at least one available seat.

The result should display the event ID, title, event date, ticket price, and available seats.

**SQL Concepts Used:**

- WHERE
- AND
- LOWER()
- ORDER BY

**SQL Query:**

```sql
SELECT
    e.id AS event_id,
    e.title AS event_title,
    e.event_date,
    e.ticket_price,
    e.available_seats
FROM events e
WHERE LOWER(e.category) = 'tech'
  AND e.available_seats > 0
  AND e.status = 'published'
ORDER BY e.event_date ASC, e.id ASC;
```

**Explanation:**

This query retrieves technology events that are published and still have available seats.

Three filtering conditions are used:

1. `LOWER(e.category) = 'tech'` selects technology events without depending on the capitalization of the stored category.
2. `e.available_seats > 0` ensures that the event has at least one available seat.
3. `e.status = 'published'` ensures that only published events are displayed.

The `AND` operator requires all three conditions to be satisfied.

Finally:

- `ORDER BY e.event_date ASC` sorts events by their scheduled dates.
- `e.id ASC` provides consistent secondary ordering.

This query helps users identify technology events that are currently published and available for booking.

### Query 4: Ticket Sales and Revenue (GROUP BY and HAVING)

**Requirement:**

Calculate the total number of confirmed bookings, total tickets sold, and total revenue generated for each event.

Only confirmed bookings should be included in the calculation.

**SQL Concepts Used:**

- INNER JOIN
- WHERE
- GROUP BY
- HAVING
- COUNT()
- SUM()
- ORDER BY

**SQL Query:**

```sql
SELECT
    e.id AS event_id,
    e.title AS event_title,
    COUNT(b.id) AS total_bookings,
    SUM(b.quantity) AS tickets_sold,
    SUM(b.total_amount) AS total_revenue
FROM events e
INNER JOIN bookings b ON e.id = b.event_id
WHERE b.status = 'confirmed'
GROUP BY e.id, e.title
HAVING SUM(b.quantity) > 0
ORDER BY total_revenue DESC, e.id ASC;
```

**Explanation:**

This query calculates ticket sales and revenue for each event using aggregate functions.

- `INNER JOIN` connects the events table with the bookings table using the event ID.
- `WHERE b.status = 'confirmed'` filters the records so that only confirmed bookings are included.
- `COUNT(b.id)` calculates the number of confirmed booking records for each event.
- `SUM(b.quantity)` calculates the total number of tickets sold.
- `SUM(b.total_amount)` calculates the total revenue generated by confirmed bookings.
- `GROUP BY e.id, e.title` groups the booking records by event so that each event gets its own sales summary.
- `HAVING SUM(b.quantity) > 0` keeps only event groups with a positive total ticket quantity.
- `ORDER BY total_revenue DESC` displays events with the highest revenue first.
- `e.id ASC` provides consistent ordering when multiple events generate the same revenue.

**Difference between WHERE and HAVING:**

- `WHERE` filters individual booking records before grouping and aggregation.
- `HAVING` filters grouped results after aggregate calculations.

Cancelled bookings are excluded from the revenue calculation because only confirmed bookings are selected.

Note: The current HAVING condition checks for positive total ticket quantity. Its usefulness depends on the project's data integrity rules and actual assignment requirement.

---

## Important SQL Concepts Demonstrated

| SQL Concept | Purpose in EventHive |
|---|---|
| INNER JOIN | Combines booking records with corresponding user and event information. |
| NOT EXISTS | Identifies events without any booking history. |
| WHERE | Filters events and booking records according to specific conditions. |
| AND | Requires multiple conditions to be satisfied simultaneously. |
| GROUP BY | Groups booking records by event for aggregate calculations. |
| HAVING | Filters grouped results using aggregate conditions. |
| COUNT() | Counts confirmed booking records. |
| SUM() | Calculates total tickets sold and revenue. |
| ORDER BY | Sorts query results in the required order. |
| Table Aliases | Makes SQL queries shorter and easier to read. |

---

## Query Execution and Testing

The queries are written for PostgreSQL and should be executed against a database containing the required tables and columns.

### Prerequisites

Before executing the queries, ensure that:

1. The PostgreSQL database is available.
2. The `users`, `events`, and `bookings` tables exist.
3. All referenced columns are present.
4. The booking table has valid relationships with users and events.
5. Representative event and booking records have been inserted.

### Execution Order

Run the SQL statements in the following order:

1. Query 1 – Booking History
2. Query 2 – Events with No Booking History
3. Query 3 – Available Technology Events
4. Query 4 – Ticket Sales and Revenue

### Testing Checklist

The following cases should be verified against actual PostgreSQL data:

| Test Case | Expected Behavior |
|---|---|
| Confirmed booking | Appears in Query 1. |
| Cancelled booking | Also appears in Query 1. |
| Event without bookings | Appears in Query 2. |
| Event with only cancelled bookings | Does not appear in Query 2. |
| Published tech event with available seats | Appears in Query 3. |
| Unpublished tech event | Does not appear in Query 3. |
| Tech event with zero available seats | Does not appear in Query 3. |
| Confirmed bookings | Contribute to Query 4 totals. |
| Cancelled bookings | Do not contribute to Query 4 totals. |

Actual execution results should be recorded after running the queries against the project database.

---

## Viva Video Explanations

The following videos explain important database concepts demonstrated in the project.

| Question | Topic | Video Link |
|---|---|---|
| Question 1 | Primary Keys | [Watch Video 1](https://drive.google.com/file/d/1XDx7Kk1Gm9yUn2U2dwelWJ3R7sHrANd_/view?usp=sharing) |
| Question 2 | Foreign Keys | [Watch Video 2](https://drive.google.com/file/d/11308d3TqL1ZQfs2MuEXDbj54lQENk0uV/view?usp=sharing) |
| Question 3 | WHERE vs HAVING | [Watch Video 3](https://drive.google.com/file/d/1z5d9MGaWIi8OgdsJpG4SO-1cQXVqRrHZ/view?usp=sharing) |
| Question 4 | INNER JOIN vs LEFT JOIN | [Watch Video 4](https://drive.google.com/file/d/1Xc_M4kk2amE1G1g3a06qE30Z-dtb90H-/view?usp=sharing) |

---

## Key Features

- Three related database tables: Users, Events, and Bookings.
- Properly defined primary-key and foreign-key relationships in the database design.
- Complete booking history with user and event details.
- Identification of events without any booking history.
- Filtering of published technology events with available seats.
- Confirmed booking statistics and ticket revenue calculations.
- Demonstration of INNER JOIN, NOT EXISTS, WHERE, GROUP BY, HAVING, COUNT(), and SUM().
- Organized SQL queries with readable table aliases and sorting.

---

## Conclusion

EventHive demonstrates how a relational database can be used to manage event information, registered users, and ticket bookings.

Through its three-table database structure, the project illustrates how primary keys and foreign keys establish relationships between related records.

The four SQL queries demonstrate practical database operations, including joining multiple tables, identifying records without related data, filtering information using conditional expressions, and calculating grouped statistics using aggregate functions.

Overall, this project provides practical experience in PostgreSQL database design, relational data management, and SQL-based reporting for an event booking system.