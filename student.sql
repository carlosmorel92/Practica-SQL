-- Tarea 1: Seleccionar todos los estudiantes ordenados por nombre
SELECT * 
FROM students
ORDER BY name ASC;

-- Tarea 2: Estudiantes cuyo nombre contiene "García"
SELECT * 
FROM students
WHERE name LIKE '%García%';

-- Tarea 3: Nombre y email ordenados por fecha (más recientes primero)
SELECT name, email 
FROM students
ORDER BY created_at DESC;
