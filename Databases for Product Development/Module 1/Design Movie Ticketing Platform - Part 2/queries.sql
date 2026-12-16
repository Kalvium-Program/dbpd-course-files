-- Read-only lookups. Run before safe-edits.sql. Select one statement at a time.

-- Lookup 1: Which shows are for Sky Runner?
SELECT id, title FROM movies WHERE title = 'Sky Runner';

SELECT id AS show_id, show_date, show_time, price AS ticket_price
FROM shows
WHERE movie_id = 1;

-- Lookup 2: Which seats are in screen 1?
SELECT id AS seat_id, row_letter, seat_number
FROM seats
WHERE screen_id = 1;

-- Lookup 3: Which cities have a theatre?
SELECT city FROM theatres;

SELECT DISTINCT city AS theatre_city
FROM theatres;

-- Lookup 4: Which bookings belong to customer 1?
SELECT id AS booking_id, show_id, booked_at
FROM bookings
WHERE customer_id = 1;

-- Lookup 5: What is showing on 1 March 2026?
SELECT id AS show_id, movie_id, show_time
FROM shows
WHERE show_date = '2026-03-01';

-- Lookup 6: Which seats are in booking 1?
SELECT seat_id FROM booked_seats WHERE booking_id = 1;

SELECT row_letter, seat_number FROM seats WHERE id = 3;
SELECT row_letter, seat_number FROM seats WHERE id = 4;
