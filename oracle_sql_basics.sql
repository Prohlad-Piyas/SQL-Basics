-- Q1. Create a students table with a primary key and basic constraints.
CREATE TABLE basic_students (
    student_id NUMBER PRIMARY KEY,
    name VARCHAR2(50) NOT NULL,
    email VARCHAR2(100) UNIQUE,
    age NUMBER(3) CHECK (age >= 0),
    city VARCHAR2(50) DEFAULT 'Unknown'
);

-- Q2. Create a table for courses.
CREATE TABLE basic_courses (
    course_id NUMBER PRIMARY KEY,
    course_name VARCHAR2(100) NOT NULL
);

-- Q3. Create an enrollments table with foreign keys and a score constraint.
CREATE TABLE basic_enrollments (
    enrollment_id NUMBER PRIMARY KEY,
    student_id NUMBER NOT NULL REFERENCES basic_students(student_id),
    course_id NUMBER NOT NULL REFERENCES basic_courses(course_id),
    score NUMBER(5, 2) CHECK (score BETWEEN 0 AND 100),
    CONSTRAINT basic_student_course_unique UNIQUE (student_id, course_id)
);

-- Q4. Add sample students, courses, and enrollments.
INSERT INTO basic_students (student_id, name, email, age, city)
VALUES (1, 'Asha', 'asha@example.com', 20, 'Dhaka');

INSERT INTO basic_students (student_id, name, email, age, city)
VALUES (2, 'Rafi', 'rafi@example.com', 22, 'Chattogram');

INSERT INTO basic_students (student_id, name, email, age, city)
VALUES (3, 'Mina', 'mina@example.com', 21, 'Dhaka');

INSERT INTO basic_courses (course_id, course_name)
VALUES (101, 'Python Basics');

INSERT INTO basic_courses (course_id, course_name)
VALUES (102, 'SQL Basics');

INSERT INTO basic_courses (course_id, course_name)
VALUES (103, 'Web Fundamentals');

INSERT INTO basic_enrollments (enrollment_id, student_id, course_id, score)
VALUES (1, 1, 101, 88);

INSERT INTO basic_enrollments (enrollment_id, student_id, course_id, score)
VALUES (2, 1, 102, 92);

INSERT INTO basic_enrollments (enrollment_id, student_id, course_id, score)
VALUES (3, 2, 102, 76);

INSERT INTO basic_enrollments (enrollment_id, student_id, course_id, score)
VALUES (4, 3, 101, 95);

INSERT INTO basic_enrollments (enrollment_id, student_id, course_id, score)
VALUES (5, 3, 103, 82);

COMMIT;

-- Q5. Select all columns and rows from the students table.
SELECT * FROM basic_students;

-- Q6. Find students who are at least 21 years old and live in Dhaka.
SELECT name, age, city
FROM basic_students
WHERE age >= 21 AND city = 'Dhaka';

-- Q7. Sort students from oldest to youngest.
SELECT name, age
FROM basic_students
ORDER BY age DESC;

-- Q8. List each city once.
SELECT DISTINCT city
FROM basic_students;

-- Q9. Find students whose names begin with the letter A.
SELECT name
FROM basic_students
WHERE name LIKE 'A%';

-- Q10. Count enrollments and calculate the average score for each course.
SELECT course_id, COUNT(*) AS enrollment_count, ROUND(AVG(score), 2) AS average_score
FROM basic_enrollments
GROUP BY course_id
HAVING AVG(score) >= 80;

-- Q11. Show students with the courses they are enrolled in.
SELECT s.name, c.course_name, e.score
FROM basic_enrollments e
JOIN basic_students s ON s.student_id = e.student_id
JOIN basic_courses c ON c.course_id = e.course_id
ORDER BY s.name, c.course_name;

-- Q12. Show every student, including students who have no enrollments.
SELECT s.name, e.course_id, e.score
FROM basic_students s
LEFT JOIN basic_enrollments e ON e.student_id = s.student_id
ORDER BY s.student_id;

-- Q13. Find enrollments with scores above the overall average.
SELECT student_id, course_id, score
FROM basic_enrollments
WHERE score > (SELECT AVG(score) FROM basic_enrollments);

-- Q14. Assign a letter grade to each enrollment using CASE.
SELECT student_id, score,
       CASE
           WHEN score >= 90 THEN 'A'
           WHEN score >= 80 THEN 'B'
           WHEN score >= 70 THEN 'C'
           ELSE 'Needs work'
       END AS grade
FROM basic_enrollments;

-- Q15. Update a student's city and verify the change.
UPDATE basic_students
SET city = 'Sylhet'
WHERE student_id = 2;

SELECT student_id, name, city
FROM basic_students
WHERE student_id = 2;

COMMIT;

-- Q16. Delete one sample enrollment and confirm the remaining enrollment count.
DELETE FROM basic_enrollments
WHERE enrollment_id = 5;

SELECT COUNT(*) AS remaining_enrollments
FROM basic_enrollments;

COMMIT;
