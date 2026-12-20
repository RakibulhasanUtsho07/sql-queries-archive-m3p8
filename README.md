# Event Booking System – SQL Queries

## Project Overview

The Event Booking System is a database-based project designed to manage events, users, and ticket bookings. This project uses SQL queries to retrieve booking information, identify events without booking records, find available technology events, and calculate ticket sales and revenue.

The main goal of this project is to demonstrate the practical use of SQL queries, including JOIN, WHERE, NOT EXISTS, GROUP BY, HAVING, COUNT(), and SUM().

## Objectives

- Retrieve complete booking history with user and event information.
- Find events that have no booking records.
- Display published technology events with available seats.
- Calculate confirmed bookings, total tickets sold, and revenue for each event.
- Practice SQL operations for retrieving and analyzing relational database information.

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
```

**Explanation:**

This query combines the `bookings`, `users`, and `events` tables using INNER JOIN.

It displays the booking ID, user name, event title, ticket quantity, total amount, booking status, and booking date.

Both confirmed and cancelled bookings are included because there is no booking status filter.

The results are sorted by booking date in descending order, showing the latest bookings first.

### Query 2: Events with No Booking History

**Objective:** Find events that have never received any bookings.

**SQL Concepts Used:**
- NOT EXISTS
- Subquery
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

This query uses NOT EXISTS with a subquery to check whether an event has any associated booking records.

If no booking record exists for an event, that event is included in the result.

Cancelled bookings are also considered booking history. Therefore, an event with only cancelled bookings will not appear in the result.

The results are sorted by event date in ascending order.

### Query 3: Available Tech Events

**Objective:** Retrieve all published technology events that have available seats.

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

This query retrieves events that satisfy three conditions:

1. The event category must be Tech. The LOWER() function makes the category comparison case-insensitive.
2. The event must have more than zero available seats.
3. The event status must be published.

The AND operator ensures that all three conditions must be satisfied.

The results are sorted by event date in ascending order.

### Query 4: Ticket Sales and Revenue

**Objective:** Calculate the total number of confirmed bookings, tickets sold, and revenue generated for each event.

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

This query combines the Events and Bookings tables using INNER JOIN.

Only confirmed bookings are included through the WHERE condition.

The aggregate functions calculate:

- `COUNT(b.id)`: Total number of confirmed booking records.
- `SUM(b.quantity)`: Total number of tickets sold.
- `SUM(b.total_amount)`: Total revenue generated from confirmed bookings.

GROUP BY groups the booking information by event ID and event title.

HAVING filters the grouped results to include only events with more than zero tickets sold.

Finally, the results are sorted by total revenue in descending order, displaying the highest-revenue events first.

## SQL Concepts Summary

| SQL Concept | Purpose |
|---|---|
| INNER JOIN | Combines related data from multiple tables |
| NOT EXISTS | Checks whether matching records exist |
| Subquery | Executes a query inside another query |
| WHERE | Filters records based on conditions |
| AND | Applies multiple conditions together |
| LOWER() | Converts text to lowercase |
| ORDER BY | Sorts the query results |
| GROUP BY | Groups records for aggregate calculations |
| HAVING | Filters grouped results |
| COUNT() | Counts the number of records |
| SUM() | Calculates the total of numeric values |

## How to Run the Queries

1. Open your database management tool, such as MySQL Workbench or phpMyAdmin.
2. Select the database containing the `users`, `events`, and `bookings` tables.
3. Make sure the required tables and columns exist.
4. Open a new SQL query editor.
5. Copy and paste any query from this project.
6. Execute the query to view the results.

**Note:** The queries assume that the database contains the required tables, columns, and relevant records. The example queries use SQL syntax compatible with common relational database systems such as MySQL.

## Expected Results

| Query | Expected Output |
|---|---|
| Query 1 | Complete booking history with user and event details |
| Query 2 | Events without any booking records |
| Query 3 | Published Tech events with available seats |
| Query 4 | Confirmed bookings, tickets sold, and revenue for each event |

## Project Files

```text
project-folder/
│
├── README.md
└── QUERY.md
```

## Conclusion

This project demonstrates the use of SQL for managing and analyzing event booking data. Through these four queries, we can retrieve booking history, identify events without bookings, find available technology events, and calculate ticket sales and revenue.

It provides practical experience with SQL joins, filtering, subqueries, and aggregate functions used in relational database management.

---