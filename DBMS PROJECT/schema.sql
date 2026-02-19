CREATE TABLE Department(
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL
);

CREATE TABLE Instructor(
    instructor_id INT PRIMARY KEY,
    instructor_name VARCHAR(50),
    email VARCHAR(100),
    dept_id INT,
    FOREIGN KEY(dept_id) REFERENCES Department(dept_id)
);

CREATE TABLE Student(
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(15),
    dept_id INT,
    FOREIGN KEY(dept_id) REFERENCES Department(dept_id)
);

CREATE TABLE Course(
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    credits INT,
    dept_id INT,
    instructor_id INT,
    FOREIGN KEY(dept_id) REFERENCES Department(dept_id),
    FOREIGN KEY(instructor_id) REFERENCES Instructor(instructor_id)
);

CREATE TABLE Enrollment(
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    semester VARCHAR(20),
    grade VARCHAR(2),
    FOREIGN KEY(student_id) REFERENCES Student(student_id),
    FOREIGN KEY(course_id) REFERENCES Course(course_id)
);
