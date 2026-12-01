create database lavanderia_nobel;
use lavanderia_nobel;
 
create table usuario(
id_usuario tinyint unsigned auto_increment primary key,
tipo_de_usuario enum ("administrador", "encargado de recepcion", "encargado de ciclo de lavado y secado") not null,
tipo_de_documento enum ("CC", "PPT", "PEP", "CE", "OTRO") not null,
contrasena varchar (255) not null,
num_documento int unsigned not null unique,
nombre varchar (255) not null,
apellido varchar (255) not null,
fecha_de_nacimiento date not null,
genero enum ("femenino", "masculino", "otros") not null,
estado_civil enum ("soltero", "casado", "divorciado", "viudo") not null, 
direccion varchar (255) not null,
estado char (1) default "A" not null
);

create table cliente(
telefono int unsigned primary key,
nombre varchar (255) not null,
tipo_de_documento enum ("CC", "TI", "CE", "NIT", "PPT", "otro"),
numero_tipo_de_documento int unsigned unique,
correo_electronico_1 varchar (255),
correo_electronico_2 varchar (255),
estado char (1) default "A" not null
);

create table servicio(
id_servicio tinyint unsigned auto_increment primary key,
tipo_de_servicio enum ("lavado y secado", "planchado", "secado", "otro"),
descripcion_del_servicio varchar (255) not null,
requiere_tratamiento_de_manchas char (2) default "SI",
tiempo_estimado datetime not null,
precio_del_servicio decimal not null,
estado char (1) default "A" not null
);

create table referencia_personal(
id_usuario  tinyint unsigned  not null,
foreign key (id_usuario) references usuario (id_usuario),
nombre_referencia_personal varchar (255) not null,
parentesco_referencia_personal varchar (255) not null
);

create table referencia_laboral(
id_usuario  tinyint unsigned  not null,
foreign key (id_usuario) references usuario (id_usuario),
nombre_jefe_directo varchar (255) not null,
nombre_referencia_laboral varchar (255) not null,
cargo_desempenado varchar (255) not null,
periodo_de_trabajo varchar (255) not null,
motivo_de_salida varchar (255) not null
);

create table educacion(
id_usuario  tinyint unsigned not null,
foreign key (id_usuario) references usuario (id_usuario),
institucion_en_la_que_estudio varchar (255) not null,
fecha_en_la_que_se_graduo date not null,
nivel_educativo varchar (255) not null
);

create table correo(
id_usuario  tinyint unsigned not null,
foreign key (id_usuario) references usuario (id_usuario),
correo_electronico varchar (255) not null
);

create table telefono(
id_usuario tinyint unsigned not null,
foreign key (id_usuario) references usuario (id_usuario),
tipo_de_telefono enum ("Referencia personal", "Referencia laboral", "Otros") not null,
telefono int unsigned not null 
);

create table orden(
codigo smallint unsigned auto_increment primary key,
fecha_de_recepcion datetime not null,
total_de_prendas tinyint not null,
observaciones varchar (255) not null,
fecha_estimada_de_entrega datetime not null,
valor_a_pagar decimal not null,
estado_de_orden enum ("recepcion", "clasificacion", "tratamiento de manchas", "lavado", "secado", "planchado", "enpaquetado", "listo para entregar") not null,
id_usuario  tinyint unsigned not null,
foreign key (id_usuario) references usuario (id_usuario),
telefono_cliente int unsigned not null,
foreign key (telefono_cliente) references cliente (telefono)
);

create table pago(
codigo_de_pagos smallint unsigned auto_increment primary key,
metodo_de_pago enum ("nequi", "daviplata", "efectivo", "otro") not null,
fecha_de_pago datetime not null,
tipo_de_pago enum ("abono", "pago completo") not null,
estado_de_pago enum ("pago completo", "saldo pendiente") not null,
total decimal not null,
saldo_pendiente decimal not null,
comprobante enum ("si", "no"),
observaciones_de_pago varchar (255) not null,
descuento decimal not null,
comision decimal not null,
impuesto decimal not null,
codigo_orden  smallint unsigned not null,
foreign key (codigo_orden) references orden (codigo)
);

create table prenda(
codigo_orden_prenda varchar (255) primary key,
tipo varchar (255) not null,
color varchar (255) not null,
material varchar (255) not null,
descripcion varchar (255) not null,
manchas enum ("si", "no") not null,
codigo_orden smallint unsigned not null,
foreign key (codigo_orden) references orden (codigo)
);

create table aplica(
codigo_orden_prenda varchar (255) not null,
foreign key (codigo_orden_prenda) references prenda (codigo_orden_prenda),
id_servicio tinyint unsigned not null,
foreign key (id_servicio) references servicio (id_servicio)
);

/* INSERCION DE DATOS A LAS TABLAS ------------------------------------------------------------------------------------------------------*/
INSERT INTO usuario (tipo_de_usuario, tipo_de_documento, contrasena, num_documento, nombre, apellido,
fecha_de_nacimiento, genero, estado_civil, direccion, estado) VALUES
('administrador','CC','Admin123',1023456781,'Carlos','Rodriguez','1985-04-12','masculino','casado','Calle 45 # 12-30','A'),
('encargado de recepcion','CC','Recep123',1023456782,'Laura','Martinez','1998-08-21','femenino','soltero','Carrera 15 # 23-40','A'),
('encargado de ciclo de lavado y secado','CC','Lavado123',1023456783,'Andres','Gomez','1992-02-15','masculino','soltero','Calle 80 # 20-15','A'),
('encargado de recepcion','CC','Recep456',1023456784,'Daniela','Lopez','1995-11-03','femenino','casado','Carrera 10 # 50-22','A'),
('administrador','CC','Admin456',1023456785,'Jorge','Hernandez','1980-06-18','masculino','divorciado','Calle 30 # 18-45','A'),
('encargado de ciclo de lavado y secado','CC','Lavado456',1023456786,'Camila','Torres','1999-01-25','femenino','soltero','Carrera 25 # 14-60','A'),
('encargado de recepcion','CC','Recep789',1023456787,'Sebastian','Ramirez','1997-07-09','masculino','soltero','Calle 60 # 15-20','A'),
('administrador','CC','Admin789',1023456788,'Martha','Castro','1983-09-14','femenino','casado','Carrera 8 # 32-10','A'),
('encargado de ciclo de lavado y secado','CC','Lavado789',1023456789,'Felipe','Moreno','1994-12-05','masculino','casado','Calle 72 # 19-35','A'),
('encargado de recepcion','CC','Recep101',1023456790,'Valentina','Diaz','2000-03-27','femenino','soltero','Carrera 16 # 40-18','A'),
('administrador','CC','Admin101',1023456791,'Ricardo','Vargas','1978-05-20','masculino','casado','Calle 25 # 30-12','A'),
('encargado de ciclo de lavado y secado','CC','Lavado101',1023456792,'Natalia','Sanchez','1996-10-11','femenino','soltero','Carrera 40 # 22-15','A'),
('encargado de recepcion','CC','Recep202',1023456793,'Mateo','Jimenez','1993-04-08','masculino','divorciado','Calle 90 # 12-50','A'),
('encargado de ciclo de lavado y secado','CC','Lavado202',1023456794,'Paola','Rojas','1991-06-16','femenino','casado','Carrera 19 # 35-40','A'),
('administrador','CC','Admin202',1023456795,'Fernando','Ortiz','1982-02-28','masculino','casado','Calle 55 # 17-30','A'),
('encargado de recepcion','CC','Recep303',1023456796,'Isabella','Mendoza','1999-12-19','femenino','soltero','Carrera 22 # 10-25','A'),
('encargado de ciclo de lavado y secado','CC','Lavado303',1023456797,'Juan','Cardenas','1990-08-07','masculino','soltero','Calle 38 # 16-45','A'),
('administrador','CC','Admin303',1023456798,'Andrea','Silva','1986-03-13','femenino','divorciado','Carrera 12 # 45-20','A'),
('encargado de recepcion','CC','Recep404',1023456799,'David','Reyes','1995-05-22','masculino','casado','Calle 65 # 28-15','A'),
('encargado de ciclo de lavado y secado','CC','Lavado404',1023456800,'Juliana','Navarro','1998-09-30','femenino','soltero','Carrera 30 # 18-55','A'),
('administrador','CC','Admin404',1023456801,'Oscar','Pineda','1979-11-17','masculino','viudo','Calle 42 # 20-10','A'),
('encargado de recepcion','CC','Recep505',1023456802,'Sofia','Acosta','2001-01-06','femenino','soltero','Carrera 14 # 33-28','A'),
('encargado de ciclo de lavado y secado','CC','Lavado505',1023456803,'Miguel','Cortes','1992-07-24','masculino','casado','Calle 75 # 11-40','A'),
('administrador','CC','Admin505',1023456804,'Patricia','Rincon','1984-10-02','femenino','casado','Carrera 18 # 27-35','A'),
('encargado de recepcion','CC','Recep606',1023456805,'Nicolas','Herrera','1997-02-12','masculino','soltero','Calle 48 # 15-60','A'),
('encargado de ciclo de lavado y secado','CC','Lavado606',1023456806,'Gabriela','Mejia','1994-06-29','femenino','divorciado','Carrera 35 # 21-18','A'),
('administrador','CC','Admin606',1023456807,'Alberto','Salazar','1977-04-19','masculino','casado','Calle 20 # 40-30','A'),
('encargado de recepcion','CC','Recep707',1023456808,'Luisa','Cabrera','2000-08-15','femenino','soltero','Carrera 11 # 29-45','A'),
('encargado de ciclo de lavado y secado','CC','Lavado707',1023456809,'Esteban','Guerrero','1991-12-23','masculino','casado','Calle 85 # 16-20','A'),
('administrador','CC','Admin707',1023456810,'Monica','Velasquez','1987-05-09','femenino','soltero','Carrera 20 # 38-50','A');

