-- Практична робота №10: Реалізація цілісності даних: ключі та обмеження
DROP SCHEMA IF EXISTS integrity_demo CASCADE;
CREATE SCHEMA integrity_demo;

CREATE TABLE integrity_demo.departments (
    department_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    code VARCHAR(10) NOT NULL UNIQUE,
    name TEXT NOT NULL
);

CREATE TABLE integrity_demo.courses (
    course_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES integrity_demo.departments(department_id) ON DELETE RESTRICT,
    code VARCHAR(16) UNIQUE,
    title TEXT NOT NULL,
    credits SMALLINT NOT NULL CHECK (credits BETWEEN 1 AND 30),
    tuition_fee NUMERIC(10, 2) NOT NULL DEFAULT 1000.00 CHECK (tuition_fee >= 0)
);

CREATE TABLE integrity_demo.course_modules (
    module_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    course_id INTEGER NOT NULL REFERENCES integrity_demo.courses(course_id) ON DELETE CASCADE,
    module_name TEXT NOT NULL
);

INSERT INTO integrity_demo.departments (code, name) VALUES ('IT', 'Інформаційні технології');
INSERT INTO integrity_demo.courses (department_id, code, title, credits)
VALUES (1, 'DB', 'Бази даних', 5);
INSERT INTO integrity_demo.course_modules (course_id, module_name)
VALUES (1, 'Модуль 1: ER-моделювання'), (1, 'Модуль 2: SQL');

-- Демонстрація UNIQUE + NULL (PostgreSQL дозволяє кілька NULL)
INSERT INTO integrity_demo.courses (department_id, code, title, credits)
VALUES (1, NULL, 'Чернетка курсу 1', 2),
       (1, NULL, 'Чернетка курсу 2', 3);

SELECT course_id, code, title, tuition_fee FROM integrity_demo.courses ORDER BY course_id;

-- Демонстрація ON DELETE CASCADE: видалення курсу видаляє його модулі
SELECT COUNT(*) AS modules_before FROM integrity_demo.course_modules;
DELETE FROM integrity_demo.courses WHERE course_id = 1;
SELECT COUNT(*) AS modules_after FROM integrity_demo.course_modules;
