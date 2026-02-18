CREATE DATABASE IF NOT EXISTS ValenciaBike;

USE ValenciaBike;

CREATE TABLE Usuarios (
usuario INT AUTO_INCREMENT NOT NULL,
nombre  VARCHAR (25) NOT NULL,
apellido_1 VARCHAR (25) NOT NULL,
apellido_2 VARCHAR (25),
fecha_nacimiento DATE NOT NULL,
edad , 
movil VARCHAR (12), 
email VARCHAR (25),
PRIMARY KEY (usuario)
);

CREATE TABLE estaciones (
estacionID INT AUTO_INCREMENT NOT NULL,
direccion VARCHAR (50) NOT NULL,
coordenadas VARCHAR (50) NOT NULL,
capacidad INT (30),
bicicletas_actuales INT NOT NULL,
huecos INT GENERATED ALWAYS AS (capacidad - bicicletas_actuales) STORED,
PRIMARY KEY (estacionID)
);




CREATE TABLE Bicicletas (
matricula VARCHAR(7) NOT NULL,
modelo VARCHAR (15),
anio_adquisicion DATE,
CHECK (anio_adquisicion <= CURDATE()),
estado VARCHAR (25),
CHECK (estado IN ('Mantenimiento', 'Uso', 'Disponible')),
estacion_ref VARCHAR (30),
CONSTRAINT fk_estacio_ref FOREIGN KEY (estaciones) REFERENCES estaciones (estacionID)
); 