INSERT INTO cliente (telefono, nombre, tipo_de_documento, numero_tipo_de_documento, correo_electronico_1, correo_electronico_2, estado)
VALUES
(3104567891,'Mariana Perez','CC',1001234501,'mariana@gmail.com',NULL,'A'),
(3114567892,'Santiago Morales','CC',1001234502,'santiago@gmail.com',NULL,'A'),
(3124567893,'Isabel Fernandez','CC',1001234503,'isabel@gmail.com','isabel2@gmail.com','A'),
(3134567894,'Daniela Vargas','CC',1001234504,'daniela@gmail.com',NULL,'A'),
(3144567895,'Andres Castillo','CC',1001234505,'andres@gmail.com',NULL,'A'),
(3154567896,'Camilo Suarez','CC',1001234506,'camilo@gmail.com',NULL,'A'),
(3164567897,'Valeria Romero','CC',1001234507,'valeria@gmail.com',NULL,'A'),
(3174567898,'Juan Martinez','CC',1001234508,'juan@gmail.com',NULL,'A'),
(3184567899,'Carolina Rojas','CC',1001234509,'carolina@gmail.com',NULL,'A'),
(3194567800,'Gabriel Torres','CC',1001234510,'gabriel@gmail.com',NULL,'A'),
(3204567801,'Paula Mendoza','CC',1001234511,'paula@gmail.com',NULL,'A'),
(3214567802,'Felipe Castro','CC',1001234512,'felipe@gmail.com',NULL,'A'),
(3224567803,'Natalia Herrera','CC',1001234513,'natalia@gmail.com',NULL,'A'),
(3234567804,'Sebastian Diaz','CC',1001234514,'sebastian@gmail.com',NULL,'A'),
(3244567805,'Lucia Ramirez','CC',1001234515,'lucia@gmail.com',NULL,'A'),
(3254567806,'Mateo Gonzalez','CC',1001234516,'mateo@gmail.com',NULL,'A'),
(3264567807,'Alejandra Ortiz','CC',1001234517,'alejandra@gmail.com',NULL,'A'),
(3274567808,'Nicolas Jimenez','CC',1001234518,'nicolas@gmail.com',NULL,'A'),
(3284567809,'Sara Cardenas','CC',1001234519,'sara@gmail.com',NULL,'A'),
(3294567810,'Ricardo Pineda','CC',1001234520,'ricardo@gmail.com',NULL,'A'),
(3004567811,'Juliana Silva','CC',1001234521,'juliana@gmail.com',NULL,'A'),
(3014567812,'David Acosta','CC',1001234522,'david@gmail.com',NULL,'A'),
(3024567813,'Gabriela Reyes','CC',1001234523,'gabriela@gmail.com',NULL,'A'),
(3034567814,'Oscar Navarro','CC',1001234524,'oscar@gmail.com',NULL,'A'),
(3044567815,'Laura Cortes','CC',1001234525,'laura@gmail.com',NULL,'A'),
(3054567816,'Miguel Salazar','CC',1001234526,'miguel@gmail.com',NULL,'A'),
(3064567817,'Andrea Cabrera','CC',1001234527,'andrea@gmail.com',NULL,'A'),
(3074567818,'Esteban Guerrero','CC',1001234528,'esteban@gmail.com',NULL,'A'),
(3084567819,'Monica Velasquez','CC',1001234529,'monica@gmail.com',NULL,'A'),
(3094567820,'Fernando Leon','CC',1001234530,'fernando@gmail.com',NULL,'A');

INSERT INTO servicio (tipo_de_servicio, descripcion_del_servicio, requiere_tratamiento_de_manchas, tiempo_estimado, 
precio_del_servicio, estado) VALUES
("lavado y secado", "Lavado y secado de prendas de uso diario", "NO", "2026-11-28 02:00:00", 15000, "A"),
("lavado y secado", "Lavado y secado de ropa delicada", "NO", "2026-11-28 03:00:00", 20000, "A"),
("lavado y secado", "Lavado y secado de ropa blanca", "SI", "2026-11-28 02:30:00", 18000, "A"),
("lavado y secado", "Lavado y secado de ropa de color", "NO", "2026-11-28 02:00:00", 16000, "A"),
("lavado y secado", "Lavado y secado de cobijas individuales", "NO", "2026-11-28 04:00:00", 25000, "A"),
("lavado y secado", "Lavado y secado de cobijas dobles", "NO", "2026-11-28 05:00:00", 35000, "A"),
("lavado y secado", "Lavado y secado de edredones", "SI", "2026-11-28 05:00:00", 40000, "A"),
("lavado y secado", "Lavado y secado de cortinas", "SI", "2026-11-28 04:00:00", 30000, "A"),
("planchado", "Planchado de camisas", "NO", "2026-11-28 00:30:00", 5000, "A"),
("planchado", "Planchado de pantalones", "NO", "2026-11-28 00:30:00", 6000, "A"),
("planchado", "Planchado de vestidos", "NO", "2026-11-28 01:00:00", 10000, "A"),
("planchado", "Planchado de faldas", "NO", "2026-11-28 00:30:00", 5000, "A"),
("planchado", "Planchado de uniformes escolares", "NO", "2026-11-28 01:00:00", 8000, "A"),
("planchado", "Planchado de trajes formales", "NO", "2026-11-28 01:30:00", 18000, "A"),
("planchado", "Planchado de ropa de cama", "NO", "2026-11-28 01:00:00", 12000, "A"),
("secado", "Secado de prendas de algodón", "NO", "2026-11-28 01:00:00", 10000, "A"),
("secado", "Secado de prendas sintéticas", "NO", "2026-11-28 00:45:00", 9000, "A"),
("secado", "Secado de ropa delicada", "NO", "2026-11-28 01:30:00", 12000, "A"),
("secado", "Secado de cobijas", "NO", "2026-11-28 02:00:00", 18000, "A"),
("secado", "Secado de edredones", "NO", "2026-11-28 02:30:00", 22000, "A"),
("otro", "Tratamiento especializado para eliminar manchas", "SI", "2026-11-28 01:30:00", 12000, "A"),
("otro", "Desinfección de prendas mediante productos especiales", "NO", "2026-11-28 01:00:00", 15000, "A"),
("otro", "Lavado especializado de prendas delicadas", "SI", "2026-11-28 03:00:00", 25000, "A"),
("otro", "Lavado de peluches", "SI", "2026-11-28 02:00:00", 15000, "A"),
("otro", "Lavado de almohadas", "NO", "2026-11-28 02:00:00", 12000, "A"),
("otro", "Lavado de zapatos deportivos", "SI", "2026-11-28 03:00:00", 20000, "A"),
("otro", "Lavado de mochilas y bolsos", "SI", "2026-11-28 02:30:00", 18000, "A"),
("lavado y secado", "Lavado y secado de toallas", "NO", "2026-11-28 02:00:00", 14000, "A"),
("lavado y secado", "Lavado y secado de manteles", "SI", "2026-11-28 02:30:00", 16000, "A"),
("planchado", "Planchado de sábanas y fundas", "NO", "2026-11-28 01:00:00", 10000, "A");

