-- Cambiar a la base de datos
USE mecanicoDB;

-- Insertar clientes (30 clientes)
INSERT INTO clientes (nombre, apellido_1, apellido_2, fecha_nacimiento, edad) VALUES
('Juan', 'Pérez', 'López', '1985-03-15', 39),
('María', 'García', 'Martínez', '1990-12-25', 33),
('Luis', 'Fernández', 'Hernández', '1978-07-11', 46),
('Ana', 'López', 'Gómez', '1989-11-20', 34),
('Carlos', 'Rodríguez', 'Sánchez', '1995-02-14', 29),
('Elena', 'Martínez', 'Díaz', '2000-10-05', 23),
('Pedro', 'Moreno', 'Alonso', '1997-11-19', 26),
('Carmen', 'Hernández', 'Jiménez', '1982-11-07', 41),
('Miguel', 'Gómez', 'Ruiz', '1999-02-28', 25),
('Laura', 'Díaz', 'Vargas', '1984-05-17', 40),
('Javier', 'Ramírez', 'Blanco', '1993-07-30', 31),
('Patricia', 'Torres', 'Ramos', '1987-09-12', 37),
('Fernando', 'Serrano', 'Gil', '1996-11-06', 27),
('Isabel', 'Vega', 'Navarro', '1981-05-22', 43),
('Rafael', 'Castillo', 'Ortega', '2002-05-01', 22),
('Gloria', 'Rubio', 'Mendoza', '1979-12-15', 44),
('José', 'Marín', 'Pérez', '1994-08-18', 30),
('Beatriz', 'Soto', 'Campos', '1993-05-29', 31),
('Antonio', 'Medina', 'Vidal', '1986-02-09', 38),
('Marta', 'Reyes', 'Molina', '1997-10-30', 26),
('Rosa', 'Álvarez', 'Delgado', '2003-11-03', 21),
('Héctor', 'Ortiz', 'Aranda', '1992-12-13', 32),
('Teresa', 'Vargas', 'Pascual', '1985-05-15', 39),
('Pablo', 'Calvo', 'Paredes', '1998-12-02', 25),
('Nuria', 'Carrillo', 'Santos', '1983-05-05', 41),
('Raúl', 'Bueno', 'Benítez', '1995-06-20', 29),
('Sara', 'Guzmán', 'Morales', '2000-02-14', 24),
('Alberto', 'Cruz', 'Rojas', '1986-08-22', 38),
('Eva', 'Núñez', 'Ortiz', '1994-10-10', 30),
('Víctor', 'Herrera', 'Ponce', '2001-07-17', 23);


-- Insertar teléfonos (un teléfono por cliente)
INSERT INTO telefonos (cliente, telefono) VALUES
(1, 666555444), (2, 665544333), (3, 664433222), (4, 663322111), (5, 662211000),
(6, 661100999), (7, 660009888), (8, 669888777), (9, 668777666), (10, 667666555),
(11, 666555444), (12, 665544333), (13, 664433222), (14, 663322111), (15, 662211000),
(16, 661100999), (17, 660009888), (18, 669888777), (19, 668777666), (20, 667666555),
(21, 666555444), (22, 665544333), (23, 664433222), (24, 663322111), (25, 662211000),
(26, 661100999), (27, 660009888), (28, 669888777), (29, 668777666), (30, 667666555);

-- Insertar vehículos (40 vehículos)
INSERT INTO vehiculos (matricula, cliente, marca, modelo, fecha_matriculacion) VALUES
('1234ABC', 1, 'Toyota', 'Corolla', '2010-06-15'),
('5678DEF', 2, 'Honda', 'Civic', '2015-09-20'),
('9101GHI', 3, 'Ford', 'Focus', '2012-03-10'),
('1213JKL', 4, 'Volkswagen', 'Golf', '2017-01-25'),
('1415MNO', 5, 'Nissan', 'Altima', '2020-11-10'),
('1617PQR', 6, 'Hyundai', 'Elantra', '2013-08-12'),
('1819STU', 7, 'Kia', 'Sportage', '2019-02-28'),
('2021VWX', 8, 'Chevrolet', 'Malibu', '2011-05-17'),
('2223YZA', 9, 'Mazda', '3', '2014-07-22'),
('2425BCD', 10, 'Subaru', 'Outback', '2018-09-30'),
('2627EFG', 11, 'BMW', '320i', '2022-03-01'),
('2829HIJ', 12, 'Audi', 'A4', '2021-11-15'),
('3031KLM', 13, 'Mercedes', 'C-Class', '2010-04-07'),
('3233NOP', 14, 'Jeep', 'Wrangler', '2015-10-10'),
('3435QRS', 15, 'Volvo', 'XC60', '2017-12-22'),
('3637TUV', 16, 'Tesla', 'Model 3', '2023-01-01'),
('3839WXY', 17, 'Porsche', '911', '2018-08-18'),
('4041ZAB', 18, 'Lexus', 'RX350', '2016-03-12'),
('4243CDE', 19, 'Ferrari', '488', '2020-10-05'),
('4445FGH', 20, 'Toyota', 'RAV4', '2011-06-30');

