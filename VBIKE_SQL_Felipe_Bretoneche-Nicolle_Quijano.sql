-- Nicolle y Felipe
-- 22/12/2025
-- 1DAM - Bases de datos

CREATE DATABASE IF NOT EXISTS ValenciaBike;
USE ValenciaBike;


CREATE TABLE Usuarios (
  usuario INT AUTO_INCREMENT,
  nombre VARCHAR(50) NOT NULL,
  apellido1 VARCHAR(50) NOT NULL,
  apellido2 VARCHAR(50) NULL,
  fecha_nacimiento DATE NOT NULL,
  movil VARCHAR(15)NOT NULL UNIQUE,
  email VARCHAR(75),
  PRIMARY KEY (usuario)
);


CREATE TABLE Estaciones (
  estacionID INT AUTO_INCREMENT,
  direccion VARCHAR(100) NOT NULL,
  coordenadas VARCHAR(50),
  capacidad INT NOT NULL,
  bicicletas_actuales INT NOT NULL,
  huecos INT GENERATED ALWAYS AS (capacidad - bicicletas_actuales) STORED,
  PRIMARY KEY (estacionID),
  CHECK (capacidad >= 0), 
  CHECK (bicicletas_actuales >= 0),
  CHECK (bicicletas_actuales <= capacidad)
);


CREATE TABLE Zonas_interes (
  nombre VARCHAR(50) NOT NULL,
  estacionID INT NOT NULL,
  PRIMARY KEY (nombre, estacionID),
  CONSTRAINT fk_estacionID FOREIGN KEY (estacionID) REFERENCES Estaciones(estacionID) ON UPDATE CASCADE ON DELETE RESTRICT
  -- no se puede borrar una estacion si tiene zonas
);


CREATE TABLE Bicicletas (
  matricula VARCHAR(7),
  modelo VARCHAR(50) NOT NULL,
  anio_adquisicion INT NOT NULL,
  estado ENUM('Mantenimiento','Uso','Disponible') NOT NULL,
  estacion_ref INT,
  PRIMARY KEY (matricula),
  CONSTRAINT fk_estacion_ref FOREIGN KEY (estacion_ref) REFERENCES Estaciones(estacionID) ON UPDATE CASCADE ON DELETE RESTRICT
  -- no se puede borrar una bicicleta si esta en uso
);


CREATE TABLE Catalogo_tarifas (
  tarifasID INT AUTO_INCREMENT,
  nombre_tarifa VARCHAR(50) NOT NULL,
  precio DECIMAL(6,2) NOT NULL,
  PRIMARY KEY (tarifasID),
  CHECK (precio >= 0)
);

CREATE TABLE Viajes (
  viajeID INT AUTO_INCREMENT,
  usuarioID INT NOT NULL,
  matricula CHAR(7) NOT NULL,
  fecha_inicio DATETIME NOT NULL,
  fecha_fin DATETIME NOT NULL,
  duracion INT GENERATED ALWAYS AS (TIMESTAMPDIFF(MINUTE, fecha_inicio, fecha_fin)) STORED,
  estacion_origen INT NOT NULL,
  estacion_fin INT NOT NULL,
  tarifaID INT NOT NULL,
  coste DECIMAL(6,2) NOT NULL,
  PRIMARY KEY (viajeID),
  CONSTRAINT fk_viajes_usuarioID FOREIGN KEY (usuarioID) REFERENCES Usuarios(usuario) ON UPDATE CASCADE ON DELETE CASCADE ,
  -- si se borra un usuario se borran sus viajes
  CONSTRAINT fk_viajes_matricula FOREIGN KEY (matricula) REFERENCES Bicicletas(matricula) ON UPDATE CASCADE ON DELETE RESTRICT,
  -- no se puede borrar una bici si tiene viajes
  CONSTRAINT fk_viajes_est_origen FOREIGN KEY (estacion_origen) REFERENCES Estaciones(estacionID) ON UPDATE CASCADE ON DELETE RESTRICT,
  -- no se puede borrar la estacion si hay viajes
  CONSTRAINT fk_viajes_est_fin FOREIGN KEY (estacion_fin) REFERENCES Estaciones(estacionID) ON UPDATE CASCADE ON DELETE RESTRICT,
  -- igual que la estacion de origen
  CONSTRAINT fk_viajes_tarifa FOREIGN KEY (tarifaID) REFERENCES Catalogo_tarifas(tarifasID) ON UPDATE CASCADE ON DELETE RESTRICT ,
  -- no se borra una tarifa usada quedaria raro 
  CHECK (fecha_fin >= fecha_inicio),
  CHECK (coste >= 0)
);