INSERT INTO referencia_personal (id_usuario, nombre_referencia_personal, parentesco_referencia_personal)
VALUES
(1,'Roberto Rodriguez','Padre'),
(2,'Claudia Martinez','Madre'),
(3,'Andres Gomez','Hermano'),
(4,'Marcela Lopez','Madre'),
(5,'Luis Hernandez','Padre'),
(6,'Sandra Torres','Hermana'),
(7,'Jorge Ramirez','Padre'),
(8,'Marta Castro','Hermana'),
(9,'Carlos Moreno','Padre'),
(10,'Diana Diaz','Madre'),
(11,'Patricia Vargas','Esposa'),
(12,'Julian Sanchez','Hermano'),
(13,'Maria Jimenez','Madre'),
(14,'Felipe Rojas','Esposo'),
(15,'Rosa Ortiz','Madre'),
(16,'Camilo Mendoza','Hermano'),
(17,'Laura Cardenas','Esposa'),
(18,'Andres Silva','Hermano'),
(19,'Claudia Reyes','Madre'),
(20,'Santiago Navarro','Hermano'),
(21,'Martha Pineda','Hermana'),
(22,'Carlos Acosta','Padre'),
(23,'Daniela Cortes','Hermana'),
(24,'Jorge Rincon','Padre'),
(25,'Natalia Herrera','Madre'),
(26,'Oscar Mejia','Hermano'),
(27,'Diana Salazar','Esposa'),
(28,'Felipe Cabrera','Hermano'),
(29,'Andrea Velasquez','Hermana'),
(30,'Ricardo Leon','Padre');

INSERT INTO referencia_laboral (id_usuario, nombre_jefe_directo, nombre_referencia_laboral, cargo_desempenado, 
periodo_de_trabajo, motivo_de_salida) VALUES
(1, "Carlos Ramírez", "Andrés Martínez", "Administrador", "Enero 2020 - Diciembre 2022", "Renuncia voluntaria"),
(2, "María González", "Laura Rodríguez", "Auxiliar administrativa", "Marzo 2021 - Agosto 2023", "Mejor oportunidad laboral"),
(3, "Jorge Pérez", "Daniel Herrera", "Operario de lavandería", "Febrero 2019 - Junio 2022", "Finalización de contrato"),
(4, "Ana Torres", "Camila Vargas", "Recepcionista", "Abril 2020 - Octubre 2023", "Renuncia voluntaria"),
(5, "Luis Fernández", "Sebastián Castro", "Auxiliar de servicios generales", "Enero 2022 - Diciembre 2024", "Motivos personales"),
(6, "Patricia Gómez", "Valentina Morales", "Cajera", "Junio 2019 - Marzo 2022", "Cambio de residencia"),
(7, "Ricardo Sánchez", "Felipe Ramírez", "Supervisor de producción", "Agosto 2018 - Enero 2023", "Mejor oportunidad laboral"),
(8, "Diana López", "Natalia Jiménez", "Asesora de servicio al cliente", "Febrero 2021 - Noviembre 2023", "Renuncia voluntaria"),
(9, "Fernando Ruiz", "Juan David Castro", "Operario de máquinas", "Mayo 2020 - Mayo 2022", "Finalización de contrato"),
(10, "Claudia Moreno", "Daniela Ortiz", "Auxiliar contable", "Enero 2021 - Julio 2024", "Motivos personales"),
(11, "Alberto Díaz", "Santiago Rojas", "Conductor", "Marzo 2019 - Septiembre 2022", "Cambio de empleo"),
(12, "Mónica Herrera", "Paula Sánchez", "Secretaria", "Junio 2020 - Diciembre 2023", "Renuncia voluntaria"),
(13, "Óscar Castro", "Miguel Ángel Torres", "Planchador", "Febrero 2022 - Agosto 2024", "Finalización de contrato"),
(14, "Sandra Ramírez", "Isabella Pérez", "Auxiliar de recepción", "Enero 2018 - Junio 2021", "Mejor oportunidad laboral"),
(15, "Héctor Vargas", "David Moreno", "Técnico de mantenimiento", "Abril 2019 - Octubre 2022", "Motivos personales"),
(16, "Gloria Martínez", "Mariana López", "Operaria de lavandería", "Julio 2021 - Diciembre 2023", "Renuncia voluntaria"),
(17, "Eduardo Jiménez", "Nicolás Fernández", "Auxiliar de bodega", "Marzo 2020 - Febrero 2023", "Cambio de residencia"),
(18, "Beatriz Rojas", "Gabriela Díaz", "Asesora comercial", "Enero 2022 - Septiembre 2024", "Mejor oportunidad laboral"),
(19, "Manuel Ortiz", "Esteban Gómez", "Supervisor de turno", "Mayo 2018 - Agosto 2022", "Finalización de contrato"),
(20, "Rosa Medina", "Lucía Herrera", "Auxiliar de limpieza", "Febrero 2020 - Noviembre 2022", "Motivos personales"),
(21, "Andrés Molina", "Mateo Sánchez", "Lavador de prendas", "Abril 2021 - Octubre 2023", "Renuncia voluntaria"),
(22, "Teresa Silva", "Juliana Ramírez", "Atención al cliente", "Junio 2019 - Diciembre 2022", "Cambio de empleo"),
(23, "Gabriel Peña", "Samuel Vargas", "Operario de secado", "Enero 2020 - Julio 2023", "Finalización de contrato"),
(24, "Liliana Acosta", "Manuela Castro", "Auxiliar administrativa", "Marzo 2022 - Agosto 2024", "Motivos personales"),
(25, "Roberto León", "Alejandro Ruiz", "Planchador", "Febrero 2019 - Mayo 2022", "Mejor oportunidad laboral"),
(26, "Elena Cárdenas", "Sara Moreno", "Recepcionista", "Julio 2020 - Enero 2023", "Renuncia voluntaria"),
(27, "Mauricio Pardo", "Tomás Jiménez", "Auxiliar de producción", "Septiembre 2021 - Diciembre 2024", "Cambio de residencia"),
(28, "Verónica Salazar", "Carolina Díaz", "Cajera", "Enero 2019 - Junio 2022", "Finalización de contrato"),
(29, "Francisco Mejía", "Emilio Torres", "Operario de lavandería", "Abril 2020 - Septiembre 2023", "Motivos personales"),
(30, "Adriana Fuentes", "Daniela Vargas", "Coordinadora de servicios", "Mayo 2021 - Octubre 2024", "Mejor oportunidad laboral");


INSERT INTO educacion (id_usuario, institucion_en_la_que_estudio, fecha_en_la_que_se_graduo, nivel_educativo)
VALUES
(1,'Universidad Nacional','2010-11-20','Profesional'),
(2,'SENA','2019-06-15','Tecnico'),
(3,'SENA','2017-12-10','Tecnico'),
(4,'Colegio San Jose','2013-11-25','Bachiller'),
(5,'Universidad Libre','2008-12-12','Profesional'),
(6,'SENA','2018-06-20','Tecnico'),
(7,'Colegio Central','2015-11-30','Bachiller'),
(8,'Universidad Javeriana','2010-05-15','Profesional'),
(9,'SENA','2016-12-15','Tecnico'),
(10,'Colegio Nacional','2017-11-20','Bachiller'),
(11,'Universidad Central','2005-12-10','Profesional'),
(12,'SENA','2018-06-18','Tecnico'),
(13,'Colegio Moderno','2012-11-25','Bachiller'),
(14,'SENA','2015-12-12','Tecnico'),
(15,'Universidad del Rosario','2007-11-20','Profesional'),
(16,'Colegio San Martin','2017-06-15','Bachiller'),
(17,'SENA','2016-12-10','Tecnico'),
(18,'Universidad Distrital','2010-11-30','Profesional'),
(19,'Colegio Nueva Esperanza','2014-11-20','Bachiller'),
(20,'SENA','2017-06-25','Tecnico'),
(21,'Universidad Nacional','2002-12-15','Profesional'),
(22,'Colegio San Pedro','2018-11-20','Bachiller'),
(23,'SENA','2016-06-10','Tecnico'),
(24,'Universidad Libre','2008-11-25','Profesional'),
(25,'Colegio Central','2015-12-10','Bachiller'),
(26,'SENA','2017-06-20','Tecnico'),
(27,'Universidad Javeriana','2001-11-15','Profesional'),
(28,'Colegio San Jose','2018-12-05','Bachiller'),
(29,'SENA','2015-06-18','Tecnico'),
(30,'Universidad Central','2010-12-12','Profesional');

