CREATE DATABASE StusentID;

CREATE TABLE Courses (
  CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    Credits INT CHECK (Credits BETWEEN 1 AND 6)
);
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Gender CHAR(1) CHECK (Gender IN ('M','F')),
    BirthDate DATE,
    Email VARCHAR(100) UNIQUE,
    CourseID INT FOREIGN KEY REFERENCES Courses(CourseID)
);
CREATE TABLE Results (
    ResultID INT PRIMARY KEY,
    StudentID INT FOREIGN KEY REFERENCES Students(StudentID),
    CourseID INT FOREIGN KEY REFERENCES Courses(CourseID),
    Grade CHAR(1) CHECK (Grade IN ('A','B','C','D','E','F')),
    ExamDate DATE
)

INSERT INTO Courses (CourseID, CourseName, Credits)
VALUES 
(1, 'Database Systems', 3),
(2, 'Control Engineering', 4),
(3, 'Software Design', 3);

INSERT INTO Students (StudentID, FirstName, LastName, Gender, BirthDate, Email, CourseID)
VALUES
(1001, 'Miriam', 'Bilham', 'F', '2001-05-14', 'miriam.bilham@gmail.com', 1),
(1002, 'Brian', 'Odhiambo', 'M', '2000-09-21', 'brian.odhiambo@gmail.com', 2),
(1003, 'Faith', 'Wanjiku', 'F', '2002-03-09', 'faith.wanjiku@gmail.com', 3);

INSERT INTO Results (ResultID, StudentID, CourseID, Grade, ExamDate)
VALUES
(1, 1001, 1, 'A', '2025-08-15'),
(2, 1002, 2, 'B', '2025-08-15'),
(3, 1003, 3, 'A', '2025-08-15');

SELECT s.StudentID, s.FirstName, s.LastName, c.CourseName, r.Grade
FROM Students s
JOIN Courses c ON s.CourseID = c.CourseID
JOIN Results r ON s.StudentID = r.StudentID;