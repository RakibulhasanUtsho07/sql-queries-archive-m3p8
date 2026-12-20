
-- Query 1: Booking History
-- Retrieve all bookings, including confirmed and cancelled bookings,
-- along with the corresponding user and event information.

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


-- Query 2: Events with No Booking History
-- Find events that have never received any bookings.
-- Cancelled bookings are also considered booking history.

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


-- Query 3: Available Technology Events
-- Find published technology events that have available seats.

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


-- Query 4: Ticket Sales and Revenue
-- Calculate confirmed bookings, total tickets sold, and revenue
-- for events with more than one confirmed booking.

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
HAVING COUNT(b.id) > 1
ORDER BY total_revenue DESC, e.id ASC;
