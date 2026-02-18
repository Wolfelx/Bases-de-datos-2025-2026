INSERT INTO clientes (cliente_id, nombre, apellido_1, apellido_2, f_nacimiento, edad)
VALUES  ('1','Felipe','Bretoneche','Polack','2000-07-05','25', curdate()- 2000),
		('2','Celia','Lopez','Lopez','1997-01-07','28', curdate() - 1997),
		('3','Wolfelx','Lkt','lkate','2015-10-15','10', curdate() - 2015);
        
INSERT INTO empleado (empleado_id, nombre, apellido_1, apellido_2, f_nacimiento, edad, telefono, salario)
VALUES  ('1','Felipe','Bretoneche','Polack','2000-07-05','25','654612212','1350'),
		('2','Chely','Lopeza','Martinez','1997-01-07','25','671267443','1350'),
		('3','Eustaquio','Gomez','Sanchez','1995-05-12','25','654612212','1150');
        
INSERT INTO incidencias (incidencia_id, matricula, fecha_entrada, fecha_inicio, fecha_fin, fecha_salida,
estado, coste_total)
VALUES  ('1','84372XTV','2025-11-01','2025-11-02','2025-11-03','2025-11-04','Resuelto','500'),
		('2','04285LKT','2025-11-02','2025-11-03','2025-11-04','2025-11-05','Resuelto','1100'),
		('3','84372XTV','2025-11-10','2025-11-11','2025-11-12','2025-11-13','Resuelto','500'),  
        ('4','94274TYY','2025-11-11','2025-11-12','2025-11-13','2025-11-14','Pendiente','50');
        
INSERT INTO servicio (servicio_id, nombre, descripcion, prioridad, precio, duracion_estimada)
VALUES  ('1','Neumaticos', 'Neumaticos gastados cambiados por unos nuevos', 'BAJA','350','6h'),
		('2','Motor', 'Fallo en el motor no arranca, revision y reparación', 'ALTA','800','48h'),
		('3','Faros', 'Faros delanteros no se encendian, se arregla la mecanica', 'BAJA','200','4h'),
		('4','Aceite','Tanque de aceite con pequeña fuga', 'BAJA','35','2h');

INSERT INTO vehiculo (matricula, cliente_id, marca, modelo, potencia, color)
VALUES  ('04285LKT','2','Ford','Mustang','15CV','Azul'),
		('84372XTV','1','Chevrolet','ZTL','45CV','Amarillo'),
        ('94274TYY','3','Toyota','Celica','20CV','Plateado');
        