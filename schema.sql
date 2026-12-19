-- schema.sql
-- Tələbələrin kurslara qeydiyyatı – PostgreSQL
-- Əvvəlcə köhnə cədvəllər silinir (asılı cədvəllərdən başlayaraq), sonra yenidən yaradılır.

DROP TABLE IF EXISTS Enrollment;
DROP TABLE IF EXISTS StudentPhones;
DROP TABLE IF EXISTS Course;
DROP TABLE IF EXISTS Instructor;
DROP TABLE IF EXISTS Student;
DROP TABLE IF EXISTS Department;

-- Fakültələr
CREATE TABLE Department (
    DeptID       SERIAL       PRIMARY KEY,
    DeptName     VARCHAR(100) NOT NULL UNIQUE,
    DeptBuilding VARCHAR(50)  NOT NULL
);

-- Müəllimlər (hər müəllim bir fakültəyə aiddir)
CREATE TABLE Instructor (
    InstructorID   SERIAL       PRIMARY KEY,
    InstructorName VARCHAR(100) NOT NULL,
    DeptID         INT          NOT NULL,
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);

-- Kurslar (hər kurs bir fakültəyə aiddir və onu bir müəllim tədris edir)
CREATE TABLE Course (
    CourseCode   VARCHAR(10)  PRIMARY KEY,
    CourseTitle  VARCHAR(100) NOT NULL,
    Credits      INT          NOT NULL CHECK (Credits BETWEEN 1 AND 6),
    DeptID       INT          NOT NULL,
    InstructorID INT          NOT NULL,
    FOREIGN KEY (DeptID)       REFERENCES Department(DeptID),
    FOREIGN KEY (InstructorID) REFERENCES Instructor(InstructorID)
);

-- Tələbələr
CREATE TABLE Student (
    StudentID    VARCHAR(10)  PRIMARY KEY,
    StudentName  VARCHAR(100) NOT NULL,
    StudentEmail VARCHAR(100) NOT NULL UNIQUE
);

-- Tələbə telefonları (1NF: hər nömrə ayrı sətirdə)
CREATE TABLE StudentPhones (
    StudentID VARCHAR(10) NOT NULL,
    Phones    VARCHAR(20) NOT NULL,
    PRIMARY KEY (StudentID, Phones),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID)
);

-- Qeydiyyatlar (tələbə <-> kurs çox-çox əlaqəsi)
-- Mürəkkəb PK eyni tələbənin eyni semestrdə eyni kursa iki dəfə yazılmasının qarşısını alır
CREATE TABLE Enrollment (
    StudentID  VARCHAR(10) NOT NULL,
    CourseCode VARCHAR(10) NOT NULL,
    Semester   VARCHAR(20) NOT NULL,
    Grade      INT CHECK (Grade BETWEEN 0 AND 100),
    PRIMARY KEY (StudentID, CourseCode, Semester),
    FOREIGN KEY (StudentID)  REFERENCES Student(StudentID),
    FOREIGN KEY (CourseCode) REFERENCES Course(CourseCode)
);
