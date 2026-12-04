-- Практична робота №9: Маніпулювання даними у SQL/DML
INSERT INTO college.departments (code, name) VALUES
    ('IT', 'Інформаційні технології'),
    ('FIZ', 'Фізика');

INSERT INTO college.teachers (department_id, full_name, email, academic_title) VALUES
    (1, 'Лумпова Тетяна Іванівна', 'lumpova@college.ua', 'Викладач вищої категорії'),
    (2, 'Сидоренко Олег Петрович', 'sydorenko@college.ua', 'Старший викладач');

INSERT INTO college.groups (group_code, specialty) VALUES
    ('ІПЗ-42', 'Інженерія програмного забезпечення'),
    ('КН-31', 'Комп''ютерні науки');

INSERT INTO college.courses (department_id, teacher_id, code, title, credits, tuition_fee) VALUES
    (1, 1, 'DB', 'Бази даних', 4, 4200.00),
    (1, 1, 'WEB', 'Вебтехнології', 3, 3500.00),
    (2, 2, 'PHYS', 'Прикладна фізика', 5, 3800.00);

INSERT INTO college.students (group_id, full_name, email, enrolled_year) VALUES
    (1, 'Зіненко Артем', 'zinenko@college.ua', 2023),
    (1, 'Коваленко Марія', 'kovalenko@college.ua', 2023),
    (2, 'Мельник Богдан', 'melnyk@college.ua', 2024),
    (2, 'Ткаченко Анна', 'tkachenko@college.ua', 2024)
RETURNING student_id, full_name, email;

INSERT INTO college.enrollments (student_id, course_id, status, grade) VALUES
    (1, 1, 'active', NULL),
    (1, 2, 'active', 88),
    (2, 1, 'completed', 92),
    (3, 3, 'active', 75),
    (4, 2, 'dropped', NULL);

-- Стан до оновлення
SELECT student_id, course_id, status, grade FROM college.enrollments ORDER BY student_id, course_id;

-- Безпечне оновлення за умовою WHERE
UPDATE college.enrollments
SET status = 'completed', grade = 95
WHERE course_id = 1 AND student_id = 1;

-- Видалення одного запису за умовою WHERE
DELETE FROM college.enrollments
WHERE student_id = 4 AND course_id = 2;

-- Стан після оновлення і видалення
SELECT student_id, course_id, status, grade FROM college.enrollments ORDER BY student_id, course_id;

-- 5 базових SELECT із псевдонімами, обчислюваними стовпцями та сортуванням
SELECT code AS course_code, title AS course_title, credits * 30 AS total_hours
FROM college.courses
ORDER BY total_hours DESC;

SELECT full_name AS student, enrolled_year, 2026 - enrolled_year AS study_years
FROM college.students
ORDER BY full_name ASC;

SELECT title, tuition_fee, ROUND(tuition_fee / credits, 2) AS fee_per_credit
FROM college.courses
ORDER BY fee_per_credit DESC;

SELECT student_id, course_id, grade, COALESCE(grade, 0) AS normalized_grade
FROM college.enrollments
ORDER BY normalized_grade DESC;

SELECT code || ' — ' || name AS department_label
FROM college.departments
ORDER BY code;
