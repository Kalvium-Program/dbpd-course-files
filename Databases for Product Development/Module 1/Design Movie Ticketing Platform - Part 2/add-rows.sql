-- After importing all eight CSVs, run each INSERT once.

INSERT INTO customers (full_name, email, phone)
VALUES ('Zoya Sen', 'zoya@example.com', '0000000004');

INSERT INTO shows (movie_id, screen_id, show_date, show_time, price)
VALUES (3, 3, '2026-03-04', '17:15:00', 190.00);