INSERT INTO correo (id_usuario, correo_electronico) VALUES
(1,'carlos.rodriguez@lavanderia.com'),
(2,'laura.martinez@lavanderia.com'),
(3,'andres.gomez@lavanderia.com'),
(4,'daniela.lopez@lavanderia.com'),
(5,'jorge.hernandez@lavanderia.com'),
(6,'camila.torres@lavanderia.com'),
(7,'sebastian.ramirez@lavanderia.com'),
(8,'martha.castro@lavanderia.com'),
(9,'felipe.moreno@lavanderia.com'),
(10,'valentina.diaz@lavanderia.com'),
(11,'ricardo.vargas@lavanderia.com'),
(12,'natalia.sanchez@lavanderia.com'),
(13,'mateo.jimenez@lavanderia.com'),
(14,'paola.rojas@lavanderia.com'),
(15,'fernando.ortiz@lavanderia.com'),
(16,'isabella.mendoza@lavanderia.com'),
(17,'juan.cardenas@lavanderia.com'),
(18,'andrea.silva@lavanderia.com'),
(19,'david.reyes@lavanderia.com'),
(20,'juliana.navarro@lavanderia.com'),
(21,'oscar.pineda@lavanderia.com'),
(22,'sofia.acosta@lavanderia.com'),
(23,'miguel.cortes@lavanderia.com'),
(24,'patricia.rincon@lavanderia.com'),
(25,'nicolas.herrera@lavanderia.com'),
(26,'gabriela.mejia@lavanderia.com'),
(27,'alberto.salazar@lavanderia.com'),
(28,'luisa.cabrera@lavanderia.com'),
(29,'esteban.guerrero@lavanderia.com'),
(30,'monica.velasquez@lavanderia.com');

INSERT INTO telefono (id_usuario, tipo_de_telefono, telefono)
VALUES
(1,'Referencia personal',3001112233),
(2,'Referencia personal',3001112234),
(3,'Referencia laboral',3001112235),
(4,'Otros',3001112236),
(5,'Referencia personal',3001112237),
(6,'Referencia laboral',3001112238),
(7,'Otros',3001112239),
(8,'Referencia personal',3001112240),
(9,'Referencia laboral',3001112241),
(10,'Otros',3001112242),
(11,'Referencia personal',3001112243),
(12,'Referencia laboral',3001112244),
(13,'Otros',3001112245),
(14,'Referencia personal',3001112246),
(15,'Referencia laboral',3001112247),
(16,'Otros',3001112248),
(17,'Referencia personal',3001112249),
(18,'Referencia laboral',3001112250),
(19,'Otros',3001112251),
(20,'Referencia personal',3001112252),
(21,'Referencia laboral',3001112253),
(22,'Otros',3001112254),
(23,'Referencia personal',3001112255),
(24,'Referencia laboral',3001112256),
(25,'Otros',3001112257),
(26,'Referencia personal',3001112258),
(27,'Referencia laboral',3001112259),
(28,'Otros',3001112260),
(29,'Referencia personal',3001112261),
(30,'Referencia laboral',3001112262);

INSERT INTO orden (fecha_de_recepcion, total_de_prendas, observaciones, fecha_estimada_de_entrega,
valor_a_pagar, estado_de_orden, id_usuario, telefono_cliente ) VALUES
('2026-11-01 08:00:00',2,'Dos camisas para lavado','2026-11-02 08:00:00',24000,'lavado',2,3104567891),
('2026-11-01 09:00:00',1,'Jeans con manchas','2026-11-02 09:00:00',12000,'tratamiento de manchas',4,3114567892),
('2026-11-01 10:00:00',3,'Prendas de algodon','2026-11-02 10:00:00',36000,'secado',3,3124567893),
('2026-11-02 08:30:00',2,'Camisas para planchado','2026-11-03 08:30:00',16000,'planchado',7,3134567894),
('2026-11-02 09:30:00',1,'Chaqueta delicada','2026-11-04 09:30:00',25000,'clasificacion',1,3144567895),
('2026-11-02 10:30:00',4,'Lavado de prendas variadas','2026-11-03 10:30:00',48000,'lavado',6,3154567896),
('2026-11-03 08:00:00',2,'Sabanas para lavado','2026-11-04 08:00:00',30000,'secado',10,3164567897),
('2026-11-03 09:00:00',1,'Edredon grande','2026-11-05 09:00:00',25000,'tratamiento de manchas',8,3174567898),
('2026-11-03 10:00:00',3,'Jeans y camisas','2026-11-04 10:00:00',36000,'lavado',9,3184567899),
('2026-11-04 08:00:00',2,'Planchado de prendas','2026-11-05 08:00:00',16000,'planchado',2,3194567800),
('2026-11-04 09:00:00',1,'Mantel de lino','2026-11-05 09:00:00',15000,'clasificacion',11,3204567801),
('2026-11-04 10:00:00',3,'Lavado y secado general','2026-11-05 10:00:00',36000,'enpaquetado',12,3214567802),
('2026-11-05 08:00:00',2,'Dos chaquetas','2026-11-06 08:00:00',30000,'lavado',13,3224567803),
('2026-11-05 09:00:00',1,'Camisa de seda','2026-11-07 09:00:00',15000,'tratamiento de manchas',14,3234567804),
('2026-11-05 10:00:00',4,'Ropa de uso diario','2026-11-06 10:00:00',48000,'secado',15,3244567805),
('2026-11-06 08:00:00',2,'Jeans y camisas','2026-11-07 08:00:00',24000,'lavado',16,3254567806),
('2026-11-06 09:00:00',1,'Edredon de algodon','2026-11-08 09:00:00',25000,'clasificacion',17,3264567807),
('2026-11-06 10:00:00',3,'Prendas para planchado','2026-11-07 10:00:00',24000,'planchado',18,3274567808),
('2026-11-07 08:00:00',2,'Sabanas y manteles','2026-11-08 08:00:00',30000,'lavado',19,3284567809),
('2026-11-07 09:00:00',1,'Chaqueta de poliester','2026-11-08 09:00:00',12000,'secado',20,3294567810),
('2026-11-07 10:00:00',3,'Lavado de ropa','2026-11-08 10:00:00',36000,'enpaquetado',21,3004567811),
('2026-11-08 08:00:00',2,'Dos camisas blancas','2026-11-09 08:00:00',24000,'lavado',22,3014567812),
('2026-11-08 09:00:00',1,'Jeans con manchas','2026-11-10 09:00:00',15000,'tratamiento de manchas',23,3024567813),
('2026-11-08 10:00:00',4,'Ropa variada','2026-11-09 10:00:00',48000,'secado',24,3034567814),
('2026-11-09 08:00:00',2,'Planchado de camisas','2026-11-10 08:00:00',16000,'planchado',25,3044567815),
('2026-11-09 09:00:00',1,'Edredon de lana','2026-11-11 09:00:00',25000,'lavado',26,3054567816),
('2026-11-09 10:00:00',3,'Prendas de algodon','2026-11-10 10:00:00',36000,'enpaquetado',27,3064567817),
('2026-11-10 08:00:00',2,'Chaquetas para lavar','2026-11-11 08:00:00',30000,'secado',28,3074567818),
('2026-11-10 09:00:00',1,'Camisa delicada','2026-11-12 09:00:00',15000,'tratamiento de manchas',29,3084567819),
('2026-11-10 10:00:00',3,'Ropa lista para entregar','2026-11-11 10:00:00',36000,'listo para entregar',30,3094567820);

