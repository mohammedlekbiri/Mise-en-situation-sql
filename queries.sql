-- ============================================================
-- Campus Academy — practice questions
-- Load create.sql, then insert.sql, then answer these in SQL.
-- Write your query under each question. Start simple, then
-- add filtering, ordering, calculating, grouping, and joining.
-- ============================================================


-- ------------------------------------------------------------
-- PART 1 — Simple SELECT
-- Read rows from one table. Choose columns. Limit the result.
-- ------------------------------------------------------------
SELECT first_name , department_id FROM teachers LIMIT 5;
-- 1. Show every column of every student.
SELECT * FROM students;
-- 2. Show the name and building of every department.
SELECT name, building FROM departments;
-- 3. Show the first 5 students (any 5 rows is fine for now).
SELECT * FROM students LIMIT 5;

-- ------------------------------------------------------------
-- PART 2 — Filtering with WHERE
-- Keep only the rows that match a condition.
-- ------------------------------------------------------------

-- 4. List students who live in Madrid.
SELECT * FROM students WHERE city ILIKE 'madrid';
-- 5. List enrollments with a grade of 8 or higher.
SELECT * FROM enrollments WHERE grade >=8;
-- 6. List students enrolled in 2024 who live in Barcelona.
SELECT * FROM students WHERE city ILIKE 'barcelona' AND  enrollment_year= 2024;

-- ------------------------------------------------------------
-- PART 3 — Ordering with ORDER BY
-- Sort the result. ASC is ascending, DESC is descending.
-- ------------------------------------------------------------


-- 7. List courses ordered by credits, from highest to lowest.
SELECT * FROM courses ORDER BY credits DESC;
-- 8. List students ordered by city, then by last name.
SELECT * FROM students ORDER BY city , last_name;
-- ------------------------------------------------------------
-- PART 4 — Calculating
-- Build new values from existing columns.
-- ------------------------------------------------------------

-- 9. Show each teacher's first name, last name, and salary
--     after a 10% raise. Name the new column raised_salary.
SELECT first_name, last_name, ROUND(salary +salary/10,2) FROM teachers;

-- 10. Show each course title and its credits multiplied by 10
--     as credit_points.
SELECT title, credits*10 AS credit_points FROM courses; 

-- 11. Show each graded enrollment and the grade as a percentage
--     out of 100. Name the column grade_percent.
--     Example: grade 8.50 becomes 85.00
SELECT enrollment_id, student_id, course_id, grade*10 AS grade_percent FROM enrollments WHERE grade > 0;

-- ------------------------------------------------------------
-- PART 5 — Grouping and aggregate functions
-- COUNT, SUM, AVG, MIN, MAX. Use GROUP BY. Filter groups with HAVING.
-- ------------------------------------------------------------


-- 12. How many students live in each city?
SELECT city , COUNT(*) FROM students GROUP BY city; 
-- 13. What is the average salary of all teachers?
SELECT ROUND(AVG(salary)) FROM teachers;
-- 14. What is the average salary in each department_id?

-- 15. How many courses does each teacher_id teach?

-- 16. What is the highest, lowest, and average grade
--     in enrollments? Ignore rows where grade is NULL.

-- 17. How many enrollments does each course_id have?

-- 18. Which cities have more than 3 students?
--     Hint: GROUP BY,  HAVING



-- ------------------------------------------------------------
-- PART 6 — Joining tables
-- Combine rows from two or more tables using matching keys.
-- Look at erd.png if you are unsure which columns to match.
-- ------------------------------------------------------------

-- 19. List each teacher with the name of their department.
--     Show first_name, last_name, and the department name.
SELECT t.first_name , t.last_name FROM teachers t INNER JOIN department d ON d.department_id = t.department_id;
-- 20. List each course with the last name of the teacher who teaches it.

-- 21. List each enrollment with the student's last name and the course title.


-- 22. List each course title, the teacher's last name, and the department name.

-- 23. List each student and how many courses they are enrolled in. Include students with zero enrollments.

-- 24. Which students have no enrollments?

-- 25. For each city, show the average grade of students from that city.
