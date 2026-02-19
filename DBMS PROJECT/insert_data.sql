INSERT INTO Department VALUES
(1,'Computer Science'),
(2,'Management'),
(3,'Engineering');

INSERT INTO Instructor VALUES
(1,'Ram Sharma','ram@college.com',1),
(2,'Sita Rai','sita@college.com',2),
(3,'Hari Thapa','hari@college.com',1);

INSERT INTO Student VALUES
(101,'Aakash','aakash@gmail.com','9800000001',1),
(102,'Riya','riya@gmail.com','9800000002',1),
(103,'Bibek','bibek@gmail.com','9800000003',2),
(104,'Sneha','sneha@gmail.com','9800000004',3),
(105,'Kiran','kiran@gmail.com','9800000005',1);

INSERT INTO Course VALUES
(201,'Database Systems',3,1,1),
(202,'Data Structures',3,1,3),
(203,'Marketing',3,2,2),
(204,'Engineering Math',4,3,1);

INSERT INTO Enrollment VALUES
(1,101,201,'Fall 2025','A'),
(2,102,202,'Fall 2025','B'),
(3,103,203,'Fall 2025','A'),
(4,101,202,'Fall 2025','A'),
(5,105,201,'Fall 2025','B');
