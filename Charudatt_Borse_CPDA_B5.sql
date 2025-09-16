use lms;
-- 1. List All Courses with Their Category Names
SELECT c.course_name, cat.category_name
FROM courses c
JOIN categories cat ON c.category_id = cat.category_id;

-- 2. Count the Number of Courses in Each Category
SELECT cat.category_name, COUNT(c.course_id) AS total_courses
FROM categories cat
LEFT JOIN courses c ON c.category_id = cat.category_id
GROUP BY cat.category_name;

-- 3. List All Students’ Full Names and Email Addresses
SELECT CONCAT(first_name, ' ', last_name) AS full_name, email
FROM `user`
WHERE role = 'student';

-- 4. Retrieve All Modules for a Specific Course Sorted by Module Order
SELECT module_name, module_order
FROM modules
WHERE course_id = 1
ORDER BY module_order;

-- 5. List All Content Items for a Specific Module
SELECT title, content_type, url
FROM content
WHERE module_id = 2;

-- 6. Find the Average Score for a Specific Assessment
SELECT assessment_id, AVG(score) AS avg_score
FROM assessment_submission
WHERE assessment_id = 1
GROUP BY assessment_id;

-- 7. List All Enrollments with Student Names and Course Names
SELECT e.enrollment_id, CONCAT(u.first_name, ' ', u.last_name) AS student_name,
       c.course_name, e.enrolled_at
FROM enrollments e
JOIN `user` u ON e.user_id = u.user_id
JOIN courses c ON e.course_id = c.course_id;

-- 8. Retrieve All Instructors’ Full Names
SELECT CONCAT(first_name, ' ', last_name) AS full_name, email
FROM `user`
WHERE role = 'instructor';

-- 9. Count the Number of Assessment Submissions per Assessment
SELECT a.assessment_name, COUNT(s.submission_id) AS total_submissions
FROM assessments a
LEFT JOIN assessment_submission s ON a.assessment_id = s.assessment_id
GROUP BY a.assessment_id, a.assessment_name;

-- 10. List the Top Scoring Submission for Each Assessment
SELECT s.*
FROM assessment_submission s
JOIN (
  SELECT assessment_id, MAX(score) AS max_score
  FROM assessment_submission
  GROUP BY assessment_id
) t ON s.assessment_id = t.assessment_id AND s.score = t.max_score;

-- 11. Retrieve Courses Created After a Specific Date
SELECT course_name, created_at
FROM courses
WHERE created_at > '2023-04-01';

-- 12. Find Students Who Have Not Submitted Any Assessments
SELECT CONCAT(u.first_name, ' ', u.last_name) AS student_name
FROM `user` u
WHERE u.role = 'student'
AND u.user_id NOT IN (SELECT DISTINCT user_id FROM assessment_submission);

-- 13. List the Content for Courses in the 'Programming' Category
SELECT c.title, c.content_type, co.course_name
FROM content c
JOIN modules m ON c.module_id = m.module_id
JOIN courses co ON m.course_id = co.course_id
JOIN categories cat ON co.category_id = cat.category_id
WHERE cat.category_name = 'Programming';

-- 14. Retrieve Modules That Have No Associated Content
SELECT m.module_id, m.module_name
FROM modules m
LEFT JOIN content c ON m.module_id = c.module_id
WHERE c.content_id IS NULL;

-- 15. List Courses with the Total Number of Enrollments
SELECT co.course_name, COUNT(e.enrollment_id) AS total_enrollments
FROM courses co
LEFT JOIN enrollments e ON co.course_id = e.course_id
GROUP BY co.course_name;

-- 16. Find the Average Assessment Submission Score for Each Course
SELECT co.course_name, AVG(s.score) AS avg_score
FROM courses co
JOIN modules m ON co.course_id = m.course_id
JOIN assessments a ON m.module_id = a.module_id
JOIN assessment_submission s ON a.assessment_id = s.assessment_id
GROUP BY co.course_name;

-- 17. List Users with Their Number of Enrollments
SELECT CONCAT(u.first_name, ' ', u.last_name) AS user_name, COUNT(e.course_id) AS enrollments_count
FROM `user` u
LEFT JOIN enrollments e ON u.user_id = e.user_id
GROUP BY u.user_id;

-- 18. Find the Assessment with the Highest Average Score
SELECT a.assessment_name, AVG(s.score) AS avg_score
FROM assessments a
JOIN assessment_submission s ON a.assessment_id = s.assessment_id
GROUP BY a.assessment_id, a.assessment_name
ORDER BY avg_score DESC
LIMIT 1;

-- 19. List Courses Along with Their Modules and Content in Hierarchical Order
SELECT co.course_name, m.module_name, c.title AS content_title
FROM courses co
LEFT JOIN modules m ON co.course_id = m.course_id
LEFT JOIN content c ON m.module_id = c.module_id
ORDER BY co.course_name, m.module_order;

-- 20. Find the Total Number of Assessments Per Course
SELECT co.course_name, COUNT(a.assessment_id) AS total_assessments
FROM courses co
JOIN modules m ON co.course_id = m.course_id
JOIN assessments a ON m.module_id = a.module_id
GROUP BY co.course_name;

-- 21. List All Enrollments from May 2023
SELECT *
FROM enrollments
WHERE enrolled_at BETWEEN '2023-05-01' AND '2023-05-31';

-- 22. Retrieve Assessment Submission Details Along with Course and Student Information
SELECT s.submission_id, s.score, s.submitted_at,
       a.assessment_name, co.course_name,
       CONCAT(u.first_name, ' ', u.last_name) AS student_name
FROM assessment_submission s
JOIN assessments a ON s.assessment_id = a.assessment_id
JOIN modules m ON a.module_id = m.module_id
JOIN courses co ON m.course_id = co.course_id
JOIN `user` u ON s.user_id = u.user_id;

-- 23. List All Users with Their Roles
SELECT CONCAT(first_name, ' ', last_name) AS full_name, role
FROM `user`;

-- 24. Find the Percentage of Passing Submissions for Each Assessment
SELECT a.assessment_name,
       (SUM(CASE WHEN s.score >= 60 THEN 1 ELSE 0 END) / COUNT(s.submission_id)) * 100 AS passing_percentage
FROM assessments a
JOIN assessment_submission s ON a.assessment_id = s.assessment_id
GROUP BY a.assessment_id, a.assessment_name;

-- 25. Find Courses That Do Not Have Any Enrollments
SELECT co.course_name
FROM courses co
LEFT JOIN enrollments e ON co.course_id = e.course_id
WHERE e.enrollment_id IS NULL;