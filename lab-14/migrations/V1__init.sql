-- V1__init.sql: Початкова схема бази даних college
CREATE SCHEMA IF NOT EXISTS college;

CREATE TABLE college.departments (
    department_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    code VARCHAR(10) NOT NULL UNIQUE,
    name TEXT NOT NULL
);

CREATE TABLE college.groups (
    group_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    group_code VARCHAR(16) NOT NULL UNIQUE,
    specialty TEXT NOT NULL
);

CREATE TABLE college.students (
    student_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    group_id INTEGER NOT NULL REFERENCES college.groups(group_id) ON DELETE RESTRICT,
    full_name TEXT NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    enrolled_year SMALLINT NOT NULL CHECK (enrolled_year BETWEEN 2000 AND 2100)
);

CREATE TABLE college.courses (
    course_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES college.departments(department_id) ON DELETE RESTRICT,
    code VARCHAR(16) NOT NULL UNIQUE,
    title TEXT NOT NULL,
    credits SMALLINT NOT NULL CHECK (credits BETWEEN 1 AND 30),
    tuition_fee NUMERIC(10, 2) NOT NULL DEFAULT 0.00
);

CREATE TABLE college.enrollments (
    student_id INTEGER NOT NULL REFERENCES college.students(student_id) ON DELETE CASCADE,
    course_id INTEGER NOT NULL REFERENCES college.courses(course_id) ON DELETE RESTRICT,
    enrolled_at DATE NOT NULL DEFAULT CURRENT_DATE,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    grade SMALLINT CHECK (grade BETWEEN 0 AND 100),
    PRIMARY KEY (student_id, course_id)
);
