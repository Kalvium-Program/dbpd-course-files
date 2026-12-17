-- Run only in a fresh, disposable learning_constraints database.
DROP TABLE IF EXISTS enrolments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS instructors;

CREATE TABLE instructors (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name TEXT NOT NULL
);

CREATE TABLE students (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name TEXT NOT NULL,
    email TEXT
);

CREATE TABLE courses (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title TEXT NOT NULL,
    instructor_id INTEGER NOT NULL,
    price NUMERIC(10,2) NOT NULL,
    rating NUMERIC(2,1),
    status TEXT NOT NULL,
    reviewer_id INTEGER,
    CONSTRAINT courses_instructor_fk
        FOREIGN KEY (instructor_id) REFERENCES instructors(id),
    CONSTRAINT courses_reviewer_fk
        FOREIGN KEY (reviewer_id) REFERENCES instructors(id)
);

CREATE TABLE enrolments (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_id INTEGER NOT NULL,
    course_id INTEGER NOT NULL,
    CONSTRAINT enrolments_student_fk
        FOREIGN KEY (student_id) REFERENCES students(id),
    CONSTRAINT enrolments_course_fk
        FOREIGN KEY (course_id) REFERENCES courses(id)
);

INSERT INTO instructors (full_name) VALUES ('Asha Rao'), ('Kabir Sen'), ('Maya Das');
INSERT INTO students (full_name, email) VALUES
    ('Ira Shah', 'ira@example.com'), ('Dev Menon', 'dev@example.com');
INSERT INTO courses (title, instructor_id, price, rating, status, reviewer_id) VALUES
    ('SQL Basics', 1, 499, 4, 'active', 3),
    ('Web Basics', 2, 699, NULL, 'paused', NULL);
INSERT INTO enrolments (student_id, course_id) VALUES (1, 1), (2, 1), (1, 2);
