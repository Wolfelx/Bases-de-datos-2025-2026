USE tarragonabikedbexm;

-- 1.  Busca en Tutorials Point una función que cambie a mayúsculas.

SELECT UPPER('hola mundo');

-- 2.- Haz una transacción para probar a cambiar a mayúsculas el nombre y los apellidos de los usuarios.

START TRANSACTION;

UPDATE usuarios 

SET nombre = upper(nombre),
 apellido_1 = upper(apellido_1), 
 apellido_2 = upper(apellido_2) WHERE usuario_ID = 1; 

SELECT * FROM usuarios;

ROLLBACK;

SELECT * FROM usuarios;


-- 3. Ejecuta ROLLBACK

ROLLBACK; -- utilizado arriba

-- 4 Cambia el nombre del ususario 24 a Antonio.

START TRANSACTION;

UPDATE usuarios

SET nombre = "Antonio" WHERE usuario_ID = 24;

SELECT * FROM usuarios
WHERE usuario_ID = 24;

COMMIT;


-- 5 Haz un descuento de la tarifa de menos de media hora de viaje de un 50% modificando el precio de la tarifa en la tabla.

START TRANSACTION;

UPDATE tarifas

SET precio = precio * 0.5 WHERE nombre LIKE  "Básica 30 min";

SELECT * FROM tarifas
WHERE tarifa_ID = 1 OR nombre LIKE "Básica 30 min";

COMMIT;

-- 6 Modifica la tabla usuarios para añadir un nuevo atributo que sea nivel y que sea tipo texto:
--   Todos los usuarios que hayan hecho más de 20 viajes tendrán un nivel 'Premium'
--   Los usuarios que han hecho entre 15 y 20 (incluido) son usuarios 'GOLD'
--   Los usuarios que han hecho entre 10 y 15 (incluido) son usuarios 'SILVER'
--   Los usuarios que han hecho entre 0  y 10 (incluido) son usuarios 'Básico'

ALTER TABLE usuarios ADD COLUMN nivel VARCHAR(25);

UPDATE usuarios AS u
SET nivel = CASE
  WHEN (SELECT COUNT(*) FROM viajes AS v WHERE v.usuario = u.usuario_ID) >= 20 THEN 'Premium'
  WHEN (SELECT COUNT(*) FROM viajes AS v WHERE v.usuario = u.usuario_ID) >= 15 THEN 'GOLD'
  WHEN (SELECT COUNT(*) FROM viajes AS v WHERE v.usuario = u.usuario_ID) >= 10 THEN 'SILVER'
  ELSE 'Básico'
END;

-- 7  Añade un atributo estado a usuario y:
--  Asígnale como estado la palabra 'Activo' si tiene algún viaje.
--  Asígnale como estado la palabra 'Inactivo' si no tiene viajes.

ALTER TABLE usuarios ADD COLUMN estado VARCHAR(25);

UPDATE usuarios AS u
SET estado = CASE
  WHEN EXISTS (SELECT * FROM viajes AS v WHERE v.usuario = u.usuario_ID) THEN 'Activo'
  ELSE 'Inactivo'
END;
-- un if/else de toda la vida como en java

-- 8 Consulta cuántos viajes no tienen bien insertada la duración del viaje

SELECT COUNT(*) AS viajes_malos FROM viajes
WHERE hora_ini IS NULL OR hora_fin IS NULL OR TIMESTAMPDIFF(SECOND, hora_ini, hora_fin) < 0
OR duracion IS NULL OR duracion <> TIMESTAMPDIFF(SECOND, hora_ini, hora_fin);

-- 9 Recalcula la duración de todos los viajes calculando la diferencia 
-- entre hora_fin y hora_ini y asignándosela a la duración del viaje. 


UPDATE viajes AS v
SET duracion = timestampdiff(SECOND, hora_ini, hora_fin) WHERE hora_ini IS NULL AND hora_fin IS NULL;
UPDATE viajes AS v2
SET duracion = timestampdiff(SECOND, hora_ini, hora_fin) WHERE hora_ini IS NULL AND hora_fin;


-- 10 Cambia el tipo de dato de estado en usuarios a boolean. Actualiza de nuevo
-- el estado a TRUE si el ususario tiene viajes y a FALSE si no tiene. 

UPDATE usuarios SET estado = NULL;

ALTER TABLE usuarios MODIFY estado BOOLEAN;

UPDATE usuarios AS u
SET estado = EXISTS (
  SELECT * FROM viajes AS v WHERE v.usuario = u.usuario_ID
);

-- 11 Actualiza la estación actual en bicicletas asumiendo que el valor que tiene
-- está mal y pensando de dónde puedes sacar la información para saber donde está la bicicleta.