-- Insertar los 20 vehículos restantes
INSERT INTO vehiculos (matricula, cliente, marca, modelo, fecha_matriculacion) VALUES
('4546IJK', 21, 'Seat', 'Ibiza', '2016-04-18'),
('4748LMN', 22, 'Renault', 'Clio', '2014-09-07'),
('4950OPQ', 23, 'Peugeot', '208', '2018-11-12'),
('5152RST', 24, 'Citroën', 'C3', '2015-02-14'),
('5354UVW', 25, 'Opel', 'Corsa', '2017-05-20'),
('5556XYZ', 26, 'Fiat', 'Panda', '2013-06-30'),
('5758ABC', 27, 'Hyundai', 'i30', '2020-01-10'),
('5960DEF', 28, 'Kia', 'Rio', '2019-03-22'),
('6162GHI', 29, 'Chevrolet', 'Spark', '2018-07-18'),
('6364JKL', 30, 'Mazda', 'CX-5', '2021-08-15'),
('6566MNO', 1, 'Toyota', 'Yaris', '2019-10-25'),
('6768PQR', 2, 'Honda', 'Jazz', '2017-12-10'),
('6970STU', 3, 'Ford', 'Fiesta', '2020-09-05'),
('7172VWX', 4, 'Volkswagen', 'Passat', '2018-04-13'),
('7374YZA', 5, 'Nissan', 'Qashqai', '2021-11-01'),
('7576BCD', 6, 'Subaru', 'Forester', '2019-02-25'),
('7778EFG', 7, 'BMW', 'X3', '2020-06-07'),
('7979HIJ', 8, 'Audi', 'Q5', '2022-03-30'),
('8081KLM', 9, 'Mercedes', 'GLE', '2019-12-19'),
('8283NOP', 10, 'Jeep', 'Cherokee', '2017-07-20');

-- Hasta completar 40 vehículos con clientes distintos.



INSERT INTO mecanicos (nombre, apellido_1, apellido_2, DNI, fecha_nacimiento, edad, telefono, especialidad, salario, años_experiencia)
VALUES
('Pedro', 'Sánchez', 'Martínez', '12345678RT', '1984-05-12', 40, 611223344, 'Motores', 28000.00, 10),
('María', 'López', 'García', '23456789FS', '1986-09-20', 38, 622334455, 'Suspensión', 25000.00, 8),
('Juan', 'Fernández', 'Ruiz', '34567890MN', '1982-03-15', 42, 633445566, 'Transmisión', 30000.00, 12),
('Ana', 'Hernández', 'Soto', '45678901TR', '1990-07-01', 34, 644556677, 'Frenos', 22000.00, 6),
('Carlos', 'Pérez', 'Mendoza', '56789012PL', '1979-11-22', 45, 655667788, 'Eléctrica', 35000.00, 15),
('Carmen', 'Torres', 'Navarro', '67890123GV', '1985-01-30', 39, 666778899, 'Diagnóstico', 24000.00, 9),
('Luis', 'Gómez', 'Ramírez', '78901234KS', '1993-02-10', 31, 677889900, 'Carrocería', 20000.00, 5),
('Marta', 'Díaz', 'Ortega', '89012345BR', '1988-12-05', 35, 688990011, 'Pintura', 23000.00, 7),
('José', 'Vega', 'Reyes', '90123456NP', '1996-04-18', 28, 699100122, 'Aire Acondicionado', 18500.00, 4),
('Elena', 'Castillo', 'Vidal', '11223344TX', '1983-08-27', 41, 610221334, 'Revisiones Generales', 27000.00, 11);


-- Insertar servicios (20 servicios)
INSERT INTO servicios (nombre, coste) VALUES
('Cambio de Aceite', 50), ('Cambio de Filtro', 30), ('Revisión General', 100),
('Cambio de Neumáticos', 200), ('Alineación', 70), ('Reparación de Frenos', 150),
('Diagnóstico', 40), ('Cambio de Batería', 120), ('Pintura Exterior', 300),
('Limpieza Interior', 80), ('Cambio de Correa', 180), ('Reparación de Transmisión', 500),
('Revisión de Motor', 400), ('Cambio de Amortiguadores', 250), ('Revisión Eléctrica', 100),
('Revisión Aire Acondicionado', 70), ('Cambio de Escobillas', 20),
('Reparación de Faros', 90), ('Cambio de Radiador', 320), ('Revisión Sistema de Escape', 150);