-- Durante la creacion de tablas me di cuenta de que curdate() no se podian utilizar ahi pero en la creacion
-- de los inserts si se podria aplicar. Por ejemplo queria hacer un CHECK (anio_adquisicion <= YEAR(CURDATE()))
-- y mysql no lo permite utilizar estas funciones en este lugar.Al igual paso con las usuarios a la hora
-- de hacer un GENERATED ALWAYS AS con un timestampdiff para calcular la edad... y los mismo pero con las bicicletas, pero
-- se investigo y se probo, prueba y error hasta que se dio con la forma de que funcionara en los inserts
-- no se si en los inserts de bicicletas se podria unificar todo en vez de ir 1 a 1 para realizar el calcular cada vez
-- que se quiera calcular algo.



-- Inserts

INSERT INTO Usuarios (nombre, apellido1, apellido2, fecha_nacimiento, edad, movil, email) VALUES
('Carlos','Gomez','Lopez','2000-05-10', TIMESTAMPDIFF(YEAR,'2000-05-10',CURDATE()), '600111222','carlos@gmail.com'),
('Ana','Martinez','Lopez','1998-03-22', TIMESTAMPDIFF(YEAR,'1998-03-22',CURDATE()), '611222333','ana@gmail.com'),
('Lucia','Perez','Sanchez','2002-11-01', TIMESTAMPDIFF(YEAR,'2002-11-01',CURDATE()), '622333444','lucia@gmail.com');


INSERT INTO Estaciones (direccion, coordenadas, capacidad, bicicletas_actuales) VALUES
('Calle Colon 1','39.4699,-0.3763',20,15),
('Plaza de la Virgen','39.4740,-0.3520',25,10),
('Plaza Ayuntamiento','39.4697,-0.3774',30,28);

INSERT INTO Zonas_interes (nombre, estacionID) VALUES
('Centro',1),
('Universidades',2),
('Turistica',3);

INSERT INTO Bicicletas (matricula, modelo, anio_adquisicion, estado, estacion_ref)
SELECT * FROM (SELECT '1234ABC','Valencia ProBici',2022,'Disponible',1) AS temporal
WHERE 2022 <= YEAR(CURDATE());

INSERT INTO Bicicletas (matricula, modelo, anio_adquisicion, estado, estacion_ref)
SELECT * FROM (SELECT '5678DEF','Valencia ChiquiBici',2021,'Uso',2) AS temporal
WHERE 2021 <= YEAR(CURDATE());

INSERT INTO Bicicletas (matricula, modelo, anio_adquisicion, estado, estacion_ref)
SELECT * FROM (SELECT '9012GHI','Valencia NormalBici',2020,'Mantenimiento',3) AS temporal
WHERE 2020 <= YEAR(CURDATE());


INSERT INTO Catalogo_tarifas (nombre_tarifa, precio) VALUES
('Basica',1.50),
('Premium',0.00),
('Turistica',3.75);

INSERT INTO Viajes (usuarioID, matricula, fecha_inicio, fecha_fin, estacion_origen, estacion_fin, tarifaID, coste) VALUES
(1,'1234ABC','2025-01-10 10:00:00','2025-01-10 10:20:00',1,2,1,1.50),
(2,'5678DEF','2025-01-11 09:00:00','2025-01-11 09:45:00',2,3,3,3.75),
(3,'9012GHI','2025-01-12 18:00:00','2025-01-12 18:10:00',3,1,2,0.00);

