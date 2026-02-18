CREATE DATABASE IF NOT EXISTS mecanicobdd;
USE mecanicobdd;

CREATE TABLE clientes (
cliente_id INT AUTO_INCREMENT NOT NULL,
nombre VARCHAR (15),
apellido_1 VARCHAR (15),
apellido_2 VARCHAR (15),
f_nacimiento DATE,
edad INT,
PRIMARY KEY (cliente_id)
);


CREATE TABLE telefono_servicio (
telefono INT NOT NULL,
cliente_id INT AUTO_INCREMENT NOT NULL,
PRIMARY KEY (telefono,cliente_id),
CONSTRAINT fk_clientes FOREIGN KEY (cliente_id) REFERENCES clientes(cliente_id)
);

CREATE TABLE vehiculo (
matricula VARCHAR (10) NOT NULL,
cliente_id INT AUTO_INCREMENT NOT NULL,
marca VARCHAR (10),
modelo VARCHAR (10),
potencia VARCHAR (5),
color VARCHAR (10),
PRIMARY KEY (matricula),
CONSTRAINT fk_clientes_vehiculo FOREIGN KEY (cliente_id) REFERENCES clientes(cliente_id)
);


CREATE TABLE incidencias (
incidencia_id INT AUTO_INCREMENT NOT NULL,
matricula VARCHAR (10),
fecha_entrada DATE,
fecha_inicio DATE,
fecha_fin DATE,
fecha_salida DATE,
estado ENUM ('Pendiente','Resuelto','No resuelto'),
coste_total INT,
PRIMARY KEY (incidencia_id),
CONSTRAINT fk_matricula_incidencias FOREIGN KEY (matricula) REFERENCES vehiculo (matricula)
);

CREATE TABLE empleado (
empleado_id INT AUTO_INCREMENT NOT NULL,
nombre VARCHAR (10),
apellido_1 VARCHAR (10),
apellido_2 VARCHAR (10),
f_nacimiento DATE,
edad INT,
telefono INT,
salario INT,
PRIMARY KEY (empleado_id)
);

CREATE TABLE incidencia_empleado (
incidencia_id INT  NOT NULL,
empleado_id INT  NOT NULL,
fecha DATE,
hora TIME,
PRIMARY KEY (incidencia_id,empleado_id,fecha),
CONSTRAINT fk_incidencia_empleado_i FOREIGN KEY (incidencia_id) REFERENCES incidencias (incidencia_id),
CONSTRAINT fk_incidencia_empleado_e FOREIGN KEY (empleado_id) REFERENCES empleado (empleado_id)
);

CREATE TABLE servicio (
servicio_id INT AUTO_INCREMENT NOT NULL,
nombre VARCHAR (10),
descripcion VARCHAR (150),
prioridad ENUM ('ALTA','BAJA'),
precio INT ,
duracion_estimada VARCHAR (3),
PRIMARY KEY (servicio_id)
);

CREATE TABLE incidencia_servicio (
incidencia_id INT NOT NULL,
servicio_id INT NOT NULL,
PRIMARY KEY (incidencia_id, servicio_id),
CONSTRAINT incidencia_servicio_i FOREIGN KEY (incidencia_id) REFERENCES incidencias (incidencia_id),
CONSTRAINT incidencia_servicio_s FOREIGN KEY (servicio_id) REFERENCES servicio (servicio_id)
);

DROP DATABASE mecanicobdd;