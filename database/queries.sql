
-- Retrieve All Student Evaluations
SELECT s.user_id, s.department, e.course_id, c.course_name, e.question_id, q.question_text, e.rating, e.comments, e.submission_date
FROM Evaluations e
JOIN Student_Profile s ON e.student_id = s.student_id
JOIN Courses c ON e.course_id = c.course_id
JOIN Question_Bank q ON e.question_id = q.question_id
ORDER BY e.submission_date DESC;

-- Generate Instructor Performance Report
SELECT i.user_id, i.department, c.course_name, r.average_rating, r.semester
FROM Reports r
JOIN Instructor_Profile i ON r.instructor_id = i.instructor_id
JOIN Courses c ON c.instructor_id = i.instructor_id
ORDER BY r.semester DESC;

-- Find Top-Rated Instructors
SELECT i.user_id, i.department, i.instructor_id, AVG(e.rating) AS avg_rating
FROM Evaluations e
JOIN Instructor_Profile i ON e.course_id IN (SELECT course_id FROM Courses WHERE instructor_id = i.instructor_id)
GROUP BY i.instructor_id, i.user_id, i.department
ORDER BY avg_rating DESC
FETCH FIRST 5 ROWS ONLY;

-- Retrieve Course Enrollment Details
SELECT s.user_id, s.department, c.course_name, c.course_code, e.enrollment_date
FROM Course_Enrollment e
JOIN Student_Profile s ON e.student_id = s.student_id
JOIN Courses c ON e.course_id = c.course_id
ORDER BY e.enrollment_date DESC;

-- Find Students Who Submitted Evaluations
SELECT DISTINCT s.user_id, s.department, u.name
FROM Evaluations e
JOIN Student_Profile s ON e.student_id = s.student_id
JOIN User_Accounts u ON s.user_id = u.user_id
ORDER BY u.name;

-- Retrieve Questions from Question Bank
SELECT question_id, question_text, category, created_at
FROM Question_Bank
ORDER BY created_at DESC;

-- Find Courses Without Evaluations
SELECT c.course_id, c.course_name, c.course_code, i.user_id AS instructor_id
FROM Courses c
LEFT JOIN Evaluations e ON c.course_id = e.course_id
JOIN Instructor_Profile i ON c.instructor_id = i.instructor_id
WHERE e.evaluation_id IS NULL;

-- Retrieve All Admin Actions from Audit Log
SELECT a.user_id, u.name, a.action, a.action_date, a.details
FROM Audit_Log a
JOIN User_Accounts u ON a.user_id = u.user_id
ORDER BY a.action_date DESC;

