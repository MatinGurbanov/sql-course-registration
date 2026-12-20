-- queries.sql
-- Sorğular. schema.sql və data.sql-dən SONRA işlədilməlidir.

-- Q1: Bütün tələbələri ada görə sıralayın (A → Z).
SELECT StudentID, StudentName, StudentEmail
FROM Student
ORDER BY StudentName ASC;

-- Q2: Krediti 4 və daha çox olan bütün kursları göstərin.
SELECT CourseCode, CourseTitle, Credits
FROM Course
WHERE Credits >= 4
ORDER BY Credits DESC, CourseCode;

-- Q3: Adı verilmiş hərflə başlayan tələbələri tapın (LIKE istifadə edin).
-- Burada "A" hərfi götürülüb.
SELECT StudentID, StudentName
FROM Student
WHERE StudentName LIKE 'A%'
ORDER BY StudentName;

-- Q4: Hər qeydiyyatı tələbənin adı, kursun adı, semestr və qiymətlə birlikdə göstərin (JOIN).
SELECT s.StudentName, c.CourseTitle, e.Semester, e.Grade
FROM Enrollment e
JOIN Student s ON e.StudentID  = s.StudentID
JOIN Course  c ON e.CourseCode = c.CourseCode
ORDER BY s.StudentName, e.Semester, c.CourseTitle;

-- Q5: Hər kursu müəllimin adı və fakültənin adı ilə birlikdə göstərin.
SELECT c.CourseCode, c.CourseTitle, i.InstructorName, d.DeptName
FROM Course c
JOIN Instructor i ON c.InstructorID = i.InstructorID
JOIN Department d ON c.DeptID       = d.DeptID
ORDER BY c.CourseCode;

-- Q6: Hər kursdakı tələbələrin sayını göstərin, 0 tələbəsi olan kurslar da daxil olmaqla
-- (LEFT JOIN + GROUP BY).
-- COUNT(DISTINCT e.StudentID): eyni kursu iki dəfə götürən tələbə bir dəfə sayılır,
-- qeydiyyatı olmayan kurs üçün isə 0 qaytarır.
SELECT c.CourseCode, c.CourseTitle, COUNT(DISTINCT e.StudentID) AS StudentCount
FROM Course c
LEFT JOIN Enrollment e ON c.CourseCode = e.CourseCode
GROUP BY c.CourseCode, c.CourseTitle
ORDER BY StudentCount DESC, c.CourseCode;

-- Q7: Hər kursun orta qiymətini göstərin, yalnız ən azı 3 tələbəsi olan kurslar üçün (HAVING).
SELECT c.CourseCode, c.CourseTitle,
       COUNT(DISTINCT e.StudentID) AS StudentCount,
       ROUND(AVG(e.Grade), 2)      AS AvgGrade
FROM Course c
JOIN Enrollment e ON c.CourseCode = e.CourseCode
GROUP BY c.CourseCode, c.CourseTitle
HAVING COUNT(DISTINCT e.StudentID) >= 3
ORDER BY AvgGrade DESC;

-- Q8: Payız 2026 semestrində 3-dən çox kurs götürən tələbələri tapın.
SELECT s.StudentID, s.StudentName, COUNT(*) AS CourseCount
FROM Enrollment e
JOIN Student s ON e.StudentID = s.StudentID
WHERE e.Semester = 'Payız 2026'
GROUP BY s.StudentID, s.StudentName
HAVING COUNT(*) > 3
ORDER BY CourseCount DESC;

-- Q9: Orta qiyməti bütün tələbələrin orta qiymətindən yüksək olan tələbələri tapın (alt sorğu).
SELECT s.StudentID, s.StudentName, ROUND(AVG(e.Grade), 2) AS AvgGrade
FROM Student s
JOIN Enrollment e ON s.StudentID = e.StudentID
GROUP BY s.StudentID, s.StudentName
HAVING AVG(e.Grade) > (SELECT AVG(Grade) FROM Enrollment)
ORDER BY AvgGrade DESC;

-- Q10: Hər tələbənin Payız 2026 semestrində götürdüyü ümumi krediti çoxdan aza doğru göstərin.
SELECT s.StudentID, s.StudentName, SUM(c.Credits) AS TotalCredits
FROM Enrollment e
JOIN Student s ON e.StudentID  = s.StudentID
JOIN Course  c ON e.CourseCode = c.CourseCode
WHERE e.Semester = 'Payız 2026'
GROUP BY s.StudentID, s.StudentName
ORDER BY TotalCredits DESC, s.StudentName;

-- Q11: UPDATE: qiymət səhv daxil edilib — bir tələbənin bir kursdakı qiymətini dəyişin.
-- S110 tələbəsinin Payız 2026-da CS101 qiyməti 55 yox, 65 olmalıdır.
UPDATE Enrollment
SET Grade = 65
WHERE StudentID = 'S110' AND CourseCode = 'CS101' AND Semester = 'Payız 2026';

-- Yoxlama: yeni qiymət
SELECT * FROM Enrollment
WHERE StudentID = 'S110' AND CourseCode = 'CS101' AND Semester = 'Payız 2026';

-- Q12: DELETE: tələbə kursdan çıxır — həmin bir qeydiyyatı silin.
-- S108 tələbəsi Payız 2026-da PHYS101 kursundan çıxır.
DELETE FROM Enrollment
WHERE StudentID = 'S108' AND CourseCode = 'PHYS101' AND Semester = 'Payız 2026';

-- Yoxlama: S108-in qalan qeydiyyatları
SELECT * FROM Enrollment
WHERE StudentID = 'S108'
ORDER BY Semester, CourseCode;
