-- Crear tabla de usuarios
CREATE TABLE usuarios (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

-- 3. Insertar usuarios
INSERT INTO usuarios (first_name, last_name, email) VALUES
('Cesar', 'Quintero', 'quintero92@example.com'),
('María', 'Gómez', 'maria.gomez@example.com'),
('Carlos', 'Pérez', 'carlos.perez@example.com');

--Crear tabla de posts
CREATE TABLE posts (
id SERIAL PRIMARY KEY,
user_id int NOT NULL REFERENCES usuarios(id),
title VARCHAR(100) NOT NULL, 
text TEXT
);

----Insertar posts

INSERT INTO posts (user_id, title, text) VALUES
(1, 'Aprendiendo SQL', 'SQL es un lenguaje de consultas estructurado...'),
(1, 'Postgres Avanzado', ' Explorando funciones y triggers en PostgreSQL...'),
(2, 'Diseño de Bases de Datos', 'Buenas practicas para modelar relaciones...'),
(3, 'Optimizacion de Consultas', 'Como mejorar el rendimiento en queries...'),
(2, 'Normalizacion', 'Explicacion de las formas normales en bases de datos...');

--Crear tabla de likes
CREATE TABLE likes(
id SERIAL PRIMARY KEY,
user_id INT NOT NULL REFERENCES usuarios(id),
post_id INT NOT NULL REFERENCES posts(id)
);

--Insertar likes
INSERT INTO likes (user_id, post_id) VALUES
(1,3),
(2,1),
(3,1),
(2,4),
(3,5);


-- Consulta: traer todos los posts con la información del usuario
SELECT u.first_name, u.last_name, u.email,  p.title, p.text
FROM posts p
JOIN usuarios u ON p.user_id = u.id;

--Consulta: traer todos los posts con la información de los usuarios que les dieron like

SELECT p.id AS post_id, p.title, autor.first_name AS autor_post, liker.first_name AS usuario_like, liker.email AS email_like
FROM posts p
JOIN usuarios autor ON p.user_id = autor.id
JOIN likes l ON p.id = l.post_id
JOIN usuarios liker ON l.user_id = liker.id;








