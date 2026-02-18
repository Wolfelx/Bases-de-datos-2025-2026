-- 1 Usuarios (residentes o turistas) que han hecho más viajes que la media de 
-- viajes por usuario 

use valenciabikedb;
-- 2. Estaciones que nunca han sido origen de ningún viaje (LEFT JOIN) 

CREATE VIEW primera_vista AS SELECT estacion_ID FROM estaciones
LEFT JOIN viajes ON estaciones.estacion_ID = viajes.estacion_origen
WHERE estacion_origen IS NULL;


-- 3. Top 5 usuarios que más duracion.

SELECT usuario, sum(Top_usuarios) AS Top_usuarios FROM viajes
GROUP BY usuario
ORDER BY Top_usuarios limit 5;

SELECT usuario, sum(duracion) AS total_duracion FROM viajes
GROUP BY usuario
ORDER BY total_duracion LIMIT 5;

-- 4. Tarifas cuya duración media de viaje supera la media global. 
SELECT tarifa, AVG(duracion) AS media_tarifa FROM viajes
GROUP BY tarifa
HAVING media_tarifa > (
    SELECT AVG(duracion) FROM viajes
);

SELECT * FROM (SELECT tarifa, AVG(duracion) AS media_tarifa FROM viajes
GROUP BY tarifa
HAVING media_tarifa > (
SELECT AVG(duracion) FROM viajes))
AS resultado
JOIN tarifas ON tarifas.tarifa_ID = resultado.tarifa;

-- 5. Estaciones con más viajes de llegada que de salida (subconsultas + JOIN) 

si una estacion tiene 30 bicis y salen 5 se queda en 25 bicis dispo lo cual
indica que ha tenido 5 viajes de salida esa estacion

en cambio si la misma estacion tiene esas 25 bicis dispo y despues recibe 2 o 3 bicis procedentes
de otra estacion habra tenido 2 viajes de llegada esa misma estacion  (27 bicis dispo)

resultado de esa estacion seria 5 de salida y 2 de llegada pues ahora lo mismo con todas
las estaciones

SELECT * FROM usuarios; -- se selecciona todos los datos de la tabla usuarios

SELECT viaje_ID FROM viajes
WHERE EXISTS duracion ;  -- se selecciona los viajes cuya duracion exista.

USE valenciabikedb;

SELECT * FROM usuarios  u 
WHERE EXISTS (SELECT * FROM viajes  v WHERE v.usuario = u.usuario_ID ) AND edad > 30;

-- Usuarios que no tengan ningun viaje (NOT EXISTS)
SELECT * FROM usuarios u 
WHERE NOT EXISTS (SELECT * FROM viajes v WHERE v.usuario = u.usuario_ID);

-- Usuarios que han hecho algún viaje de mas de 1 hora (IN)

SELECT u.usuario_ID, u.nombre FROM usuarios u
WHERE usuario_ID IN (SELECT usuario FROM viajes v WHERE time_to_sec(v.duracion) > 3600 );

-- Usuarios que no han hecho viajes largos (NOT IN)

SELECT u.usuario_ID, u.nombre FROM usuarios u
WHERE usuario_ID NOT IN (SELECT v.usuario FROM viajes v WHERE time_to_sec(v.duracion) < 3600);


-- Usuario que tienen algun viaje mas largo que alguno de los residentes (ANY)

SELECT u.usuario_ID, u.nombre FROM usuarios u 
WHERE u.usuario_ID > ANY (SELECT v.usuario FROM viajes v 
INNER JOIN residente r ON v.usuario = r.usuario
WHERE TIME_TO_SEC(v.duracion) > 3600) AND u.usuario_ID <= 150;



SELECT usuario FROM residentes;

-- Usuarios cuyos viajes son todos mayores de 10 minutos (ALL)
SELECT u.usuario_ID, u.nombre FROM usuarios AS u
WHERE u.usuario_ID > ALL (SELECT v.usuario FROM viajes AS v WHERE time_to_sec(duracion) > 600);


