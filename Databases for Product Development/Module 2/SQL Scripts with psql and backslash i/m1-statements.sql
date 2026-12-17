-- Use only in the learning_rebuild practice database.
-- Module 1: create the tables, then add a tiny demo dataset.

CREATE TABLE instructors (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name TEXT NOT NULL
);

CREATE TABLE courses (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title TEXT NOT NULL,
    instructor_id INTEGER NOT NULL REFERENCES instructors(id)
);

CREATE TABLE students (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name TEXT NOT NULL
);

CREATE TABLE enrolments (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_id INTEGER NOT NULL REFERENCES students(id),
    course_id INTEGER NOT NULL REFERENCES courses(id)
);

INSERT INTO instructors (full_name) VALUES ('Asha Rao');
INSERT INTO courses (title, instructor_id) VALUES ('SQL Basics', 1);
INSERT INTO students (full_name) VALUES ('Ira Shah'), ('Dev Menon');
INSERT INTO enrolments (student_id, course_id) VALUES (1, 1), (2, 1);
