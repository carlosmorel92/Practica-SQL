-- Crear base de datos
CREATE DATABASE universidad;
USE universidad;

-- Tabla students
CREATE TABLE students (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100)
);

-- Tabla courses
CREATE TABLE courses (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    credits INT
);

-- Tabla enrollments
CREATE TABLE enrollments (
    id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    grade DECIMAL(3,1),
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);

-- Datos de ejemplo
INSERT INTO students VALUES
(1, 'Ana García', 'ana@email.com'),
(2, 'Carlos López', 'carlos@email.com'),
(3, 'María Rodríguez', 'maria@email.com');

INSERT INTO courses VALUES
(1, 'Bases de Datos', 4),
(2, 'Programación', 5);

INSERT INTO enrollments VALUES
(1, 1, 1, 9.0),
(2, 2, 1, 7.5),
(3, 3, 2, 8.5);

-- Tarea 1
SELECT students.name, courses.name
FROM students
JOIN enrollments ON students.id = enrollments.student_id
JOIN courses ON enrollments.course_id = courses.id;

-- Tarea 2
SELECT students.name, courses.name, enrollments.grade
FROM students
JOIN enrollments ON students.id = enrollments.student_id
JOIN courses ON enrollments.course_id = courses.id
WHERE courses.name = 'Bases de Datos';

-- Tarea 3
SELECT courses.name, AVG(enrollments.grade) AS promedio
FROM courses
JOIN enrollments ON courses.id = enrollments.course_id
GROUP BY courses.name;

-- Tarea 4
SELECT DISTINCT students.name
FROM students
JOIN enrollments ON students.id = enrollments.student_id
WHERE enrollments.grade > 8.0;
