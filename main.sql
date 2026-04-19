CREATE TABLE Students (
  StudentID INT PRIMARY KEY,
  FirstName VARCHAR(255),
  LastName VARCHAR(255),
  Email VARCHAR(255) UNIQUE,
  DateOfBirth DATE,
  Address VARCHAR(255)
);

CREATE TABLE Courses (
  CourseID INT PRIMARY KEY,
  CourseName VARCHAR(255),
  CourseDescription TEXT,
  Credits INT
);

CREATE TABLE Grades (
  GradeID INT PRIMARY KEY,
  StudentID INT,
  CourseID INT,
  Grade DECIMAL(3,2),
  FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
  FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

CREATE TABLE Attendance (
  AttendanceID INT PRIMARY KEY,
  StudentID INT,
  CourseID INT,
  AttendanceDate DATE,
  attendanceStatus BOOLEAN,
  FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
  FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

INSERT INTO Students (StudentID, FirstName, LastName, Email, DateOfBirth, Address) 
VALUES 
(1, 'John', 'Doe', 'john@example.com', '2000-01-01', '123 Main St'),
(2, 'Jane', 'Doe', 'jane@example.com', '2001-01-01', '456 Main St'),
(3, 'Bob', 'Smith', 'bob@example.com', '2002-01-01', '789 Main St');

INSERT INTO Courses (CourseID, CourseName, CourseDescription, Credits) 
VALUES 
(1, 'Math', 'Math course', 3),
(2, 'Science', 'Science course', 4),
(3, 'English', 'English course', 3);

INSERT INTO Grades (GradeID, StudentID, CourseID, Grade) 
VALUES 
(1, 1, 1, 85.00),
(2, 1, 2, 90.00),
(3, 2, 1, 80.00),
(4, 2, 3, 95.00),
(5, 3, 1, 70.00),
(6, 3, 2, 85.00);

INSERT INTO Attendance (AttendanceID, StudentID, CourseID, AttendanceDate, attendanceStatus) 
VALUES 
(1, 1, 1, '2022-01-01', TRUE),
(2, 1, 2, '2022-01-02', TRUE),
(3, 2, 1, '2022-01-03', FALSE),
(4, 2, 3, '2022-01-04', TRUE),
(5, 3, 1, '2022-01-05', TRUE),
(6, 3, 2, '2022-01-06', TRUE);

SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Grades;
SELECT * FROM Attendance;

SELECT Students.StudentID, Students.FirstName, Students.LastName, Grades.Grade 
FROM Students 
JOIN Grades ON Students.StudentID = Grades.StudentID 
WHERE Grades.Grade > 85.00;

SELECT Courses.CourseID, Courses.CourseName, Attendance.attendanceStatus 
FROM Courses 
JOIN Attendance ON Courses.CourseID = Attendance.CourseID 
WHERE Attendance.attendanceStatus = TRUE;

SELECT Students.StudentID, Students.FirstName, Students.LastName, AVG(Grades.Grade) AS AverageGrade 
FROM Students 
JOIN Grades ON Students.StudentID = Grades.StudentID 
GROUP BY Students.StudentID 
ORDER BY AverageGrade DESC;

SELECT Courses.CourseID, Courses.CourseName, COUNT(Attendance.AttendanceID) AS AttendanceCount 
FROM Courses 
JOIN Attendance ON Courses.CourseID = Attendance.CourseID 
GROUP BY Courses.CourseID 
ORDER BY AttendanceCount DESC;