INSERT INTO pago (metodo_de_pago, fecha_de_pago, tipo_de_pago, estado_de_pago, total,
saldo_pendiente, comprobante, observaciones_de_pago, descuento, comision, impuesto, codigo_orden ) VALUES
('nequi','2026-11-01 08:30:00','pago completo','pago completo',24000,0,'si','Pago realizado por Nequi',0,0,0,1),
('efectivo','2026-11-01 09:30:00','abono','saldo pendiente',5000,7000,'no','Abono inicial',0,0,0,2),
('daviplata','2026-11-01 10:30:00','pago completo','pago completo',36000,0,'si','Pago completo por Daviplata',0,0,0,3),
('efectivo','2026-11-02 09:00:00','pago completo','pago completo',16000,0,'no','Pago en efectivo',0,0,0,4),
('nequi','2026-11-02 10:00:00','abono','saldo pendiente',10000,15000,'si','Abono por transferencia',0,0,0,5),
('daviplata','2026-11-02 11:00:00','pago completo','pago completo',48000,0,'si','Pago completo',0,0,0,6),
('efectivo','2026-11-03 08:30:00','pago completo','pago completo',30000,0,'no','Pago en efectivo',0,0,0,7),
('nequi','2026-11-03 09:30:00','abono','saldo pendiente',10000,15000,'si','Primer abono',0,0,0,8),
('daviplata','2026-11-03 10:30:00','pago completo','pago completo',36000,0,'si','Pago completo',0,0,0,9),
('efectivo','2026-11-04 08:30:00','pago completo','pago completo',16000,0,'no','Pago en efectivo',0,0,0,10),
('nequi','2026-11-04 09:30:00','abono','saldo pendiente',5000,10000,'si','Abono inicial',0,0,0,11),
('daviplata','2026-11-04 10:30:00','pago completo','pago completo',36000,0,'si','Pago completo',0,0,0,12),
('efectivo','2026-11-05 08:30:00','pago completo','pago completo',30000,0,'no','Pago en efectivo',0,0,0,13),
('nequi','2026-11-05 09:30:00','abono','saldo pendiente',5000,10000,'si','Abono por Nequi',0,0,0,14),
('daviplata','2026-11-05 10:30:00','pago completo','pago completo',48000,0,'si','Pago completo',0,0,0,15),
('efectivo','2026-11-06 08:30:00','pago completo','pago completo',24000,0,'no','Pago en efectivo',0,0,0,16),
('nequi','2026-11-06 09:30:00','abono','saldo pendiente',10000,15000,'si','Abono inicial',0,0,0,17),
('daviplata','2026-11-06 10:30:00','pago completo','pago completo',24000,0,'si','Pago completo',0,0,0,18),
('efectivo','2026-11-07 08:30:00','pago completo','pago completo',30000,0,'no','Pago en efectivo',0,0,0,19),
('nequi','2026-11-07 09:30:00','pago completo','pago completo',12000,0,'si','Pago completo',0,0,0,20),
('daviplata','2026-11-07 10:30:00','pago completo','pago completo',36000,0,'si','Pago completo',0,0,0,21),
('efectivo','2026-11-08 08:30:00','abono','saldo pendiente',10000,14000,'no','Abono en efectivo',0,0,0,22),
('nequi','2026-11-08 09:30:00','pago completo','pago completo',15000,0,'si','Pago completo',0,0,0,23),
('daviplata','2026-11-08 10:30:00','pago completo','pago completo',48000,0,'si','Pago completo',0,0,0,24),
('efectivo','2026-11-09 08:30:00','pago completo','pago completo',16000,0,'no','Pago en efectivo',0,0,0,25),
('nequi','2026-11-09 09:30:00','abono','saldo pendiente',10000,15000,'si','Abono inicial',0,0,0,26),
('daviplata','2026-11-09 10:30:00','pago completo','pago completo',36000,0,'si','Pago completo',0,0,0,27),
('efectivo','2026-11-10 08:30:00','pago completo','pago completo',30000,0,'no','Pago en efectivo',0,0,0,28),
('nequi','2026-11-10 09:30:00','abono','saldo pendiente',5000,10000,'si','Abono inicial',0,0,0,29),
('daviplata','2026-11-10 10:30:00','pago completo','pago completo',36000,0,'si','Pago completo',0,0,0,30);

INSERT INTO prenda (codigo_orden_prenda, tipo, color, material, descripcion, manchas, codigo_orden)VALUES
('ORD001-P01','camisas','Blanco','algodon','Camisa blanca de manga larga','no',1),
('ORD002-P01','jeans','Azul','algodon','Jean azul con manchas de grasa','si',2),
('ORD003-P01','camisas','Negro','poliester','Camisa negra casual','no',3),
('ORD004-P01','camisas','Azul','algodon','Camisa formal azul','no',4),
('ORD005-P01','chaqueta','Gris','lana','Chaqueta de invierno','si',5),
('ORD006-P01','jeans','Negro','algodon','Jean negro de uso diario','no',6),
('ORD007-P01','sabanas','Blanco','algodon','Juego de sabanas matrimoniales','no',7),
('ORD008-P01','edredones','Azul','poliester','Edredon de cama doble','si',8),
('ORD009-P01','jeans','Azul','algodon','Jean clasico','no',9),
('ORD010-P01','camisas','Blanco','algodon','Camisa formal blanca','no',10),
('ORD011-P01','manteles','Beige','lino','Mantel para comedor','si',11),
('ORD012-P01','camisas','Rojo','algodon','Camisa de algodon','no',12),
('ORD013-P01','chaqueta','Negro','poliester','Chaqueta deportiva','no',13),
('ORD014-P01','camisas','Blanco','seda','Camisa delicada de seda','si',14),
('ORD015-P01','jeans','Azul oscuro','algodon','Jean clasico','no',15),
('ORD016-P01','camisas','Verde','algodon','Camisa casual','no',16),
('ORD017-P01','edredones','Blanco','lana','Edredon de lana','no',17),
('ORD018-P01','camisas','Gris','poliester','Camisa para planchado','no',18),
('ORD019-P01','sabanas','Blanco','algodon','Sabanas matrimoniales','no',19),
('ORD020-P01','chaqueta','Negro','poliester','Chaqueta liviana','no',20),
('ORD021-P01','jeans','Azul','algodon','Jean de hombre','no',21),
('ORD022-P01','camisas','Blanco','algodon','Camisa blanca','no',22),
('ORD023-P01','jeans','Negro','algodon','Jean con manchas de barro','si',23),
('ORD024-P01','manteles','Blanco','lino','Mantel de comedor','no',24),
('ORD025-P01','camisas','Azul','algodon','Camisa formal','no',25),
('ORD026-P01','edredones','Gris','lana','Edredon grande','no',26),
('ORD027-P01','jeans','Azul','algodon','Jean casual','no',27),
('ORD028-P01','chaqueta','Rojo','poliester','Chaqueta deportiva','no',28),
('ORD029-P01','camisas','Blanco','seda','Camisa delicada','si',29),
('ORD030-P01','jeans','Negro','algodon','Jean negro','no',30);

INSERT INTO aplica (codigo_orden_prenda, id_servicio)
VALUES
('ORD001-P01',1),
('ORD002-P01',1),
('ORD003-P01',3),
('ORD004-P01',2),
('ORD005-P01',4),
('ORD006-P01',1),
('ORD007-P01',5),
('ORD008-P01',5),
('ORD009-P01',1),
('ORD010-P01',2),
('ORD011-P01',4),
('ORD012-P01',1),
('ORD013-P01',1),
('ORD014-P01',4),
('ORD015-P01',1),
('ORD016-P01',2),
('ORD017-P01',5),
('ORD018-P01',2),
('ORD019-P01',5),
('ORD020-P01',3),
('ORD021-P01',1),
('ORD022-P01',1),
('ORD023-P01',4),
('ORD024-P01',6),
('ORD025-P01',2),
('ORD026-P01',5),
('ORD027-P01',1),
('ORD028-P01',3),
('ORD029-P01',4),
('ORD030-P01',1);

/* ARREGLOS PARA LA NORMALIZACION ------------------------------------------------------------------------------------------------------*/
alter table referencia_personal
add column id_referencia_personal tinyint unsigned auto_increment primary key first; 

alter table referencia_laboral
add column id_referencia_laboral tinyint unsigned auto_increment primary key first;

alter table educacion
add column id_educacion tinyint unsigned auto_increment primary key first;

alter table correo
add column id_correo tinyint unsigned auto_increment primary key first;

alter table telefono
add column id_telefono tinyint unsigned auto_increment primary key first;

alter table aplica
add column id_aplica tinyint unsigned auto_increment primary key first;

/* PROCEDIMIENTO ALMACENADO, INSERCION ---------------------------------------------------------------------------------------------*/
DELIMITER $$ 
create procedure sp_usuario_registrar ( 
IN p_tipo_de_usuario enum ("administrador", "encargado de recepcion", "encargado de ciclo de lavado y secado"), 
IN p_tipo_de_documento  enum ("CC", "PPT", "PEP", "CE", "OTRO"), 
IN p_contrasena varchar (255), 
IN p_num_documento int unsigned, 
IN p_nombre varchar (255), 
IN p_apellido varchar(255), 
IN p_fecha_de_nacimiento date, 
IN p_genero enum ("femenino", "masculino", "otros"), 
IN p_estado_civil enum ("soltero", "casado", "divorciado", "viudo"), 
IN p_direccion varchar (255) 
) 
begin 
INSERT INTO usuario (tipo_de_usuario, tipo_de_documento, contrasena, num_documento, nombre, apellido, fecha_de_nacimiento, genero, estado_civil, direccion) VALUES 
(p_tipo_de_usuario, p_tipo_de_documento, p_contrasena, p_num_documento, p_nombre, p_apellido, p_fecha_de_nacimiento, p_genero, p_estado_civil, p_direccion ); 
end $$ 
DELIMITER ; 
CALL sp_usuario_registrar (
"administrador","PPT","orle0408",1111111111,"sofia","perez","2007-10-20","femenino","soltero", "calle 156789" );
CALL sp_usuario_registrar (
"encargado de recepcion", "CC", "en1245", 1234123412, "juanes", "suarez", "2000-07-15", "masculino", "Casado", "carrera 14 # 27-64-8");

