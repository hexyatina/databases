-- Практична робота №12: Нормалізована схема (3НФ / BCNF)
DROP SCHEMA IF EXISTS norm_demo CASCADE;
CREATE SCHEMA norm_demo;

CREATE TABLE norm_demo.departments (
    department_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    dept_code     VARCHAR(10) NOT NULL UNIQUE,
    dept_name     TEXT NOT NULL
);

CREATE TABLE norm_demo.groups (
    group_id   INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    group_code VARCHAR(16) NOT NULL UNIQUE,
    specialty  TEXT NOT NULL
);

CREATE TABLE norm_demo.students (
    student_id   INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_name TEXT NOT NULL,
    group_id     INTEGER NOT NULL REFERENCES norm_demo.groups(group_id) ON DELETE RESTRICT
);

CREATE TABLE norm_demo.teachers (
    teacher_id   INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    teacher_name TEXT NOT NULL,
    email        TEXT NOT NULL UNIQUE
);

CREATE TABLE norm_demo.courses (
    course_id     INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    course_code   VARCHAR(16) NOT NULL UNIQUE,
    course_title  TEXT NOT NULL,
    department_id INTEGER NOT NULL REFERENCES norm_demo.departments(department_id) ON DELETE RESTRICT,
    teacher_id    INTEGER NOT NULL REFERENCES norm_demo.teachers(teacher_id) ON DELETE RESTRICT
);

CREATE TABLE norm_demo.enrollments (
    student_id INTEGER NOT NULL REFERENCES norm_demo.students(student_id) ON DELETE CASCADE,
    course_id  INTEGER NOT NULL REFERENCES norm_demo.courses(course_id) ON DELETE RESTRICT,
    grade      SMALLINT CHECK (grade BETWEEN 0 AND 100),
    PRIMARY KEY (student_id, course_id)
);

-- Тестові дані для перевірки відсутності аномалії оновлення
INSERT INTO norm_demo.departments (dept_code, dept_name) VALUES ('IT', 'Інформаційні технології');
INSERT INTO norm_demo.groups (group_code, specialty) VALUES ('ІПЗ-42', 'Інженерія програмного забезпечення');
INSERT INTO norm_demo.students (student_name, group_id) VALUES ('Зіненко Артем', 1), ('Коваль Марія', 1);
INSERT INTO norm_demo.teachers (teacher_name, email) VALUES ('Лумпова Т. І.', 'lumpova@college.ua');
INSERT INTO norm_demo.courses (course_code, course_title, department_id, teacher_id) VALUES ('DB', 'Бази даних', 1, 1);
INSERT INTO norm_demo.enrollments (student_id, course_id, grade) VALUES (1, 1, 95), (2, 1, 90);

-- Оновлення назви курсу відбувається в одному рядку без аномалій
UPDATE norm_demo.courses SET course_title = 'Системи баз даних' WHERE course_code = 'DB';

SELECT s.student_name, g.group_code, c.course_title, e.grade
FROM norm_demo.enrollments e
JOIN norm_demo.students s USING (student_id)
JOIN norm_demo.groups g USING (group_id)
JOIN norm_demo.courses c USING (course_id);
