-- Run once in a fresh, disposable database named placement_changes.
-- All names and details below are fictional. No previous lesson database is needed.
CREATE TABLE students (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    branch TEXT NOT NULL
);

INSERT INTO students (full_name, email, branch) VALUES
    ('Ira Shah', 'ira@example.com', 'CSE'),
    ('Dev Menon', 'dev@example.com', 'IT'),
    ('Neha Rao', 'neha@example.com', 'ECE'),
    ('Zoya Sen', 'zoya@example.com', 'cse');
