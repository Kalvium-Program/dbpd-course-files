-- Practice database only. Do NOT execute this whole file.
-- In Query Tool, select and run one statement at a time. Check each result before continuing.

-- Change show 2: expect one row before and UPDATE 1.
SELECT id, show_date, show_time FROM shows WHERE id = 2;

UPDATE shows
SET show_time = '18:45:00'
WHERE id = 2;

SELECT id, show_date, show_time FROM shows WHERE id = 2;

-- Preview booking 1 and its seat links: expect one booking and two links.
SELECT id, customer_id, show_id FROM bookings WHERE id = 1;
SELECT id, seat_id FROM booked_seats WHERE booking_id = 1;

-- Delete the links first (expect DELETE 2), then the booking (expect DELETE 1).
DELETE FROM booked_seats WHERE booking_id = 1;
DELETE FROM bookings WHERE id = 1;

-- Verify the booking and its links are gone, but the seats and booking 4 link remain.
SELECT id FROM bookings WHERE id = 1;
SELECT seat_id FROM booked_seats WHERE booking_id = 1;
SELECT id, row_letter, seat_number FROM seats WHERE id = 3;
SELECT id, row_letter, seat_number FROM seats WHERE id = 4;
SELECT booking_id, seat_id FROM booked_seats WHERE booking_id = 4;
