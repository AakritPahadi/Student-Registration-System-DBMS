SELECT s.student_name,c.course_name
FROM Enrollment e
INNER JOIN Student s ON e.student_id=s.student_id
INNER JOIN Course c ON e.course_id=c.course_id;



SELECT s.student_name, e.course_id
FROM Student s
LEFT JOIN Enrollment e
ON s.student_id = e.student_id;



SELECT student_id, COUNT(course_id) AS total_courses
FROM Enrollment
GROUP BY student_id;



SELECT AVG(credits) AS average_credits
FROM Course;



SELECT student_name
FROM Student
WHERE student_id IN (
    SELECT student_id
    FROM Enrollment
    GROUP BY student_id
    HAVING COUNT(course_id) > 1
);



CREATE VIEW student_course_view AS
SELECT s.student_name, c.course_name, e.grade
FROM Enrollment e
JOIN Student s ON e.student_id = s.student_id
JOIN Course c ON e.course_id = c.course_id;

SELECT * FROM student_course_view;



START TRANSACTION;
INSERT INTO Enrollment VALUES (6, 104, 204, 'Fall 2025', 'A');
ROLLBACK;
