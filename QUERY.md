# SQL Queries

This file contains four SQL queries for managing and analyzing event booking information.

## Query 1: Booking History

**Description:** This query retrieves the complete booking history, including both confirmed and cancelled bookings. It combines information from the Users, Events, and Bookings tables using INNER JOIN.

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

## Query 2: Events with No Booking History

**Description:** This query finds all events that have no booking records. It uses NOT EXISTS to check whether an event has any associated bookings. Even cancelled bookings are considered booking history.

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

## Query 3: Available Tech Events

**Description:** This query retrieves all published technology events that have available seats. It uses WHERE and AND conditions to filter the events and ORDER BY to sort them by event date.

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

## Query 4: Ticket Sales and Revenue

**Description:** This query calculates the total number of confirmed bookings, tickets sold, and revenue generated for each event. It uses COUNT(), SUM(), GROUP BY, and HAVING to perform aggregate calculations and filter the results.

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