-- Практична робота №8: Повний DDL-скрипт бази college
DROP SCHEMA IF EXISTS college CASCADE;
CREATE SCHEMA college;

CREATE TABLE college.departments (
    department_id INTEGER GENERATED ALWAYS AS IDENTITY,
    code VARCHAR(10) NOT NULL,
    name TEXT NOT NULL,
    CONSTRAINT pk_departments PRIMARY KEY (department_id),
    CONSTRAINT uq_departments_code UNIQUE (code)
);

CREATE TABLE college.teachers (
    teacher_id INTEGER GENERATED ALWAYS AS IDENTITY,
    department_id INTEGER NOT NULL,
    full_name TEXT NOT NULL,
    email VARCHAR(120) NOT NULL,
    academic_title TEXT NOT NULL DEFAULT 'Викладач',
    CONSTRAINT pk_teachers PRIMARY KEY (teacher_id),
    CONSTRAINT uq_teachers_email UNIQUE (email),
    CONSTRAINT fk_teachers_department FOREIGN KEY (department_id)
        REFERENCES college.departments (department_id) ON DELETE RESTRICT
);

CREATE TABLE college.groups (
    group_id INTEGER GENERATED ALWAYS AS IDENTITY,
    group_code VARCHAR(16) NOT NULL,
    specialty TEXT NOT NULL,
    CONSTRAINT pk_groups PRIMARY KEY (group_id),
    CONSTRAINT uq_groups_code UNIQUE (group_code)
);

CREATE TABLE college.students (
    student_id INTEGER GENERATED ALWAYS AS IDENTITY,
    group_id INTEGER NOT NULL,
    full_name TEXT NOT NULL,
    email VARCHAR(120) NOT NULL,
    enrolled_year SMALLINT NOT NULL,
    CONSTRAINT pk_students PRIMARY KEY (student_id),
    CONSTRAINT uq_students_email UNIQUE (email),
    CONSTRAINT fk_students_group FOREIGN KEY (group_id)
        REFERENCES college.groups (group_id) ON DELETE RESTRICT,
    CONSTRAINT chk_students_year CHECK (enrolled_year BETWEEN 2000 AND 2100)
);

CREATE TABLE college.courses (
    course_id INTEGER GENERATED ALWAYS AS IDENTITY,
    department_id INTEGER NOT NULL,
    teacher_id INTEGER,
    code VARCHAR(16) NOT NULL,
    title TEXT NOT NULL,
    credits SMALLINT NOT NULL,
    tuition_fee NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    CONSTRAINT pk_courses PRIMARY KEY (course_id),
    CONSTRAINT uq_courses_code UNIQUE (code),
    CONSTRAINT fk_courses_department FOREIGN KEY (department_id)
        REFERENCES college.departments (department_id) ON DELETE RESTRICT,
    CONSTRAINT fk_courses_teacher FOREIGN KEY (teacher_id)
        REFERENCES college.teachers (teacher_id) ON DELETE SET NULL,
    CONSTRAINT chk_courses_credits CHECK (credits BETWEEN 1 AND 30),
    CONSTRAINT chk_courses_fee CHECK (tuition_fee >= 0)
);

CREATE TABLE college.enrollments (
    student_id INTEGER NOT NULL,
    course_id INTEGER NOT NULL,
    enrolled_at DATE NOT NULL DEFAULT CURRENT_DATE,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    grade SMALLINT,
    CONSTRAINT pk_enrollments PRIMARY KEY (student_id, course_id),
    CONSTRAINT fk_enrollments_student FOREIGN KEY (student_id)
        REFERENCES college.students (student_id) ON DELETE CASCADE,
    CONSTRAINT fk_enrollments_course FOREIGN KEY (course_id)
        REFERENCES college.courses (course_id) ON DELETE RESTRICT,
    CONSTRAINT chk_enrollments_status CHECK (status IN ('active', 'completed', 'dropped')),
    CONSTRAINT chk_enrollments_grade CHECK (grade BETWEEN 0 AND 100)
);
