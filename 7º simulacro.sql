CREATE DATABASE InstitutoDAM;
USE InstitutoDAM;

CREATE TABLE alumnos (
id_alumno INT AUTO_INCREMENT NOT NULL,
dni VARCHAR(9) NOT NULL UNIQUE,
nombre VARCHAR(15) NOT NULL,
fecha_nacimiento DATE NOT NULL,
sexo VARCHAR(15),
CHECK (sexo IN ('Masculino', 'Femenino')),
PRIMARY KEY (id_alumno)
);

INSERT INTO alumnos (dni, nombre, fecha_nacimiento, sexo) 
SELECT '12345678Q', 'Felipe', '2027-07-05', 'Masculino'
WHERE '2027-07-05' <= current_date();


INSERT INTO alumnos (dni, nombre, fecha_nacimiento, sexo) 
SELECT '98765432A', 'Celia', CHECK (
	TIMESTAMPDIFF(YEAR, fecha_nacimiento, CURRENT_DATE()) >= 16) '1997-01-07' , 'Femenino'
WHERE '1997-01-07' <= current_date();


CREATE TABLE profesores (
id_profesor INT AUTO_INCREMENT NOT NULL,
nombre VARCHAR(15) NOT NULL,
fecha_alta DATE NOT NULL,
PRIMARY KEY (id_profesor)
);

INSERT INTO profesores (nombre, fecha_alta)
SELECT 'Julian', '2025-07-20'
WHERE '2025-07-20' <= current_date();

INSERT INTO profesores (nombre, fecha_alta)
SELECT 'Patricia', '2025-07-25'
WHERE '2025-07-25' <= current_date();

CREATE TABLE modulos (
id_modulo INT AUTO_INCREMENT NOT NULL,
nombre VARCHAR(20) NOT NULL,
horas INT NOT NULL,
id_profesor INT NOT NULL,
PRIMARY KEY (id_modulo),
CONSTRAINT fk_id_profesor_m FOREIGN KEY (id_profesor) REFERENCES profesores  (id_profesor) 
ON DELETE RESTRICT ON UPDATE CASCADE,
CHECK (horas >=0)
);

INSERT INTO modulos (nombre, horas, id_profesor) VALUES
('Programacion', 200, 1),
('Bases de datos', 180, 2);

DROP DATABASE institutodam;
