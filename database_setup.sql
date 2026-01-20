-- Haramaya University School Management System Database Setup
-- Run this script in PostgreSQL to create the required tables

-- Create database (run this first if database doesn't exist)
-- CREATE DATABASE school_management;

-- Connect to the database and run the following:

-- Students table
CREATE TABLE IF NOT EXISTS students (
    id SERIAL PRIMARY KEY,
    student_id VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(100) NOT NULL,
    grade VARCHAR(20) NOT NULL,
    section VARCHAR(10),
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Teachers table
CREATE TABLE IF NOT EXISTS teachers (
    id SERIAL PRIMARY KEY,
    teacher_id VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(100) NOT NULL,
    education_level VARCHAR(100),
    course VARCHAR(100),
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Courses table
CREATE TABLE IF NOT EXISTS courses (
    id SERIAL PRIMARY KEY,
    course_id VARCHAR(50) UNIQUE NOT NULL,
    course_name VARCHAR(100) NOT NULL,
    teacher_id VARCHAR(50),
    credits INTEGER DEFAULT 3,
    grade_level VARCHAR(20), -- Added for student course filtering
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id)
);

-- Marks table
CREATE TABLE IF NOT EXISTS marks (
    id SERIAL PRIMARY KEY,
    student_id VARCHAR(50),
    course_id VARCHAR(50),
    mark DECIMAL(5,2),
    grade_letter VARCHAR(2),
    semester VARCHAR(20),
    academic_year VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- Insert sample data for testing
INSERT INTO students (student_id, name, grade, section, username, password) VALUES
('STU001', 'Ahmed Hassan', '10', 'A', 'ahmed.hassan', 'password123'),
('STU002', 'Fatima Ali', '11', 'B', 'fatima.ali', 'password123'),
('STU003', 'Mohammed Ibrahim', '12', 'A', 'mohammed.ibrahim', 'password123')
ON CONFLICT (student_id) DO NOTHING;

INSERT INTO teachers (teacher_id, name, education_level, course, username, password) VALUES
('TEA001', 'Dr. Sarah Johnson', 'PhD in Mathematics', 'Mathematics', 'sarah.johnson', 'teacher123'),
('TEA002', 'Prof. David Wilson', 'MSc in Physics', 'Physics', 'david.wilson', 'teacher123'),
('TEA003', 'Ms. Lisa Brown', 'BA in English', 'English', 'lisa.brown', 'teacher123')
ON CONFLICT (teacher_id) DO NOTHING;

INSERT INTO courses (course_id, course_name, teacher_id, credits, grade_level) VALUES
('MATH101', 'Advanced Mathematics', 'TEA001', 4, '10'),
('PHYS101', 'General Physics', 'TEA002', 3, '10'),
('ENG101', 'English Literature', 'TEA003', 3, '10'),
('MATH201', 'Calculus I', 'TEA001', 4, '11'),
('PHYS201', 'Modern Physics', 'TEA002', 3, '11'),
('ENG201', 'Advanced English', 'TEA003', 3, '11'),
('MATH301', 'Calculus II', 'TEA001', 4, '12'),
('PHYS301', 'Quantum Physics', 'TEA002', 3, '12'),
('ENG301', 'World Literature', 'TEA003', 3, '12')
ON CONFLICT (course_id) DO NOTHING;

-- Create indexes for better performance
CREATE INDEX IF NOT EXISTS idx_students_username ON students(username);
CREATE INDEX IF NOT EXISTS idx_teachers_username ON teachers(username);
CREATE INDEX IF NOT EXISTS idx_marks_student ON marks(student_id);
CREATE INDEX IF NOT EXISTS idx_marks_course ON marks(course_id);

-- Insert sample marks data
INSERT INTO marks (student_id, course_id, mark, grade_letter, semester, academic_year) VALUES
('STU001', 'MATH101', 85.5, 'A', 'Semester 1', '2024/2025'),
('STU001', 'PHYS101', 78.0, 'B+', 'Semester 1', '2024/2025'),
('STU001', 'ENG101', 92.0, 'A+', 'Semester 1', '2024/2025'),
('STU002', 'MATH201', 88.0, 'A-', 'Semester 1', '2024/2025'),
('STU002', 'PHYS201', 82.5, 'A-', 'Semester 1', '2024/2025'),
('STU002', 'ENG201', 90.0, 'A', 'Semester 1', '2024/2025'),
('STU003', 'MATH301', 95.0, 'A+', 'Semester 1', '2024/2025'),
('STU003', 'PHYS301', 87.5, 'A-', 'Semester 1', '2024/2025'),
('STU003', 'ENG301', 89.0, 'A-', 'Semester 1', '2024/2025')
ON CONFLICT DO NOTHING;

-- Display table information
SELECT 'Students' as table_name, COUNT(*) as record_count FROM students
UNION ALL
SELECT 'Teachers' as table_name, COUNT(*) as record_count FROM teachers
UNION ALL
SELECT 'Courses' as table_name, COUNT(*) as record_count FROM courses
UNION ALL
SELECT 'Marks' as table_name, COUNT(*) as record_count FROM marks;

PRINT 'Database setup completed successfully!';