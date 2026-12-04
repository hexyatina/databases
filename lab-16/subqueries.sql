-- Практична робота №16: Складання запитів із підзапитами
-- Виконується на схемі college з даними ПР №8–9

-- 1. Скалярний підзапит: курси, дорожчі за середню плату
SELECT title, tuition_fee
FROM college.courses
WHERE tuition_fee > (SELECT AVG(tuition_fee) FROM college.courses);

-- 2. Підзапит із IN: студенти, які зареєстровані на курси з кредитами > 4
SELECT full_name
FROM college.students
WHERE student_id IN (
    SELECT e.student_id
    FROM college.enrollments e
    JOIN college.courses c USING (course_id)
    WHERE c.credits > 4
);

-- 3. Підзапити з ANY та ALL (кредити курсів відносно курсів підрозділу Фізика)
SELECT title, credits
FROM college.courses
WHERE credits > ANY (
    SELECT c.credits FROM college.courses c
    JOIN college.departments d USING (department_id)
    WHERE d.code = 'FIZ'
);

SELECT title, credits
FROM college.courses
WHERE credits >= ALL (
    SELECT c.credits FROM college.courses c
    JOIN college.departments d USING (department_id)
    WHERE d.code = 'FIZ'
);

-- 4. Корельований підзапит з EXISTS: підрозділи з хоча б одним курсом, на який є реєстрації
SELECT d.code, d.name
FROM college.departments d
WHERE EXISTS (
    SELECT 1
    FROM college.courses c
    JOIN college.enrollments e USING (course_id)
    WHERE c.department_id = d.department_id
);

-- 5. Одне завдання двома способами (студенти, записані на курс 'Бази даних'):
-- Варіант А: підзапит з IN
SELECT full_name FROM college.students
WHERE student_id IN (
    SELECT student_id FROM college.enrollments
    WHERE course_id = (SELECT course_id FROM college.courses WHERE code = 'DB')
);

-- Варіант Б: JOIN
SELECT DISTINCT s.full_name
FROM college.students s
JOIN college.enrollments e USING (student_id)
JOIN college.courses c USING (course_id)
WHERE c.code = 'DB';

-- 6. Похідна таблиця у FROM: групування за курсами всередині та підсумок ззовні
SELECT COUNT(*) AS courses_with_enrollments, SUM(t.cnt) AS total_enrollments
FROM (
    SELECT course_id, COUNT(*) AS cnt
    FROM college.enrollments
    GROUP BY course_id
) AS t;
