-- Практична робота №11: Агрегація, групування та операції над множинами
-- Використовуємо схему college із ПР №8–9

-- 1. Кількість курсів у кожному підрозділі
SELECT d.name AS department, COUNT(c.course_id) AS courses_count
FROM college.departments d
LEFT JOIN college.courses c USING (department_id)
GROUP BY d.name
ORDER BY courses_count DESC;

-- 2. Середня кількість кредитів курсів
SELECT ROUND(AVG(credits), 2) AS avg_credits FROM college.courses;

-- 3. Мінімальна та максимальна оцінка серед реєстрацій
SELECT MIN(grade) AS min_grade, MAX(grade) AS max_grade FROM college.enrollments;

-- 4. Сумарна кількість реєстрацій на курс із фільтрацією HAVING
SELECT course_id, COUNT(*) AS enrollments
FROM college.enrollments
GROUP BY course_id
HAVING COUNT(*) >= 2;

-- 5. Порівняння WHERE і HAVING двома способами:
-- Спосіб 1 (WHERE фільтрує рядки ДО групування, наприклад лише оцінені реєстрації)
SELECT course_id, COUNT(*) AS graded_count, ROUND(AVG(grade), 1) AS avg_grade
FROM college.enrollments
WHERE grade IS NOT NULL
GROUP BY course_id;

-- Спосіб 2 (HAVING фільтрує вже сформовані групи, наприклад середній бал >= 85)
SELECT course_id, COUNT(*) AS graded_count, ROUND(AVG(grade), 1) AS avg_grade
FROM college.enrollments
WHERE grade IS NOT NULL
GROUP BY course_id
HAVING AVG(grade) >= 85;

-- 6. Операції над множинами: UNION, UNION ALL, INTERSECT, EXCEPT
-- Додамо тимчасовий курс у підрозділ 2 із кодом 'MATH' і порівняємо множини кредитів/кодів
SELECT code FROM college.courses WHERE department_id = 1
UNION
SELECT code FROM college.courses WHERE department_id = 2
ORDER BY code;

SELECT credits FROM college.courses WHERE department_id = 1
UNION
SELECT credits FROM college.courses WHERE department_id = 2
ORDER BY credits;

SELECT credits FROM college.courses WHERE department_id = 1
UNION ALL
SELECT credits FROM college.courses WHERE department_id = 2
ORDER BY credits;

SELECT credits FROM college.courses WHERE department_id = 1
INTERSECT
SELECT credits FROM college.courses WHERE department_id = 2;

SELECT credits FROM college.courses WHERE department_id = 1
EXCEPT
SELECT credits FROM college.courses WHERE department_id = 2;

-- 7. Прикладний звіт: Топ курсів за кількістю студентів
SELECT c.code, c.title, COUNT(e.student_id) AS students_count
FROM college.courses c
LEFT JOIN college.enrollments e USING (course_id)
GROUP BY c.course_id, c.code, c.title
ORDER BY students_count DESC, c.title;
