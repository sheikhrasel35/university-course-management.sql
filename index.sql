CREATE TABLE Department (
    Department_ID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL
);

CREATE TABLE Student (
    Student_ID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Major VARCHAR(100),
    Year_of_Study INT
);

CREATE TABLE Instructor (
    Instructor_ID INT PRIMARY KEY,
    Name VARCHAR(100),
    Department_ID INT,
    Email VARCHAR(100),
    FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID)
);

CREATE TABLE Course (
    Course_ID INT PRIMARY KEY,
    Title VARCHAR(100),
    Credit_Hours INT,
    Department_ID INT,
    FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID)
);

CREATE TABLE Enrollment (
    Enrollment_ID INT PRIMARY KEY,
    Student_ID INT,
    Course_ID INT,
    Semester VARCHAR(20),
    Grade CHAR(2),
    FOREIGN KEY (Student_ID) REFERENCES Student(Student_ID),
    FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID)
);

CREATE TABLE Teaches (
    Instructor_ID INT,
    Course_ID INT,
    PRIMARY KEY (Instructor_ID, Course_ID),
    FOREIGN KEY (Instructor_ID) REFERENCES Instructor(Instructor_ID),
    FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID)
);

INSERT INTO Department VALUES (1, 'Computer Science');
INSERT INTO Department VALUES (2, 'Electrical Engineering');

INSERT INTO Student VALUES (101, 'Alice Ahmed', 'alice@example.com', 'CS', 2);
INSERT INTO Student VALUES (102, 'Bob Karim', 'bob@example.com', 'EE', 1);

INSERT INTO Instructor VALUES (201, 'Dr. Rahman', 1, 'rahman@gtu.edu');
INSERT INTO Instructor VALUES (202, 'Dr. Hossain', 2, 'hossain@gtu.edu');

INSERT INTO Course VALUES (301, 'Database Systems', 3, 1);
INSERT INTO Course VALUES (302, 'Digital Logic', 3, 2);

INSERT INTO Enrollment VALUES (401, 101, 301, 'Spring 2025', 'A');
INSERT INTO Enrollment VALUES (402, 102, 302, 'Spring 2025', 'B+');

INSERT INTO Teaches VALUES (201, 301);
INSERT INTO Teaches VALUES (202, 302);

SELECT Course.Title
FROM Enrollment
JOIN Course ON Enrollment.Course_ID = Course.Course_ID
WHERE Enrollment.Student_ID = 101;

SELECT Student.Name
FROM Enrollment
JOIN Student ON Enrollment.Student_ID = Student.Student_ID
WHERE Enrollment.Course_ID = 301;

SELECT Title
FROM Course
WHERE Department_ID = 1;

SELECT Student_ID,
       AVG(CASE Grade
           WHEN 'A' THEN 4.0
           WHEN 'B+' THEN 3.5
           WHEN 'B' THEN 3.0
           ELSE 0 END) AS GPA
FROM Enrollment
WHERE Student_ID = 101
GROUP BY Student_ID;

SELECT Instructor_ID
FROM Teaches
GROUP BY Instructor_ID
HAVING COUNT(Course_ID) > 1;