DELIMITER $$
create procedure sp_cliente_registrar (
IN p_telefono int unsigned,
IN p_nombre varchar (255),
IN p_tipo_de_documento enum ("CC", "TI", "CE", "NIT", "PPT", "otro"),
IN p_numero_tipo_de_documento int unsigned,
IN p_correo_electronico_1 varchar (255),
IN p_correo_electronico_2 varchar (255)
)
begin 
INSERT INTO cliente (telefono, nombre, tipo_de_documento, numero_tipo_de_documento, correo_electronico_1, correo_electronico_2) VALUES
(p_telefono, p_nombre, p_tipo_de_documento, p_numero_tipo_de_documento, p_correo_electronico_1, p_correo_electronico_2);
END $$ 
DELIMITER ;
CALL sp_cliente_registrar (
3211111111, "sara", "CC", 1222222223, "sara123@gmail.com", "sara567@gmail.com");
CALL sp_cliente_registrar (
3222222222, "juan", "CC", 1233333333, "juan89@gmail.com", null); 
CALL sp_cliente_registrar (
3222222224, "julian", "CC", 1233333332, "julian89@gmail.com", null); 
CALL sp_cliente_registrar (
3222222225, "jorjais", "CC", 1233333331, "jorjais89@gmail.com", null); 
CALL sp_cliente_registrar (
3222222226, "josue", "CC", 1233333335, "josue89@gmail.com", null); 
CALL sp_cliente_registrar (
3222222227, "jerardo", "CC", 1233333334, "jerardo89@gmail.com", null); 

DELIMITER $$
create procedure sp_servicio_registrar (
IN p_tipo_de_servicio enum ("lavado y secado", "planchado", "secado", "otro"),
IN p_descripcion_del_servicio varchar (255),
IN p_requiere_tratamiento_de_manchas char (2),
IN P_tiempo_estimado datetime,
IN P_precio_del_servicio decimal
)
begin 
INSERT INTO servicio (tipo_de_servicio, descripcion_del_servicio, requiere_tratamiento_de_manchas, tiempo_estimado, precio_del_servicio ) VALUES
(p_tipo_de_servicio, p_descripcion_del_servicio, p_requiere_tratamiento_de_manchas, p_tiempo_estimado, p_precio_del_servicio );
END $$
DELIMITER ;
CALL sp_servicio_registrar (
"planchado", "tela delicada", "NO", "2026-11-28 02:00:00", 8000); 

DELIMITER $$
create procedure sp_referencia_personal_registrar (
IN p_id_usuario tinyint unsigned,
IN p_nombre_referencia_personal varchar (255),
IN p_parentesco_referencia_personal varchar (255)
)
begin 
INSERT INTO referencia_personal (id_usuario, nombre_referencia_personal, parentesco_referencia_personal) VALUES
(p_id_usuario, p_nombre_referencia_personal, p_parentesco_referencia_personal);
END $$
DELIMITER ;
CALL sp_referencia_personal_registrar (
31, "Juan Penagos", "primo");
CALL sp_referencia_personal_registrar (
31, "Andres Gomez", "papa");
CALL sp_referencia_personal_registrar (
31, "Luis Rubio", "tio");
CALL sp_referencia_personal_registrar (
31, "Laura Castro", "mama");
CALL sp_referencia_personal_registrar (
31, "Luz Gonzalez", "tia");

DELIMITER $$
create procedure sp_referencia_laboral_registrar (
IN p_id_usuario tinyint unsigned,
IN p_nombre_jefe_directo varchar (255),
IN p_nombre_referencia_laboral varchar (255),
IN p_cargo_desempenado varchar (255),
IN p_periodo_de_trabajo varchar (255),
IN p_motivo_de_salida varchar (255)
)
begin 
INSERT INTO referencia_laboral (id_usuario, nombre_jefe_directo, nombre_referencia_laboral, cargo_desempenado, periodo_de_trabajo, motivo_de_salida) VALUES
(p_id_usuario, p_nombre_jefe_directo, p_nombre_referencia_laboral, p_cargo_desempenado, p_periodo_de_trabajo, p_motivo_de_salida);
END $$
DELIMITER ;
CALL sp_referencia_laboral_registrar (
31, "Leonardo Guzman", "Patricia Mejia", "administradora", "Enero 2020 - Diciembre 2025", "Para mejor oportunidad" );

DELIMITER $$
create procedure sp_educacion_registrar (
IN p_id_usuario tinyint unsigned,
IN p_institucion_en_la_que_estudio varchar (255),
IN p_fecha_en_la_que_se_graduo date,
IN p_nivel_educativo varchar (255)
)
begin 
INSERT INTO educacion (id_usuario, institucion_en_la_que_estudio, fecha_en_la_que_se_graduo, nivel_educativo) VALUES
(p_id_usuario, p_institucion_en_la_que_estudio, p_fecha_en_la_que_se_graduo, p_nivel_educativo);
END $$
DELIMITER ;
CALL sp_educacion_registrar (
31, "SENA", "2025-11-01", "tecnologo");

DELIMITER $$
create procedure sp_correo_registrar (
IN p_id_usuario tinyint unsigned,
IN p_correo_electronico varchar (255)
)
begin
INSERT INTO correo (id_usuario, correo_electronico) VALUES 
(p_id_usuario, p_correo_electronico);
END $$
DELIMITER ;
CALL sp_correo_registrar (
31, "sofia456@gmail.com");

DELIMITER $$
create procedure sp_telefono_registrar (
IN p_id_usuario tinyint unsigned,
IN p_tipo_de_telefono enum ("Referencia personal", "Referencia laboral", "Otros"),
IN p_telefono int unsigned
)
begin 
INSERT INTO telefono (id_usuario, tipo_de_telefono, telefono) VALUES
(p_id_usuario, p_tipo_de_telefono, p_telefono);
END $$
DELIMITER ;
CALL sp_telefono_registrar (
31, "Referencia laboral", 3214444444);

DELIMITER $$
create procedure sp_orden_registrar (
IN p_fecha_de_recepcion datetime,
IN p_total_de_prendas tinyint,
IN p_observaciones varchar (255),
IN p_fecha_estimada_de_entrega datetime,
IN p_valor_a_pagar decimal,
IN p_estado_de_orden enum ("recepcion", "clasificacion", "tratamiento de manchas", "lavado", "secado", "planchado", "enpaquetado", "listo para entregar"),
IN p_id_usuario tinyint unsigned,
IN p_telefono_cliente int unsigned
)
begin
INSERT INTO orden (fecha_de_recepcion, total_de_prendas, observaciones, fecha_estimada_de_entrega, valor_a_pagar, estado_de_orden, id_usuario, telefono_cliente ) VALUES
(p_fecha_de_recepcion, p_total_de_prendas, p_observaciones, p_fecha_estimada_de_entrega, p_valor_a_pagar, p_estado_de_orden, p_id_usuario, p_telefono_cliente );
END $$
DELIMITER ;
CALL sp_orden_registrar (
"2026-11-25", 2, "dos camisas", "2026-11-27 09:00:00", 10000, "clasificacion", 31, 3294567810 );

DELIMITER $$
create procedure sp_pago_registrar (
IN p_metodo_de_pago enum ("nequi", "daviplata", "efectivo", "otro"),
IN p_fecha_de_pago datetime,
IN p_tipo_de_pago enum ("abono", "pago completo"),
IN p_estado_de_pago enum ("pago completo", "saldo pendiente"),
IN p_total decimal,
IN P_saldo_pendiente decimal,
IN p_comprobante enum ("si", "no"),
IN p_observaciones_de_pago varchar (255),
IN p_descuento decimal,
IN p_comision decimal,
IN p_impuesto decimal,
IN p_codigo_orden  smallint unsigned 
)
begin 
INSERT INTO pago (metodo_de_pago, fecha_de_pago, tipo_de_pago, estado_de_pago, total, saldo_pendiente, comprobante, observaciones_de_pago, descuento, comision, impuesto, codigo_orden ) VALUES
(p_metodo_de_pago, p_fecha_de_pago, p_tipo_de_pago, p_estado_de_pago, p_total, p_saldo_pendiente, p_comprobante, p_observaciones_de_pago, p_descuento, p_comision, p_impuesto, p_codigo_orden );
END $$
DELIMITER ;
CALL sp_pago_registrar (
"nequi", "2026-11-25 00:00:00", "pago completo", "pago completo", 10000, 0, "no", "pago completo", 0, 0, 0, 31 );

