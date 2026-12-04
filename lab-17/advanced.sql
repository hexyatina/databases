-- Практична робота №17: Складні багатотабличні запити (JOIN + підзапити)
-- Виконується на повній схемі college (departments, courses, students, enrollments, teachers)

-- 1. Звіт «Підрозділ -> кількість курсів -> кількість реєстрацій»
SELECT d.name AS department,
       COUNT(DISTINCT c.course_id) AS courses,
       COUNT(e.student_id) AS enrollments
FROM college.departments AS d
LEFT JOIN college.courses AS c USING (department_id)
LEFT JOIN college.enrollments AS e USING (course_id)
GROUP BY d.name
ORDER BY enrollments DESC;

-- 2. «Середній бал студента» з JOIN, агрегацією та HAVING (лише оцінені)
SELECT s.full_name, ROUND(AVG(e.grade), 2) AS avg_grade, COUNT(e.grade) AS graded_courses
FROM college.students AS s
JOIN college.enrollments AS e USING (student_id)
WHERE e.grade IS NOT NULL
GROUP BY s.student_id, s.full_name
HAVING COUNT(e.grade) >= 1
ORDER BY avg_grade DESC;

-- 3. «Курси, які жодного разу не обрали»:
-- Спосіб А: LEFT JOIN + IS NULL
SELECT c.code, c.title
FROM college.courses AS c
LEFT JOIN college.enrollments AS e USING (course_id)
WHERE e.course_id IS NULL;

-- Спосіб Б: NOT EXISTS
SELECT c.code, c.title
FROM college.courses AS c
WHERE NOT EXISTS (
    SELECT 1 FROM college.enrollments AS e WHERE e.course_id = c.course_id
);

-- 4. «Викладачі, які ведуть найбільше курсів» (підзапит у FROM)
SELECT full_name, course_count
FROM (
    SELECT t.full_name, COUNT(c.course_id) AS course_count
    FROM college.teachers AS t
    LEFT JOIN college.courses AS c USING (teacher_id)
    GROUP BY t.teacher_id, t.full_name
) AS stats
WHERE course_count = (
    SELECT MAX(cnt) FROM (
        SELECT COUNT(course_id) AS cnt FROM college.courses GROUP BY teacher_id
    ) AS m
);

-- 5. Студенти з оцінкою вище середньої по курсу (корельований підзапит)
SELECT s.full_name, c.title, e.grade
FROM college.enrollments AS e
JOIN college.students AS s USING (student_id)
JOIN college.courses AS c USING (course_id)
WHERE e.grade > (
    SELECT AVG(e2.grade)
    FROM college.enrollments AS e2
    WHERE e2.course_id = e.course_id AND e2.grade IS NOT NULL
);

-- 6. Операція над множинами INTERSECT: спільні коди курсів між підрозділами (або об'єднані приклади)
SELECT code FROM college.courses WHERE department_id = 1
INTERSECT
SELECT code FROM college.courses WHERE credits >= 4;
