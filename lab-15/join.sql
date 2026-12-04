-- Практична робота №15: Складання запитів із внутрішніми та зовнішніми JOIN
-- Підготуємо тестову схему з "вісьовим" підрозділом і курсом без підрозділу
DROP SCHEMA IF EXISTS join_demo CASCADE;
CREATE SCHEMA join_demo;

CREATE TABLE join_demo.departments (
    department_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);

CREATE TABLE join_demo.courses (
    course_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES join_demo.departments(department_id),
    title TEXT NOT NULL
);

CREATE TABLE join_demo.students (
    student_id INTEGER PRIMARY KEY,
    full_name TEXT NOT NULL
);

CREATE TABLE join_demo.enrollments (
    student_id INTEGER REFERENCES join_demo.students(student_id),
    course_id INTEGER REFERENCES join_demo.courses(course_id),
    grade SMALLINT
);

INSERT INTO join_demo.departments VALUES (1, 'Інформаційні технології'), (2, 'Фізика'), (3, 'Дизайн');
INSERT INTO join_demo.courses VALUES
    (10, 1, 'Бази даних'),
    (11, 1, 'Вебтехнології'),
    (12, 2, 'Прикладна фізика'),
    (13, NULL, 'Факультатив із логіки'); -- курс без підрозділу

INSERT INTO join_demo.students VALUES (101, 'Зіненко Артем'), (102, 'Коваленко Марія'), (103, 'Мельник Богдан');
INSERT INTO join_demo.enrollments VALUES (101, 10, 95), (101, 11, 88), (102, 10, 92);

-- 1. INNER JOIN: зникають 'Дизайн' (немає курсів) і 'Факультатив із логіки' (department_id IS NULL)
SELECT d.name AS department, c.title AS course
FROM join_demo.courses AS c
INNER JOIN join_demo.departments AS d USING (department_id)
ORDER BY d.name, c.title;

-- 2. LEFT JOIN від departments до courses: з'являється 'Дизайн' з NULL у полі course
SELECT d.name AS department, c.title AS course
FROM join_demo.departments AS d
LEFT JOIN join_demo.courses AS c USING (department_id)
ORDER BY d.name, c.title;

-- 3. RIGHT JOIN від departments до courses: зникає 'Дизайн', але з'являється 'Факультатив із логіки' з NULL у department
SELECT d.name AS department, c.title AS course
FROM join_demo.departments AS d
RIGHT JOIN join_demo.courses AS c USING (department_id)
ORDER BY d.name NULLS LAST, c.title;

-- 4. FULL JOIN: зберігає і 'Дизайн', і 'Факультатив із логіки'
SELECT d.name AS department, c.title AS course
FROM join_demo.departments AS d
FULL JOIN join_demo.courses AS c USING (department_id)
ORDER BY d.name NULLS LAST, c.title;

-- 5. Звіт «студент — курс — оцінка» із двома JOIN
SELECT s.full_name AS student, c.title AS course, e.grade
FROM join_demo.enrollments AS e
JOIN join_demo.students AS s ON s.student_id = e.student_id
JOIN join_demo.courses AS c ON c.course_id = e.course_id
ORDER BY s.full_name, c.title;

-- 6. Порівняння USING (об'єднує спільний стовпець в один) та ON (залишає обидва стовпці)
SELECT * FROM join_demo.courses c JOIN join_demo.departments d USING (department_id) LIMIT 2;
SELECT c.course_id, c.department_id AS c_dept, d.department_id AS d_dept, d.name
FROM join_demo.courses c JOIN join_demo.departments d ON c.department_id = d.department_id LIMIT 2;