-- Estaciones que han sido usadas como origen 
SELECT * FROM estaciones AS e
WHERE EXISTS (SELECT v.estacion_origen FROM viajes AS v WHERE estacion_ID = estacion_origen);

SELECT * FROM estaciones AS e
WHERE e.estacion_ID = ALL (SELECT v.estacion_origen FROM viajes AS v WHERE e.estacion_ID = v.estacion_origen);

SELECT * FROM estaciones AS e 
WHERE e.estacion_ID = ANY (SELECT v.estacion_origen FROM viajes AS v WHERE e.estacion_ID = v.estacion_origen);



-- Estaciones que nunca han sido usadas (Exists)

SELECT * FROM estaciones AS e
WHERE e.estacion_ID NOT IN (SELECT e.estacion_ID FROM estaciones AS e
WHERE EXISTS ( SELECT v.estacion_origen, v.estacion_final FROM viajes AS v WHERE e.estacion_ID = v.estacion_origen OR e.estacion_ID
= v.estacion_final));
-- LETS GO



-- Usuarios que no son turistas
SELECT * FROM usuarios 
WHERE usuario_ID NOT IN (SELECT usuario FROM turista );

-- Usuarios que solo han usado una unica tarifa





-- 10. Usuarios cuyo primer viaje duró mas de 30 minutos
SELECT usuario_ID FROM usuarios u
WHERE time_to_sec((
	SELECT v.duracion FROM viajes v
    WHERE v.usuario = u.usuario_ID
    ORDER BY viaje_ID ASC
    LIMIT 1)) > 1800;
    
-- 11. Usuarios cuyo último viaje es más corto que alguno de sus viajes anterior

SELECT usuario_ID FROM usuarios u 
WHERE time_to_sec((
	SELECT duracion FROM viajes
	WHERE v.usuario = u.usuario
	ORDER BY viaje_ID DESC
	LIMIT 1)) < ;


-- 12. Usuarios cuyos viajes nunca superan 45 minutos (ALL)

SELECT usuario_ID, nombre FROM usuarios u 
WHERE usuario_ID NOT IN (
 SELECT * FROM viajes v WHERE v.usuario = u.usuario_ID AND 
 time_to_sec(duracion) <= 2700 );
 
 -- 13. Estaciones que han sido solo origen, nunca destino
 
 SELECT estacion_origen FROM viajes
 WHERE estacion_origen NOT IN ( SELECT estacion_final FROM viajes );
 
 -- 14. Bicicletas usadas en más de un viaje el mismo día

SELECT matricula FROM bicicletas b WHERE EXISTS (
	SELECT * FROM viajes );
    
-- 15. Tarifas que solo se han usado en viajes cortos (<20 min)
SELECT * FROM tarifas t  WHERE EXISTS (
	SELECT viaje_ID FROM  viajes v  WHERE time_to_sec(duracion) < 1200 AND v.tarifa = 
    t.tarifa_ID);

-- 16. Usuarios que han hecho viajes desde todas las estaciones



-- En que estacion se encuentra la bicicleta con matricula 243

SELECT * FROM estaciones AS e
INNER JOIN viajes AS v ON e.estacion_ID = v.estacion_final
WHERE matricula = 243
GROUP BY hora_fin DESC LIMIT 1 ;

-- Que modelo de bicicleta a facturado mas

SELECT b.modelo, sum(coste_total) AS facturacion FROM bicicletas AS b
INNER JOIN viajes AS v ON b.matricula = v.matricula 
GROUP BY modelo 
ORDER BY facturacion DESC
LIMIT 1;

-- Cuantos modelos hay 

SELECT count(DISTINCT modelo ) AS total FROM BICICLETAS;


-- Cuantos modelos de bicicleta ha usado cada usuario
SELECT usuario, count(DISTINCT modelo) AS Modelos_usados FROM bicicletas AS b
INNER JOIN viajes AS v ON b.matricula = v.matricula
INNER JOIN usuarios AS u ON v.usuario = u.usuario_ID
GROUP BY usuario;



-- Incidencias donde el mecanico mas experimentado trabajo mas de 3 horas
	