DELIMITER $$
create procedure sp_prenda_registrar (
IN p_codigo_orden_prenda varchar (255),
IN p_tipo varchar (255),
IN p_color varchar (255),
IN p_material varchar (255),
IN p_descripcion varchar (255),
IN p_manchas enum ("si", "no"),
IN p_codigo_orden smallint unsigned 
)
begin 
INSERT INTO prenda (codigo_orden_prenda, tipo, color, material, descripcion, manchas, codigo_orden) VALUES
(p_codigo_orden_prenda, p_tipo, p_color, p_material, p_descripcion, p_manchas, p_codigo_orden);
END $$
DELIMITER ;
CALL sp_prenda_registrar (
"ORD033-P01", "camisas", "blanca", "seda", "camisa blanca casual", "no", 31);

DELIMITER $$
create procedure sp_aplica_registrar (
IN p_codigo_orden_prenda varchar (255),
IN p_id_servicio tinyint unsigned
)
begin
INSERT INTO aplica (codigo_orden_prenda, id_servicio) VALUES
(p_codigo_orden_prenda, p_id_servicio);
END $$
DELIMITER ;
CALL sp_aplica_registrar (
"ORD033-P01", 31);

/* CONSULTAS MULTITABLA ---------------------------------------------------------------------------------------------*/
/*ordenes con el nombre del cliente y del usuario que las recibio MULTITABLA*/
DELIMITER $$
create procedure  sp_orden_consultar_clientes_usuarios()
begin
    SELECT orden.codigo, cliente.nombre as nombre_cliente, usuario.nombre as nombre_usuario, orden.fecha_de_recepcion,
    orden.estado_de_orden, orden.valor_a_pagar FROM orden
    INNER JOIN cliente on orden.telefono_cliente = cliente.telefono
    INNER JOIN usuario on orden.id_usuario = usuario.id_usuario;
END $$
DELIMITER ;
CALL sp_orden_consultar_clientes_usuarios();

/* Prendas de cada orden y el servicio aplicado MULTITABLA */
DELIMITER $$
create procedure sp_prendas_consultar_servicios()
begin
    SELECT orden.codigo, cliente.nombre as nombre_cliente, prenda.codigo_orden_prenda, prenda.tipo,
        prenda.color, servicio.descripcion_del_servicio FROM orden
    INNER JOIN cliente on orden.telefono_cliente = cliente.telefono
    INNER JOIN prenda on orden.codigo = prenda.codigo_orden
    INNER JOIN aplica on prenda.codigo_orden_prenda = aplica.codigo_orden_prenda
    INNER JOIN servicio on aplica.id_servicio = servicio.id_servicio;
END $$
DELIMITER ;
CALL sp_prendas_consultar_servicios();

/* Pagos de cada orden, junto con el cliente MULTITABLA */
DELIMITER $$
create procedure sp_pagos_consultar_clientes()
begin
    SELECT orden.codigo, cliente.nombre as nombre_cliente, pago.fecha_de_pago, pago.metodo_de_pago,
        pago.tipo_de_pago, pago.total as valor_pagado, pago.saldo_pendiente FROM orden
	INNER JOIN cliente on orden.telefono_cliente = cliente.telefono
    INNER JOIN pago on orden.codigo = pago.codigo_orden;
END $$
DELIMITER ;
CALL sp_pagos_consultar_clientes();

/* Órdenes que tienen saldo pendiente MULTITABLA */
DELIMITER $$
create procedure sp_orden_consultar_saldos_pendientes()
begin
    SELECT orden.codigo, cliente.nombre as nombre_cliente, cliente.telefono, pago.metodo_de_pago,
        pago.total as valor_pagado, pago.saldo_pendiente FROM orden
    INNER JOIN cliente on orden.telefono_cliente = cliente.telefono
    INNER JOIN pago on orden.codigo = pago.codigo_orden 
    WHERE pago.saldo_pendiente > 0;
END $$
DELIMITER ;
CALL sp_orden_consultar_saldos_pendientes();

/* Usuarios con su correo y teléfono MULTITABLA */
DELIMITER $$
create procedure sp_usuarios_consultar_correo_telefono()
begin
    SELECT usuario.id_usuario, usuario.nombre, usuario.apellido, usuario.tipo_de_usuario, 
		correo.correo_electronico, telefono.telefono FROM usuario
    INNER JOIN correo on usuario.id_usuario = correo.id_usuario
    INNER JOIN telefono on usuario.id_usuario = telefono.id_usuario;
END $$
DELIMITER ;
CALL sp_usuarios_consultar_correo_telefono();

/* CONSULTAS ESPECIFICAS ----------------------------------------------------------------------------*/
/* Usuario por documento */
delimiter $$
create procedure sp_usuario_consultar_documento (
	IN p_num_documento int unsigned
)
begin 
SELECT id_usuario, tipo_de_usuario, tipo_de_documento, num_documento, nombre, apellido, 
fecha_de_nacimiento, genero, estado_civil, direccion FROM usuario 
WHERE num_documento = p_num_documento;
END $$
delimiter ;
CALL sp_usuario_consultar_documento(1023456781);

/* Usuarios por rol */
DELIMITER $$
create procedure sp_usuario_consultar_rol (
IN p_tipo_de_usuario enum ("administrador", "encargado de recepcion", "encargado de ciclo de lavado y secado")
)
begin
    SELECT * FROM usuario
    WHERE tipo_de_usuario = p_tipo_de_usuario;
END $$
DELIMITER ;
CALL sp_usuario_consultar_rol("administrador");

/* cliente por teléfono */
DELIMITER $$
create procedure sp_cliente_consultar_telefono (
IN p_telefono int unsigned
)
begin
    SELECT * FROM cliente
    WHERE telefono = p_telefono;
END $$
DELIMITER ;
CALL sp_cliente_consultar_telefono(3104567891);

/* Cliente por documento */
DELIMITER $$
create procedure sp_cliente_consultar_documento (
IN p_numero_documento int unsigned
)
begin
    SELECT * FROM cliente
    WHERE numero_tipo_de_documento = p_numero_documento;
END $$
DELIMITER ;
CALL sp_cliente_consultar_documento(1001234501);

/* Servicios activos */
DELIMITER $$
create procedure sp_servicios_activos_consultar ()
begin
    SELECT * FROM servicio
    WHERE estado = "A";
END $$
DELIMITER ;
CALL sp_servicios_activos_consultar();

/* Ordenes por cliente */
DELIMITER $$
create procedure sp_orden_consultar_cliente (
IN p_telefono int unsigned
)
begin
    SELECT * FROM orden
    WHERE telefono_cliente = p_telefono;
END $$
DELIMITER ;
CALL sp_orden_consultar_cliente(3104567891);

/* Modificacion  ---------------------------------------------------------------------------------------*/
/* Modificar usuario */
DELIMITER $$
CREATE PROCEDURE sp_usuario_modificar (
IN p_id_usuario  tinyint unsigned,
IN p_nombre varchar(255),
IN p_apellido varchar(255),
IN p_direccion varchar(255)
)
begin
    UPDATE usuario set nombre = p_nombre, apellido = p_apellido, direccion = p_direccion
    WHERE id_usuario = p_id_usuario;
END $$
DELIMITER ;
CALL sp_usuario_modificar (1, 'Carlos', 'Perez', 'Calle 20');
CALL sp_usuario_modificar (1, 'Carlos', 'Penagos', 'Calle 80');

/* Modificar cliente */
DELIMITER $$
create procedure sp_modificar_cliente (
IN p_telefono int unsigned,
IN p_nombre varchar(255),
IN p_correo_1 varchar(255),
IN p_correo_2 varchar(255)
)
begin
    UPDATE cliente set nombre = p_nombre, correo_electronico_1 = p_correo_1, correo_electronico_2 = p_correo_2
    WHERE telefono = p_telefono;
