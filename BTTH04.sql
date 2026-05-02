-- câu 1
SELECT 
    l.lecturer_name,
    COUNT(c.course_id) AS total_courses
FROM Lecturers l
LEFT JOIN Courses c 
    ON l.lecturer_id = c.lecturer_id
GROUP BY l.lecturer_id, l.lecturer_name;

-- câu 2
SELECT 
    c.course_name,
    SUM(c.price) AS total_revenue
FROM Courses c
JOIN Enrollments e 
    ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

-- câu 3
SELECT 
    s.student_name,
    e.semester,
    COUNT(e.course_id) AS total_courses
FROM Students s
JOIN Enrollments e 
    ON s.student_id = e.student_id
GROUP BY s.student_id, s.student_name, e.semester
HAVING COUNT(e.course_id) >= 3;

-- câu 4
SELECT 
    c.course_name,
    AVG(e.score) AS avg_score
FROM Courses c
JOIN Enrollments e 
    ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
HAVING AVG(e.score) < 5.0;