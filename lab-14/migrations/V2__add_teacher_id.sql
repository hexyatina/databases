-- V2__add_teacher_id.sql: Додавання таблиці teachers та обов'язкового teacher_id у courses
CREATE TABLE college.teachers (
    teacher_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name TEXT NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE
);

INSERT INTO college.teachers (full_name, email)
VALUES ('Черговий викладач', 'default_teacher@college.ua');

ALTER TABLE college.courses ADD COLUMN teacher_id INTEGER;
UPDATE college.courses SET teacher_id = 1 WHERE teacher_id IS NULL;
ALTER TABLE college.courses ALTER COLUMN teacher_id SET NOT NULL;
ALTER TABLE college.courses ADD CONSTRAINT fk_courses_teacher
    FOREIGN KEY (teacher_id) REFERENCES college.teachers(teacher_id) ON DELETE RESTRICT;
