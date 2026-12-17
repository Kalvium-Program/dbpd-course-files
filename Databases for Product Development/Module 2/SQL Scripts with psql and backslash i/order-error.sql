-- Use only in the separate order_lab practice database.
DROP TABLE IF EXISTS enrolments;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS instructors;

CREATE TABLE courses (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title TEXT NOT NULL,
    instructor_id INTEGER NOT NULL REFERENCES instructors(id)
);

CREATE TABLE instructors (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name TEXT NOT NULL
);

INSERT INTO instructors (full_name) VALUES ('Asha Rao');
INSERT INTO courses (title, instructor_id) VALUES ('SQL Basics', 1);
