USE sis_db;

INSERT INTO students (name, email, gpa) VALUES
('Henry Olave', 'henry@bscs.edu', 3.5),
('Clarence Olave', 'clarence@bscs.edu', 3.8);

INSERT INTO courses (course_name, course_code, credits) VALUES
('Data Structures', 'CS101', 3),
('Algorithms', 'CS201', 4),
('Web Development', 'CS301', 3);

INSERT INTO enrollments (student_id, course_id, grade, enrollment_date) VALUES
(1, 1, 'A', '2023-09-01'),
(2, 2, 'B+', '2023-09-01');