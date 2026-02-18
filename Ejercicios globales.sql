USE valenciabikedb;

-- Crea una nueva tabla con los datos del usuario y el numero de viajes que ha realizado


CREATE TABLE nueva_tabla AS 
	SELECT u.*, count(v.viaje_ID) AS Total_viajes FROM usuarios AS u 
	INNER JOIN viajes AS v ON u.usuario_ID = v.usuario
	GROUP BY u.usuario_ID;
    


-- restamos bicicletas de una estacion y se la añadimos a otra 

START TRANSACTION;

SELECT * FROM estaciones;

UPDATE Bicicletas SET estacion_actual = 2
WHERE estacion_actual = 1 AND estado = 'disponible'
ORDER BY matricula LIMIT 5;
SAVEPOINT antes_estaciones;

UPDATE estaciones SET bicis_actuales = bicis_actuales - 5, huecos = capacidad - (bicis_actuales - 5)
WHERE estacion_ID = 1 AND bicis_actuales >= 5;

UPDATE estaciones SET bicis_actuales = bicis_actuales + 5, huecos = capacidad - (bicis_actuales + 5)
WHERE estacion_ID = 2 AND bicis_actuales + 5 <= capacidad;

ROLLBACK TO antes_estaciones;
COMMIT;


SELECT @@autocommit;
-- ------------------------

USE  tarragonabikedbexm;





-- 1.  Usuarios cuyos viajes son todos más largos de 43 minutos.

SELECT u.usuario_ID FROM usuarios u
WHERE EXISTS ( SELECT * FROM viajes v
    WHERE v.usuario = u.usuario_ID
) AND NOT EXISTS ( SELECT * FROM viajes v
    WHERE v.usuario = u.usuario_ID AND v.duracion <= 43);

-- 2. Top 20 estaciones (toda la info de cada estacion) con mas anclajes (desde donde se han iniciado más viajes).

SELECT e.* FROM estaciones AS e
INNER JOIN viajes AS v ON v.estacion_origen = e.estacion_ID
GROUP BY e.estacion_ID
ORDER BY count(*) DESC LIMIT 20;

-- 3. Usando la vista anterior muestra el estacion_ID, capacidad y dirección del top 10 de estaciones con más desanclajes.

CREATE OR REPLACE VIEW top_10_estaciones_desanclajes AS

SELECT DISTINCT e.estacion_ID, e.direccion, e.capacidad, count(*) AS total_desanclajes FROM estaciones AS e
JOIN viajes AS v ON v.estacion_origen = e.estacion_ID
GROUP BY e.estacion_ID, e.direccion, e.capacidad;

SELECT DISTINCT * FROM top_10_estaciones_desanclajes
ORDER BY total_desanclajes DESC LIMIT 10;
    