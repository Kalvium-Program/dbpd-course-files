-- Assignment set-up for LU 1.11. Run in a NEW empty database called support_queue.

CREATE TABLE instructors (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name TEXT NOT NULL
);
CREATE TABLE courses (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title TEXT NOT NULL,
    price INTEGER NOT NULL,
    instructor_id INTEGER NOT NULL REFERENCES instructors(id)
);
CREATE TABLE students (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name TEXT NOT NULL,
    email TEXT NOT NULL,
    city TEXT NOT NULL
);
CREATE TABLE enrolments (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_id INTEGER NOT NULL REFERENCES students(id),
    course_id INTEGER NOT NULL REFERENCES courses(id),
    enrolled_on DATE NOT NULL
);
CREATE TABLE import_log (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    file_name TEXT NOT NULL,
    rows_loaded INTEGER NOT NULL,
    loaded_on DATE NOT NULL
);
INSERT INTO instructors (full_name) VALUES
  ('Asha Rao'), ('Vikram Shah'), ('Neha Kapoor');

INSERT INTO courses (title, price, instructor_id) VALUES
  ('SQL Basics', 299, 1), ('Web Foundations', 499, 2),
  ('Git adn GitHub', 199, 2), ('Python for Beginners', 399, 3),
  ('Old Photoshop Basics', 149, 2);

INSERT INTO students (full_name, email, city) VALUES
  ('Aarav Shah', 'aarav@example.com', 'Pune'),
  ('Diya Menon', 'diya@example.com', 'Chennai'),
  ('Kabir Nair', 'kabir@example.com', 'Delhi'),
  ('Demo Account', 'demo@example.com', 'Nowhere'),
  ('Meera Iyer', 'meera@example.com', 'Pune'),
  ('Rohan Das', 'rohan@example.com', 'Kolkata'),
  ('Sana Khan', 'sana@example.com', 'Mumbai');

INSERT INTO enrolments (student_id, course_id, enrolled_on) VALUES
  (1, 1, '2025-01-10'), (2, 1, '2025-01-12'), (3, 4, '2025-02-01'),
  (5, 2, '2025-02-05'), (6, 5, '2025-02-10'), (7, 5, '2025-02-11');

INSERT INTO import_log (file_name, rows_loaded, loaded_on) VALUES
  ('orders_jan.csv', 140, '2025-01-31'), ('orders_feb.csv', 118, '2025-02-28'),
  ('customers_feb.csv', 64, '2025-02-28'), ('orders_mar.csv', 152, '2025-03-31'),
  ('customers_mar.csv', 47, '2025-03-31'), ('orders_apr.csv', 131, '2025-04-30');
