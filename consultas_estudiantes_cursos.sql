-- Seleccionar la base de datos
USE esquema_estudiantes_cursos;

-- 1. Consulta: Crea 3 cursos nuevos
INSERT INTO cursos (nombre, created_at, updated_at) 
VALUES 
('Matemáticas', NOW(), NOW()),
('Historia', NOW(), NOW()),
('Programación', NOW(), NOW());

-- 2. Consulta: Elimina los 3 cursos que creaste
DELETE FROM cursos WHERE id IN (1, 2, 3);

-- 3. Consulta: Crea otros 3 cursos nuevos (tomarán IDs 4, 5 y 6 por el autoincremento)
INSERT INTO cursos (nombre, created_at, updated_at) 
VALUES 
('Física', NOW(), NOW()),
('Química', NOW(), NOW()),
('Biología', NOW(), NOW());

-- 4. Consulta: Crea 3 estudiantes que estén inscritos en el primer curso (curso_id = 4)
INSERT INTO estudiantes (nombre, apellido, edad, curso_id, created_at, updated_at) 
VALUES 
('Juan', 'Pérez', 20, 4, NOW(), NOW()),
('María', 'Gómez', 22, 4, NOW(), NOW()),
('Carlos', 'López', 21, 4, NOW(), NOW());

-- 5. Consulta: Crea 3 estudiantes que estén inscritos en el segundo curso (curso_id = 5)
INSERT INTO estudiantes (nombre, apellido, edad, curso_id, created_at, updated_at) 
VALUES 
('Ana', 'Torres', 23, 5, NOW(), NOW()),
('Luis', 'Ramírez', 19, 5, NOW(), NOW()),
('Sofia', 'Morales', 24, 5, NOW(), NOW());

-- 6. Consulta: Crea 3 estudiantes que estén inscritos en el tercer curso (curso_id = 6)
INSERT INTO estudiantes (nombre, apellido, edad, curso_id, created_at, updated_at) 
VALUES 
('Pedro', 'Soto', 25, 6, NOW(), NOW()),
('Laura', 'Vargas', 20, 6, NOW(), NOW()),
('Diego', 'Castro', 22, 6, NOW(), NOW());

-- 7. Consulta: Recupera todos los estudiantes que están inscritos en el primer curso
SELECT * FROM estudiantes WHERE curso_id = 4;

-- 8. Consulta: Recupera todos los estudiantes que están inscritos en el último curso
SELECT * FROM estudiantes WHERE curso_id = 6;

-- 9. Consulta: Recupera el curso del último estudiante
SELECT cursos.* 
FROM cursos 
JOIN estudiantes ON cursos.id = estudiantes.curso_id 
ORDER BY estudiantes.id DESC 
LIMIT 1;