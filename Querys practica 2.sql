USE mecanicodb; 

-- 1. Obtener todos los mecánicos ordenados por apellido
SELECT mecanico_id, apellido_1, apellido_2 FROM mecanicos
ORDER BY apellido_1, apellido_2 ASC;

-- 2. Mostrar todas las incidencias entre 2025-01-01 y 2025-01-31. DUDA
SELECT incidencia_id, fecha_entrada FROM incidencias
WHERE fecha_entrada BETWEEN '2024-12-01' AND '2024-12-31';

-- 3. Listar servicios con coste mayor a 100€.

SELECT * FROM servicios
WHERE coste > 100;

-- 4. Contar cuántos mecánicos hay por especialidad. DUDA

SELECT mecanico_id, especialidad FROM mecanicos
WHERE especialidad IS NOT NULL;

-- 5. Obtener las incidencias resueltas (fecha_salida no nula).

SELECT incidencia_id, fecha_entrega FROM incidencias
WHERE fecha_entrega IS NOT NULL;

-- 6. Obtener las incidencias que tuvieron más de 3 mecánicos trabajando

SELECT  incidencia_id, count(*) AS mecanicos_currando FROM mecanicos
INNER JOIN mecanicosincidencias ON mecanico = mecanico_id
JOIN incidencias ON incidencia = incidencia_id
GROUP BY incidencia_id
HAVING mecanicos_currando >= 3;

-- 7. Total de horas trabajadas por cada mecánico.

SELECT mecanico_id,nombre,apellido_1,apellido_2, sum(horas) AS total_horas FROM mecanicosincidencias
INNER JOIN mecanicos ON mecanico_id = mecanico
GROUP BY mecanico_id,nombre,apellido_1,apellido_2;

-- 8. Listar incidencias junto con el número de servicios aplicados.

SELECT incidencia_id,servicio_id,count(*) AS total_servicios FROM serviciosincidencias
GROUP BY incidencia_id, servicio_id;

-- Cuales son las 10 marcas de coches que más incidencias han generado.
SELECT marca, COUNT(*) AS total_inci FROM vehiculos
INNER JOIN incidencias ON incidencias.matricula = vehiculos.matricula
GROUP BY marca
HAVING total_inci LIMIT 10;

-- Cuales son las 10 marcas de coches que más dinero han generado en 2024

SELECT marca, SUM(coste) AS Top_Ingresos FROM vehiculos
INNER JOIN incidencias ON incidencias.matricula = vehiculos.matricula
JOIN serviciosincidencias ON serviciosincidencias.incidencia_id = incidencias.incidencia_id
JOIN servicios ON servicios.servicio_id = serviciosincidencias.servicio_id
GROUP BY marca
ORDER BY Top_Ingresos DESC;

