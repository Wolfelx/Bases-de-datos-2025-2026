SELECT * FROM clientes
WHERE apellido_1 LIKE '%ez' OR apellido_2 LIKE '%ez';

SELECT * FROM vehiculos
WHERE marca LIKE 'F%' OR marca LIKE 'N%';

SELECT * FROM clientes
WHERE apellido1 OR apellido_2 IN ('López', 'Gómez', 'Torres', 'Ramos', 'Gil', 'Rojas');

SELECT * FROM clientes
WHERE apellido_1 OR apellido_2 NOT IN ('López', 'Gómez', 'Torres', 'Ramos', 'Gil', 'Rojas');

SELECT * FROM vehiculos
WHERE matricula LIKE '67%';

SELECT * FROM incidencias
WHERE fecha_entrada  ('2024');

SELECT * FROM incidencias
WHERE fecha_entrada AND fecha_entrega > 5;


SELECT * FROM clientes
INNER JOIN vehiculos ON clientes.cliente_id = vehiculos.cliente
JOIN incidencias ON incidencias.matricula = vehiculos.matricula;

-- Muestra los mecanicos (nombres y apellidos, y la incidencia_id) y que incidencias han atendido

SELECT nombre ,apellido_1, apellido_2, incidencia FROM mecanicos 
INNER JOIN mecanicosincidencias ON mecanicos.mecanico_id = mecanicosincidencias.mecanico

-- Muestra los vehiculos (matricula) y los mecanicos (nombre y apellidos) que los han atentido.
USE mecanicodb;

SELECT matricula, nombre, apellido_1, apellido_2 count (matricula) as total_coches FROM mecanicos
INNER JOIN mecanicosincidencias ON mecanicosincidencias.mecanico = mecanicos.mecanico_id
JOIN incidencias ON incidencias.incidencia_id = mecanicosincidencias.incidencia
GROUP BY nombre, apellido_1, apellido_2
ORDER BY total_coches desc limit 4;

-- Top 10 de mecanicos que mas incidencias han atentido

SELECT mecanico_id, nombre, apellido_1, apellido_2, count(*) as total_inci FROM mecanicos
INNER JOIN mecanicosincidencias ON mecanico = mecanico_id
JOIN incidencias ON incidencia_id = incidencia
GROUP BY mecanico_id, nombre, apellido_1, apellido_2
ORDER BY total_inci DESC;
 

