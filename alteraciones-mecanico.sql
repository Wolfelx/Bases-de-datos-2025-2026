USE  mecanicobdd;

CREATE TABLE codigo_postal (
codigo INT NOT NULL,
localidad VARCHAR (100),
PRIMARY KEY (codigo)
);

ALTER TABLE cliente ADD COLUMN codigo_postal INT ;
ALTER TABLE empleado ADD COLUMN codigo_postal INT;

ALTER TABLE cliente
ADD CONSTRAINT fk_codigo_postal_c FOREIGN KEY (codigo_postal) REFERENCES codigo_postal (codigo);

ALTER TABLE empleado
ADD CONSTRAINT fk_codigo_postal_e FOREIGN KEY (codigo_postal) REFERENCES codigo_postal (codigo);
