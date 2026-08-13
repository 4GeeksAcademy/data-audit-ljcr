SELECT s.name, s.email, e.completion_percentage
FROM enrollments e
JOIN students s ON e.student_id = s.id
JOIN courses c ON e.course_id = c.id
WHERE c.course_title = 'Intro to Python';

SELECT *
FROM enrollments
WHERE completion_percentage < 10;

SELECT *
FROM enrollments
WHERE instructor IS NULL;

SELECT s.name, s.email, e.completion_percentage
FROM enrollments e
JOIN students s ON e.student_id = s.id
WHERE e.passed = FALSE
ORDER BY e.completion_percentage DESC
LIMIT 5;

SELECT *
FROM enrollments
WHERE enrollment_date >= NOW() - INTERVAL '1 year'
ORDER BY enrollment_date DESC;

INSERT INTO enrollments (student_id, course_id, enrollment_date, completion_percentage, passed, instructor, monthly_fee_paid)
VALUES (
    (SELECT id FROM students WHERE email = 'correo_del_estudiante@especificado.com'),
    (SELECT id FROM courses WHERE course_title = 'Curso Especificado'),
    '2024-01-01',
    0,
    FALSE,
    'Pending assignment',
    0.00
);

UPDATE enrollments
SET instructor = 'Pending assignment'
WHERE instructor IS NULL;

SELECT e.*
FROM enrollments e
JOIN students s ON e.student_id = s.id
WHERE s.email LIKE '%@test.com%';

DELETE FROM enrollments
WHERE student_id IN (
    SELECT id FROM students WHERE email LIKE '%@test.com%'
);

SELECT c.category, COUNT(e.id) AS total_enrollments
FROM enrollments e
JOIN courses c ON e.course_id = c.id
GROUP BY c.category;

SELECT c.course_title, AVG(e.completion_percentage) AS avg_completion
FROM enrollments e
JOIN courses c ON e.course_id = c.id
GROUP BY c.course_title
ORDER BY avg_completion ASC;

SELECT c.course_title
FROM enrollments e
JOIN courses c ON e.course_id = c.id
GROUP BY c.course_title
HAVING COUNT(e.id) > 3;

SELECT c.category, SUM(e.monthly_fee_paid) AS total_revenue
FROM enrollments e
JOIN courses c ON e.course_id = c.id
GROUP BY c.category
ORDER BY total_revenue DESC;