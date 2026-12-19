-- data.sql
-- Nümunə məlumatlar. schema.sql-dən SONRA işlədilməlidir.
-- DeptID və InstructorID SERIAL-dır: yazılış ardıcıllığına görə 1, 2, 3, ... olur.

-- Fakültələr (4)
INSERT INTO Department (DeptName, DeptBuilding) VALUES
('Kompüter elmləri', 'A korpusu'),   -- 1
('Riyaziyyat',       'C korpusu'),   -- 2
('İqtisadiyyat',     'B korpusu'),   -- 3
('Fizika',           'D korpusu');   -- 4

-- Müəllimlər (7)
INSERT INTO Instructor (InstructorName, DeptID) VALUES
('R. Həsənov',   1),   -- 1
('N. İsmayılov', 1),   -- 2
('L. Əliyeva',   2),   -- 3
('F. Quliyev',   3),   -- 4
('S. Abbasova',  4),   -- 5
('K. Rzayev',    2),   -- 6
('G. Nəsirova',  3);   -- 7

-- Kurslar (11) – CS420 kursuna heç kim yazılmayıb
INSERT INTO Course (CourseCode, CourseTitle, Credits, DeptID, InstructorID) VALUES
('CS101',   'Proqramlaşdırmaya giriş', 4, 1, 1),
('CS205',   'Verilənlər bazası',       3, 1, 2),
('CS310',   'Alqoritmlər',             4, 1, 1),
('CS420',   'Süni intellekt',          3, 1, 2),
('MATH150', 'Riyazi analiz I',         5, 2, 6),
('MATH201', 'Xətti cəbr',              3, 2, 3),
('STAT200', 'Ehtimal və statistika',   3, 2, 6),
('ECON110', 'Mikroiqtisadiyyat',       3, 3, 4),
('ECON220', 'Makroiqtisadiyyat',       3, 3, 7),
('PHYS101', 'Ümumi fizika',            4, 4, 5),
('PHYS230', 'Kvant mexanikası',        4, 4, 5);

-- Tələbələr (16) – S116 heç bir kursa yazılmayıb
INSERT INTO Student (StudentID, StudentName, StudentEmail) VALUES
('S101', 'Aysel Məmmədova',   'aysel@uni.edu'),
('S102', 'Tural Kərimov',     'tural@uni.edu'),
('S103', 'Leyla Hüseynova',   'leyla@uni.edu'),
('S104', 'Anar Əliyev',       'anar@uni.edu'),
('S105', 'Nigar Qasımova',    'nigar@uni.edu'),
('S106', 'Rəşad Babayev',     'reshad@uni.edu'),
('S107', 'Aynur Səfərova',    'aynur@uni.edu'),
('S108', 'Elvin Cəfərov',     'elvin@uni.edu'),
('S109', 'Günel Rəhimova',    'gunel@uni.edu'),
('S110', 'Kamran Vəliyev',    'kamran@uni.edu'),
('S111', 'Səbinə İsmayılova', 'sabina@uni.edu'),
('S112', 'Orxan Mustafayev',  'orxan@uni.edu'),
('S113', 'Fidan Hacıyeva',    'fidan@uni.edu'),
('S114', 'Murad Abdullayev',  'murad@uni.edu'),
('S115', 'Ayan Novruzova',    'ayan@uni.edu'),
('S116', 'Ceyhun Bağırov',    'ceyhun@uni.edu');

-- Tələbə telefonları (bəzi tələbələrin 2 nömrəsi var)
INSERT INTO StudentPhones (StudentID, Phones) VALUES
('S101', '050-111-2233'),
('S101', '055-444-5566'),
('S102', '070-222-3344'),
('S103', '051-333-4455'),
('S103', '077-666-7788'),
('S104', '050-123-4567'),
('S105', '055-234-5678'),
('S105', '070-345-6789'),
('S106', '051-456-7890'),
('S107', '077-567-8901'),
('S108', '050-678-9012'),
('S109', '055-789-0123'),
('S110', '070-890-1234'),
('S111', '051-901-2345'),
('S112', '077-012-3456'),
('S113', '050-135-7911'),
('S114', '055-246-8100'),
('S115', '070-357-9122'),
('S116', '051-468-0233');

-- Qeydiyyatlar (44): Payız 2026 – 34, Yaz 2026 – 10
-- Payız 2026-da S101, S104, S108 3-dən çox kurs götürür
INSERT INTO Enrollment (StudentID, CourseCode, Semester, Grade) VALUES
-- Payız 2026
('S101', 'CS101',   'Payız 2026', 91),
('S101', 'MATH201', 'Payız 2026', 78),
('S101', 'CS205',   'Payız 2026', 85),
('S101', 'PHYS101', 'Payız 2026', 72),
('S102', 'CS101',   'Payız 2026', 65),
('S102', 'CS205',   'Payız 2026', 88),
('S102', 'ECON110', 'Payız 2026', 70),
('S103', 'MATH201', 'Payız 2026', 95),
('S103', 'MATH150', 'Payız 2026', 89),
('S104', 'CS101',   'Payız 2026', 77),
('S104', 'CS205',   'Payız 2026', 81),
('S104', 'CS310',   'Payız 2026', 69),
('S104', 'MATH201', 'Payız 2026', 74),
('S104', 'STAT200', 'Payız 2026', 80),
('S105', 'ECON110', 'Payız 2026', 92),
('S105', 'ECON220', 'Payız 2026', 87),
('S105', 'STAT200', 'Payız 2026', 90),
('S106', 'PHYS101', 'Payız 2026', 58),
('S106', 'PHYS230', 'Payız 2026', 63),
('S106', 'MATH150', 'Payız 2026', 61),
('S107', 'CS101',   'Payız 2026', 84),
('S107', 'CS310',   'Payız 2026', 90),
('S108', 'CS205',   'Payız 2026', 73),
('S108', 'CS310',   'Payız 2026', 66),
('S108', 'MATH201', 'Payız 2026', 70),
('S108', 'PHYS101', 'Payız 2026', 68),
('S109', 'ECON110', 'Payız 2026', 79),
('S109', 'MATH150', 'Payız 2026', 83),
('S110', 'CS101',   'Payız 2026', 55),
('S110', 'PHYS101', 'Payız 2026', 60),
('S111', 'MATH201', 'Payız 2026', 98),
('S111', 'STAT200', 'Payız 2026', 94),
('S112', 'ECON220', 'Payız 2026', 71),
('S112', 'ECON110', 'Payız 2026', 67),
-- Yaz 2026
('S102', 'CS101',   'Yaz 2026', 45),   -- S102 CS101-i Payız 2026-da yenidən götürüb
('S103', 'ECON110', 'Yaz 2026', 82),
('S113', 'CS101',   'Yaz 2026', 88),
('S113', 'MATH150', 'Yaz 2026', 76),
('S114', 'PHYS101', 'Yaz 2026', 64),
('S114', 'PHYS230', 'Yaz 2026', 59),
('S115', 'CS205',   'Yaz 2026', 93),
('S115', 'STAT200', 'Yaz 2026', 85),
('S109', 'ECON220', 'Yaz 2026', 74),
('S106', 'MATH201', 'Yaz 2026', 52);