-- Insertar incidencias (30 órdenes)
INSERT INTO incidencias (matricula, fecha_entrada, fecha_entrega) VALUES
('1234ABC', '2024-12-01', '2024-12-03'), ('5678DEF', '2024-12-01', '2024-12-02'),
('9101GHI', '2024-11-30', '2024-12-02');

-- Insertar incidencias restantes
INSERT INTO incidencias (matricula, fecha_entrada, fecha_entrega) VALUES
('1234ABC', '2024-12-01', '2024-12-03'), -- Primera orden (ya existente para este vehículo)
('5678DEF', '2024-12-01', '2024-12-02'), -- Primera orden (ya existente)
('9101GHI', '2024-11-30', '2024-12-02'), -- Primera orden (ya existente)
-- Órdenes para los vehículos restantes (asegurando al menos 1 por vehículo)
('1213JKL', '2024-12-01', '2024-12-04'),
('1415MNO', '2024-12-02', '2024-12-05'),
('1617PQR', '2024-12-03', '2024-12-06'),
('1819STU', '2024-12-04', '2024-12-07'),
('2021VWX', '2024-12-05', '2024-12-08'),
('2223YZA', '2024-12-06', '2024-12-09'),
('2425BCD', '2024-12-07', '2024-12-10'),
('2627EFG', '2024-12-08', '2024-12-11'),
('2829HIJ', '2024-12-09', '2024-12-12'),
('3031KLM', '2024-12-10', '2024-12-13'),
('3233NOP', '2024-12-11', '2024-12-14'),
('3435QRS', '2024-12-12', '2024-12-15'),
('3637TUV', '2024-12-13', '2024-12-16'),
('3839WXY', '2024-12-14', '2024-12-17'),
('4041ZAB', '2024-12-15', '2024-12-18'),
('4243CDE', '2024-12-16', '2024-12-19'),
('4445FGH', '2024-12-17', '2024-12-20'),
('4546IJK', '2024-12-18', '2024-12-21'),
('4748LMN', '2024-12-19', '2024-12-22'),
('4950OPQ', '2024-12-20', '2024-12-23'),
('5152RST', '2024-12-21', '2024-12-24'),
('5354UVW', '2024-12-22', '2024-12-25'),
('5556XYZ', '2024-12-23', '2024-12-26'),
('5758ABC', '2024-12-24', '2024-12-27'),
('5960DEF', '2024-12-25', '2024-12-28'),
('6162GHI', '2024-12-26', '2024-12-29'),
('6364JKL', '2024-12-27', '2024-12-30'),
-- Vehículos con múltiples órdenes (al menos 5)
('1234ABC', '2024-11-15', '2024-11-17'),
('1234ABC', '2024-10-01', '2024-10-03'),
('5678DEF', '2024-11-01', '2024-11-03'),
('5678DEF', '2024-09-01', '2024-09-03'),
('9101GHI', '2024-08-01', '2024-08-03'),
('9101GHI', '2024-07-01', '2024-07-03'),
('1617PQR', '2024-05-01', '2024-05-03'),
('1617PQR', '2024-04-01', '2024-04-03'),
('2223YZA', '2024-03-01', '2024-03-03'),
('2223YZA', '2024-02-01', '2024-02-03');


-- Relacionar servicios y mecánicos con las órdenes
-- INSERT INTO serviciosPorOrdenDeTrabajo (orden_id, servicio_id) VALUES
-- (1, 1), (1, 2), (2, 3), (3, 4); -- Hasta asociar servicios a todas las órdenes.

-- Asignar servicios a órdenes de trabajo
INSERT INTO serviciosIncidencias (incidencia_id, servicio_id) VALUES
-- Órdenes con 1 servicio
(1, 1), (2, 2), (3, 3), (4, 4), (5, 5), 
(6, 6), (7, 7), (8, 8), (9, 9), (10, 10),

-- Órdenes con 2 servicios
(11, 1), (11, 2), (12, 3), (12, 4), 
(13, 5), (13, 6), (14, 7), (14, 8),

-- Órdenes con 3 servicios
(15, 1), (15, 2), (15, 3), (16, 4), (16, 5), (16, 6), 
(17, 7), (17, 8), (17, 9), (18, 10), (18, 11), (18, 12),

-- Órdenes con 4 servicios
(19, 1), (19, 2), (19, 3), (19, 4), (20, 5), (20, 6), 
(20, 7), (20, 8), (21, 9), (21, 10), (21, 11), (21, 12),

-- Órdenes con 5 servicios
(22, 1), (22, 2), (22, 3), (22, 4), (22, 5), 
(23, 6), (23, 7), (23, 8), (23, 9), (23, 10),

