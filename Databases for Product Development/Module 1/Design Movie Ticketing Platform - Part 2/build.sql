-- Run once in a fresh practice database: movie_tickets.
-- Create each parent before any table that references it.
CREATE TABLE movies (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title TEXT NOT NULL,
    language TEXT NOT NULL,
    duration_minutes INTEGER NOT NULL,
    rating TEXT NOT NULL
);

CREATE TABLE theatres (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name TEXT NOT NULL,
    city TEXT NOT NULL
);

CREATE TABLE customers (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name TEXT NOT NULL,
    email TEXT NOT NULL,
    phone TEXT NOT NULL
);

CREATE TABLE screens (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    theatre_id INTEGER NOT NULL REFERENCES theatres(id),
    name TEXT NOT NULL
);

CREATE TABLE seats (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    screen_id INTEGER NOT NULL REFERENCES screens(id),
    row_letter TEXT NOT NULL,
    seat_number INTEGER NOT NULL
);

CREATE TABLE shows (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    movie_id INTEGER NOT NULL REFERENCES movies(id),
    screen_id INTEGER NOT NULL REFERENCES screens(id),
    show_date DATE NOT NULL,
    show_time TIME NOT NULL,
    price NUMERIC NOT NULL
);

CREATE TABLE bookings (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(id),
    show_id INTEGER NOT NULL REFERENCES shows(id),
    booked_at TIMESTAMP NOT NULL
);

CREATE TABLE booked_seats (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    booking_id INTEGER NOT NULL REFERENCES bookings(id),
    seat_id INTEGER NOT NULL REFERENCES seats(id)
);
