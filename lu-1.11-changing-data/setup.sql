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
CREATE TABLE temp_export (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    note TEXT NOT NULL
);
INSERT INTO instructors (full_name) VALUES ('Asha Rao'),('Vikram Shah'),('Neha Kapoor');
INSERT INTO courses (title, price, instructor_id) VALUES
 ('SQL Basics',299,1),('Web Foundations',499,2),('Data Stories',799,1),('Python for Beginners',399,3),
 ('Pyhton Projects',599,3),('Git and GitHub',199,2),('Flash Basics',99,2);
INSERT INTO students (full_name, email, city) VALUES
 ('Aarav Shah','aarav@example.com','Pune'),('Diya Menon','diya@example.com','Chennai'),
 ('Kabir Nair','kabir@example.com','Delhi'),('Meera Iyer','meera@example.com','Pune'),
 ('Test User','test@example.com','Nowhere'),('Rohan Das','rohan@example.com','Kolkata'),
 ('Sana Khan','sana@example.com','Mumbai'),('Zoya Mehta','zoya@example.com','Jaipur');
INSERT INTO enrolments (student_id, course_id, enrolled_on) VALUES
 (1,1,'2025-01-10'),(2,1,'2025-01-12'),(3,4,'2025-02-01'),(4,2,'2025-02-05'),
 (6,7,'2025-02-10'),(7,7,'2025-02-11'),(8,7,'2025-02-12'),(1,3,'2025-03-01');
INSERT INTO import_log (file_name, rows_loaded, loaded_on) VALUES
 ('students_jan.csv',120,'2025-01-31'),('courses_feb.csv',12,'2025-02-28'),('students_feb.csv',95,'2025-02-28'),
 ('enrolments_mar.csv',310,'2025-03-31'),('students_mar.csv',88,'2025-03-31');
INSERT INTO temp_export (note) VALUES ('export for finance'),('export for marketing');