SELECT * FROM mecanicosincidencias
WHERE EXISTS (
		SELECT mecanico_id, MAX(años_experiencia) AS años_total_exp FROM mecanicos
		GROUP BY mecanico_id
		ORDER BY años_total_exp DESC LIMIT 3)
AND horas > 3;
        
        
        
-- Clientes que tienen mas incidencias que la media de clientes

 SELECT cliente_id FROM clientes
 INNER JOIN vehiculos AS v ON clientes.cliente_id = v.cliente
 GROUP BY cliente_id;

use valenciabikedb;

SELECT DISTINCT u.usuario_ID, u.nombre FROM usuarios AS u
INNER JOIN viajes AS v ON u.usuario_ID = v.usuario
GROUP BY u.usuario_ID, u.nombre
HAVING AVG (time_to_sec(timediff(hora_ini, hora_fin))) <
	(SELECT avg(time_to_sec(timediff(v2.hora_ini,v2.hora_fin))) FROM viajes AS v2 );


-- L Países donde existe AL MENOS un turista mayor de 50 años

 SELECT DISTINCT t.pais_origen FROM turista t
JOIN usuarios u ON u.usuario_ID = t.usuario
WHERE EXISTS (
    SELECT t2.pais_origen FROM turista t2
    JOIN usuarios u2 ON u2.usuario_ID = t2.usuario
    WHERE t2.pais_origen = t.pais_origen AND u2.edad > 50
);
   
-- M Usuarios que NO son turistas

SELECT usuario_ID FROM usuarios AS u
WHERE NOT EXISTS ( 
	SELECT usuario FROM turista AS t
    WHERE t.usuario = u.usuario_ID);

-- N) Países donde ALGÚN turista tiene menos de 18 años

SELECT pais_origen FROM turista AS t
WHERE 18 > ANY (
		SELECT u.edad FROM usuarios AS u
        INNER JOIN turista AS t2 ON u.usuario_ID = t2.usuario
        WHERE t2.usuario = t.usuario);


-- O) Países donde NO existe ningún turista menor de 25 años

SELECT DISTINCT pais_origen FROM turista AS t
WHERE NOT EXISTS (
	SELECT t2.usuario FROM turista AS t2
    INNER JOIN usuarios AS u ON t2.usuario = u.usuario_ID
    WHERE t2.pais_origen = t.pais_origen AND u.edad <=25);
    
-- P Turistas cuya edad sea menor que la de ALGÚN usuario de edad 18.

SELECT t.usuario FROM turista AS t
INNER JOIN usuarios AS u ON t.usuario = u.usuario_ID
WHERE u.edad < ANY (
	SELECT u2.edad FROM usuarios AS u2
    WHERE u2.edad = 18);
    
    
 -- 1 Crea dos usuarios con dos nombres dintintos   
CREATE USER 'Felipe'@'localhost' IDENTIFIED BY 'hola12345';

SHOW GRANTS FOR 'Felipe'@'localhost'; 

CREATE USER 'Celia'@'localhost' IDENTIFIED BY 'hola12345';

SHOW GRANTS FOR 'Celia'@'localhost';

-- 2 Crea un rol de desarrollador

CREATE ROLE 'desarrollador' ;
SHOW GRANTS FOR 'desarrollador';

-- 3 Asigna al rol desarrollador los permisos de SELECT, UPDATE de toda la BBDD de ValenciaBikeDB

GRANT SELECT, UPDATE ON valenciabikedb.* TO 'desarrollador';

-- 4 Asigna a un usuario el rol de desarrollador

GRANT 'desarrollador' TO 'Felipe'@'localhost';


-- 5 Crea otro rol de biker

CREATE ROLE 'biker';
SHOW GRANTS FOR 'biker';

-- 6 Asignale permisos de SELECT e INSERT en las tablas usuarios y viajes

GRANT SELECT, INSERT  ON valenciabikedb.usuarios  TO 'biker';
GRANT SELECT, INSERT  ON valenciabikedb.viajes  TO 'biker';

-- 7 Asignale el rol al otro usuario

GRANT 'biker' TO 'Celia'@'localhost';