END $$
DELIMITER ;
CALL sp_modificar_cliente(
3104567891, 'Mariana Gomez', 'mariana@gmail.com', NULL);

/* Modificar servicio */
DELIMITER $$
create procedure sp_servicio_modificar (
IN p_id_servicio tinyint unsigned,
IN p_descripcion varchar(255),
IN p_precio decimal
)
begin
    UPDATE servicio set descripcion_del_servicio = p_descripcion, precio_del_servicio = p_precio
    WHERE id_servicio = p_id_servicio;
END $$
DELIMITER ;
CALL sp_servicio_modificar (1, 'Lavado especial', 18000);

/* Modificar orden */
DELIMITER $$
create procedure sp_orden_modificar (
IN p_codigo smallint unsigned,
IN p_fecha_entrega datetime,
IN p_observaciones varchar(255)
)
begin
    UPDATE orden set fecha_estimada_de_entrega = p_fecha_entrega, observaciones = p_observaciones
    WHERE codigo = p_codigo;
END $$
DELIMITER ;
CALL sp_orden_modificar(
1, "2026-11-30 10:00:00", "Nueva fecha de entrega");

/* Modificar características de una prenda */
DELIMITER $$
create procedure sp_prenda_modificar (
IN p_codigo_orden_prenda varchar(255),
IN p_tipo varchar (255),
IN p_color varchar (255),
IN p_material varchar (255),
IN p_descripcion varchar (255),
IN p_manchas  enum ("si", "no")
)
BEGIN
    UPDATE prenda set tipo = p_tipo, color = p_color, material = p_material, descripcion = p_descripcion, manchas = p_manchas
    WHERE codigo_orden_prenda = p_codigo_orden_prenda;
END $$
DELIMITER ;
CALL sp_prenda_modificar(
"ORD001-P01", "camisas", "Azul", "algodon", "Camisa azul", "no");

/* CAMBIO DE ESTADO --------------------------------------------------------------------------------------------------------------------------------*/
/* DESACTIVAR USUARIO */
DELIMITER $$
create procedure sp_usuario_desactivar(
    IN p_id_usuario tinyint unsigned
)
begin
    IF EXISTS (
        SELECT 1 FROM usuario
        WHERE id_usuario = p_id_usuario
    ) THEN

        UPDATE usuario
        set estado = 'I'
        WHERE id_usuario = p_id_usuario
        and estado = 'A';

        IF ROW_COUNT() > 0 THEN
            SELECT 'Usuario desactivado correctamente' as mensaje;
        ELSE
            SELECT 'El usuario ya se encuentra inactivo' as mensaje;
        END IF;

    ELSE
        SELECT 'El usuario no existe' as mensaje;
    END IF;
END $$
DELIMITER ;
CALL sp_usuario_desactivar(1);
CALL sp_usuario_desactivar(2);
CALL sp_usuario_desactivar(3);
CALL sp_usuario_desactivar(4);
CALL sp_usuario_desactivar(5);
CALL sp_usuario_desactivar(6);

/* DESACTIVAR CLIENTE */
DELIMITER $$
create procedure sp_cliente_desactivar(
    IN p_telefono int unsigned
)
begin
    UPDATE cliente
    set estado = 'I'
    WHERE telefono = p_telefono
    and estado = 'A';

    IF ROW_COUNT() > 0 THEN
        SELECT 'Cliente desactivado correctamente' as mensaje;
    ELSE
        SELECT 'Cliente inexistente o ya inactivo' as mensaje;
    END IF;
END $$
DELIMITER ;
CALL sp_cliente_desactivar(3104567891);

/* DESACTIVAR SERVICIO */
DELIMITER $$
create procedure sp_servicio_desactivar(
    IN p_id_servicio tinyint unsigned
)
begin
    UPDATE servicio
    set estado = 'I'
    WHERE id_servicio = p_id_servicio
    and estado = 'A';

    IF ROW_COUNT() > 0 THEN
        SELECT 'Servicio desactivado correctamente' as mensaje;
    ELSE
        SELECT 'El servicio no existe o ya está inactivo' as mensaje;
    END IF;
END $$
DELIMITER ;
CALL sp_servicio_desactivar(1);
CALL sp_servicio_desactivar(10);
CALL sp_servicio_desactivar(25);

/* TRIGGER ---------------------------------------------------------------------------------------------------------------*/
/*calcula saldo pendiente de cada pago*/
DELIMITER $$
CREATE TRIGGER tr_calcular_saldo_pago
BEFORE INSERT ON pago
FOR EACH ROW
BEGIN
    DECLARE v_valor_orden DECIMAL;
    DECLARE v_total_pagado DECIMAL;

    SELECT valor_a_pagar INTO v_valor_orden
    FROM orden 	
    WHERE codigo = NEW.codigo_orden;

    SELECT COALESCE(SUM(total), 0) INTO v_total_pagado
    FROM pago
    WHERE codigo_orden = NEW.codigo_orden;

    IF NEW.total <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El valor del pago debe ser mayor que cero';
    END IF;

    IF NEW.total + v_total_pagado > v_valor_orden THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El pago supera el valor pendiente de la orden';
    END IF;

    SET NEW.saldo_pendiente =
        v_valor_orden - (v_total_pagado + NEW.total);

    IF NEW.saldo_pendiente = 0 THEN
        SET NEW.estado_de_pago = 'pago completo';
        SET NEW.tipo_de_pago = 'pago completo';
    ELSE
        SET NEW.estado_de_pago = 'saldo pendiente';
        SET NEW.tipo_de_pago = 'abono';
    END IF;
END $$
DELIMITER ;
/* PRUEBAS DE FUNCIONAMIENTO DE TRIGGERS */
INSERT INTO pago (metodo_de_pago, fecha_de_pago, tipo_de_pago, estado_de_pago, total, saldo_pendiente,
		comprobante, observaciones_de_pago, descuento, comision, impuesto, codigo_orden) VALUES (
        'nequi',NOW(),'abono','saldo pendiente',7000, 0,'si','Abono para completar la orden',0,0,0,2
);

INSERT INTO pago (metodo_de_pago, fecha_de_pago, tipo_de_pago, estado_de_pago, total, saldo_pendiente,
		comprobante, observaciones_de_pago, descuento, comision, impuesto, codigo_orden) VALUES (
        'nequi',NOW(),'abono','saldo pendiente',5000, 0,'si','Abono para completar la orden',0,0,0,5
);

INSERT INTO pago (metodo_de_pago, fecha_de_pago, tipo_de_pago, estado_de_pago, total, saldo_pendiente,
    comprobante, observaciones_de_pago, descuento, comision, impuesto, codigo_orden) VALUES (
    'efectivo', NOW(), 'abono', 'saldo pendiente', 15000, 0, 'no', 'Prueba de pago superior al saldo', 0, 0, 0, 2
);

INSERT INTO pago (metodo_de_pago, fecha_de_pago, tipo_de_pago, estado_de_pago, total, saldo_pendiente,
    comprobante, observaciones_de_pago, descuento, comision, impuesto, codigo_orden) VALUES (
    'efectivo', NOW(), 'abono', 'saldo pendiente', 0, 0, 'no', 'Prueba de pago en cero', 0, 0, 0, 2
);

/*No permite que se asigne un servicio inactivo*/
DELIMITER $$
CREATE TRIGGER tr_validar_servicio_activo
BEFORE INSERT ON aplica
FOR EACH ROW 
BEGIN

    DECLARE v_estado CHAR(1);

    SELECT estado INTO v_estado
    FROM servicio
    WHERE id_servicio = NEW.id_servicio;

    IF v_estado <> 'A' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No se puede asignar un servicio inactivo a una prenda';
    END IF;

END $$
DELIMITER ;
/* PRUEBAS DE FUNCIONAMIENTO DE TRIGGERS */
INSERT INTO aplica (codigo_orden_prenda, id_servicio)
VALUES ('ORD030-P01', 2);

INSERT INTO aplica (codigo_orden_prenda, id_servicio)
VALUES ('ORD030-P01', 1);

/* CONSULTAS GENERALES POR TABLA ------------------------------------------------------------------------------------------------------*/
SELECT * FROM usuario;	
SELECT * FROM cliente;
SELECT * FROM servicio;
SELECT * FROM referencia_personal;
SELECT * FROM referencia_laboral;
SELECT * FROM educacion;
SELECT * FROM correo;
SELECT * FROM telefono;
SELECT * FROM orden;
SELECT * FROM pago;
SELECT * FROM prenda;
SELECT * FROM aplica;