-- Distribución mixta para las órdenes restantes
(24, 1), (24, 6), (24, 11), -- 3 servicios
(25, 2), (25, 7), -- 2 servicios
(26, 3), -- 1 servicio
(27, 4), (27, 5), (27, 6), -- 3 servicios
(28, 7), (28, 8), -- 2 servicios
(29, 9), (29, 10), (29, 11), (29, 12), -- 4 servicios
(30, 13), (30, 14), (30, 15), (30, 16), (30, 17); -- 5 servicios


-- INSERT INTO mecanicosPorOrdenDeTrabajo (mecanico, orden, fecha, horas) VALUES
-- (1, 1, '2024-12-01', 5), (2, 2, '2024-12-02', 4), (3, 3, '2024-12-01', 6); -- Completar para todas las órdenes.

-- Asignar mecánicos a las órdenes de trabajo
INSERT INTO mecanicosIncidencias (mecanico, incidencia, fecha, horas) VALUES
-- Órdenes 1 a 10: Cada orden tiene 1 mecánico
(1, 1, '2024-12-01', 5), 
(2, 2, '2024-12-02', 4), 
(3, 3, '2024-12-01', 6), 
(4, 4, '2024-12-03', 4), 
(5, 5, '2024-12-04', 5), 
(6, 6, '2024-12-05', 4), 
(7, 7, '2024-12-06', 3), 
(8, 8, '2024-12-07', 5), 
(9, 9, '2024-12-08', 4), 
(10, 10, '2024-12-09', 6),

-- Órdenes 11 a 18: Algunas órdenes tienen 2 mecánicos
(1, 11, '2024-12-10', 4), (2, 11, '2024-12-10', 3),  -- Orden 11 con 2 mecánicos
(3, 12, '2024-12-11', 5), (4, 12, '2024-12-11', 4),
(5, 13, '2024-12-12', 4), (6, 13, '2024-12-12', 5),  -- Orden 13 con 2 mecánicos
(7, 14, '2024-12-12', 5), (8, 14, '2024-12-12', 4),
(9, 15, '2024-12-13', 6), (10, 15, '2024-12-13', 5), -- Orden 15 con 2 mecánicos
(1, 16, '2024-12-13', 4), (2, 16, '2024-12-13', 3), -- Orden 16 con 2 mecánicos
(3, 17, '2024-12-14', 5), (4, 17, '2024-12-14', 6), -- Orden 17 con 2 mecánicos
(5, 18, '2024-12-14', 4), (6, 18, '2024-12-14', 5),

-- Órdenes 19 a 23: Algunas órdenes tienen 3 mecánicos
(1, 19, '2024-12-15', 4), (2, 19, '2024-12-15', 5), (3, 19, '2024-12-15', 6),  -- Orden 19 con 3 mecánicos
(4, 20, '2024-12-15', 4), (5, 20, '2024-12-15', 5), (6, 20, '2024-12-15', 4),  -- Orden 20 con 3 mecánicos
(7, 21, '2024-12-16', 4), (8, 21, '2024-12-16', 6), (9, 21, '2024-12-16', 5),  -- Orden 21 con 3 mecánicos
(10, 22, '2024-12-16', 5), (1, 22, '2024-12-16', 4), (2, 22, '2024-12-16', 5),  -- Orden 22 con 3 mecánicos
(3, 23, '2024-12-16', 4), (4, 23, '2024-12-16', 5), (5, 23, '2024-12-16', 6),  -- Orden 23 con 3 mecánicos

-- Órdenes 24 a 30: Algunas órdenes tienen 4 mecánicos, otras 1, 2 o 3
(1, 24, '2024-12-17', 5), (2, 24, '2024-12-17', 6), (3, 24, '2024-12-17', 5), (4, 24, '2024-12-17', 4),  -- Orden 24 con 4 mecánicos
(5, 25, '2024-12-17', 6), (6, 25, '2024-12-17', 4), (7, 25, '2024-12-17', 5), (8, 25, '2024-12-17', 5),
(1, 26, '2024-12-17', 5), (2, 26, '2024-12-17', 4),  -- Orden 26 con 2 mecánicos
(3, 27, '2024-12-17', 6), (4, 27, '2024-12-17', 4), (5, 27, '2024-12-17', 5),  -- Orden 27 con 3 mecánicos
(1, 28, '2024-12-18', 5), (2, 28, '2024-12-18', 6),  -- Orden 28 con 2 mecánicos
(3, 29, '2024-12-18', 4), (4, 29, '2024-12-18', 5),  -- Orden 29 con 2 mecánicos
(5, 30, '2024-12-19', 6), (6, 30, '2024-12-19', 5), (7, 30, '2024-12-19', 4), (8, 30, '2024-12-19', 6);  -- Orden 30 con 4 mecánicos


