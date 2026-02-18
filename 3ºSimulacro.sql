CREATE DATABASE BibliotecaDAM;
USE BibliotecaDAM;

CREATE TABLE socios (
socio_ID INT AUTO_INCREMENT NOT NULL,
nombre CHAR(25) NOT NULL,
email VARCHAR(50) NOT NULL UNIQUE,
fecha_alta DATE NOT NULL,
PRIMARY KEY (socio_ID)
);

CREATE TABLE libros (
isbn CHAR(13) NOT NULL,
titulo VARCHAR (25) NOT NULL,
anio_publicacion INT NOT NULL,
estado ENUM ('Disponible','Prestado'),
PRIMARY KEY (isbn)
);

INSERT INTO libros (isbn, titulo, anio_publicacion, estado) 
SELECT 'QUWEJERJTNRHT', 'El camino del caballerito', 2025, 'Disponible'
WHERE  2025 <= YEAR (curdate());

INSERT INTO libros (isbn, titulo, anio_publicacion, estado) 
SELECT 'KSHDJNEURHSBD', 'El camino del mondongo', 2026, 'Prestado'
WHERE 2026 <= YEAR (curdate());


