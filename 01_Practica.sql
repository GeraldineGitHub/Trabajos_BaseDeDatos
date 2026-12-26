-- +-------------------------------------------------------------------+
-- |              Base de datos de la Universidad                      |
-- +-------------------------------------------------------------------+
--
-- Modelo Relacional de la base de datos DBFacu:
--   - CARRERAS     (*Id,Nom)
--   - MATERIAS	    (*Mat, Nombre) 
--   - ALUMNOS	    (*Leg, Nom, Ape, fec_nac, cuota, matr, id_carr, localidad)
--   - FINALES	    (*Fec, *Mat, *Leg, Nota)
--   - Profesores   (*Prof,NyA)
--   - Cursos       (*Mat, Prof, *Anio)
--   - Inscripciones(*Mat, *Anio, *Leg)
--
-- Instrucciones:
--   -> Ejecutar: Drop database If Exists DBFacu;
--                Create database DBFacu; 
--   -> Conectarse a la base DBFacu
--   -> Ejecutar el siguiente Scrip para generar las tablas y poblarlas
--
--                                                  Version: 2023-10-01
--
------------------Inicio script -----------------------------------------
--
Set Schema 'public'; 
Show search_path;
--
-- Drops:
Drop View If Exists finales_sist_aprobados;
Drop View If Exists alumnos_con_bd;
Drop View If Exists promedio_2008_2009;
Drop View If Exists alum_bd;
Drop View If Exists alum_bd_con_aplazo;
Drop View If Exists alum_bd_sin_aplazo;
Drop View IF EXISTS Finales_Sist_Aprobados;
Drop View IF EXISTS Alumnos_Con_BD;
Drop View IF EXISTS Promedio_2008_2009;
Drop View IF EXISTS Promedio_ConBD_2008_2009;
Drop View IF EXISTS Alum_BD_con_Aplazo;
Drop View IF EXISTS Alum_BD_sin_Aplazo;
Drop View IF EXISTS Alum_BD;
Drop View If exists finales_sist_aprobados;

Drop Table If Exists Finales;
Drop Table If Exists Alumnos;
Drop Table If Exists Materias;
Drop Table If Exists Carreras;
Drop Table If Exists Inscripciones;
Drop Table If Exists Cursos;
Drop Table If Exists Profesores;
--
--
-- CREAR LA TABLA CARRERAS(*ID,NOM)
--   -> id es un char de 4 bytes y > ' '
--   -> NOM es de 40 caracteres como maximo
--
--
Create table carreras 
(id     char(4) primary key,
 nom    varchar(40),
CONSTRAINT CHK_Carreras_id CHECK (id > ' '));
--
-- CREAR LA TABLA MATERIAS(*MAT,NOMBRE)
--   -> mat > 0
--
--
Create table materias 
(mat    integer,
 nombre varchar(20),
CONSTRAINT CHK_Materias_mat CHECK (mat >  0));
--
ALTER TABLE materias ADD CONSTRAINT Pk_Materias PRIMARY KEY(mat);
--
-- 
-- CREAR LA TABLA ALUMNOS(*LEG,NOM,APE,CUOTA,MATR,ID_CARR,LOCALIDAD)
--   -> legajo > 50
--   -> valor default para apellido = 'Desconocido'
--   -> Indicar FKs
--   -> ASIGNAR LAS OPCIONES ON UPDATE + ON DELETE
--      (Cascade, Set Null, Set Default   No Action)
--
--
Create table alumnos 
(leg    int,
 nom    varchar(20),
 ape    varchar(20) not null default 'Desconocido',
 fec_nac date,
 cuota  decimal(9,2),
 matr   decimal(9,2),
 id_carr char(4),
 localidad varchar(20) );
--
ALTER TABLE Alumnos ADD CONSTRAINT Pk_Alumnos PRIMARY KEY(leg);
ALTER TABLE Alumnos ADD CONSTRAINT CHK_Alumnos_leg CHECK (leg > 50);
ALTER TABLE Alumnos ADD CONSTRAINT FK_Alumnos_id_carr FOREIGN KEY (id_carr)
            REFERENCES carreras  ON UPDATE CASCADE ON DELETE Set Null;
--
--
--ALTER TABLE Alumnos ADD CONSTRAINT FK_Alumnos_id_carr FOREIGN KEY (id_carr)
--            REFERENCES carreras  ON UPDATE set null ON DELETE set default;
--
--
-- CREAR LA TABLA FINALES(*FEC,*MAT(FK),*LEG(FK),NOTA) 
-- CONSIDERAR:
--   -> VALIDAR NOTAS
--   -> VALIDAR FECHA >= A 1-ENE-2000
--   -> Indicar FKs
--   -> ASIGNAR LAS OPCIONES ON UPDATE + ON DELETE
--       
--
--
Create table finales 
(fec    date,
 mat    int,
 leg    int,
 nota   int,
 CONSTRAINT CHK_NOTA  CHECK (nota >=0 AND nota <= 10),
 CONSTRAINT CHK_FECHA CHECK (fec >= '2000-01-01'),
 PRIMARY KEY (fec, mat, leg),
 FOREIGN KEY (mat) REFERENCES materias ON UPDATE CASCADE ON DELETE NO ACTION,
 FOREIGN KEY (leg) REFERENCES alumnos  ON UPDATE CASCADE ON DELETE Set Default);
--
-- ejecutar para poblar las tablas
--
BEGIN TRANSACTION;
INSERT INTO CARRERAS VALUES ('SIST','LICENCIATURA DE SISTEMAS');
INSERT INTO CARRERAS VALUES ('ADMN','LICENCIATURA DE ADMIN. DE EMPRESA');
INSERT INTO CARRERAS VALUES ('BOGA','ABOGACIA');
COMMIT;
--
--
--
BEGIN TRANSACTION;
INSERT INTO ALUMNOS VALUES ( 69,'Juan','Martinez','2000-01-12',500,700,'SIST','Merlo');
INSERT INTO ALUMNOS VALUES (109,'Pedro','Garcia', '2000-02-22',550,600,'SIST','Moron');
INSERT INTO ALUMNOS VALUES (138,'Pablo','Perez',  '2000-03-02',550,700,'BOGA','Merlo');
INSERT INTO ALUMNOS VALUES (160,'Silvana','Gomez','2000-04-12',600,600,'ADMN','Ramos');
INSERT INTO ALUMNOS VALUES (179,'Natalia','Lopez','2000-01-22',500,550,'BOGA','Merlo');
INSERT INTO ALUMNOS VALUES (194,'Pamela','Gil',   '2000-02-02',550,700,'BOGA','Moron');
INSERT INTO ALUMNOS VALUES (207,'Juan Pablo','Santos','2000-03-12',500,600,'SIST','Ramos');
INSERT INTO ALUMNOS VALUES (210,'Gaston','Sanchez','2000-05-23',200,600,'SIST','Ramos');
INSERT INTO ALUMNOS (leg, nom, localidad) VALUES (400,'Pablo','Merlo');
INSERT INTO ALUMNOS (leg, localidad) VALUES (51,'Merlo');
COMMIT;	
--
--
--
BEGIN TRANSACTION;
INSERT INTO MATERIAS VALUES (1000,'??');
INSERT INTO MATERIAS VALUES (1001,'BD I');
INSERT INTO MATERIAS VALUES (1002,'BD II');
INSERT INTO MATERIAS VALUES (1003,'LEGALES');
INSERT INTO MATERIAS VALUES (1004,'PROG I');
INSERT INTO MATERIAS VALUES (1005,'PROG II');
INSERT INTO MATERIAS VALUES (1006,'REDES I');
INSERT INTO MATERIAS VALUES (1007,'REDES II');
INSERT INTO MATERIAS VALUES (1008,'ADMIN EMPRESA');
--
-- 'Materia mal asignada'
---
--INSERT INTO MATERIAS (mat) VALUES (5000);
COMMIT;	
--
BEGIN TRANSACTION;
INSERT INTO FINALES VALUES ('2008/12/10',1000,69,8);
INSERT INTO FINALES VALUES ('2008/12/10',1001,69,8);
INSERT INTO FINALES VALUES ('2008/12/13',1002,69,7);
INSERT INTO FINALES VALUES ('2008/12/15',1003,69,5);
INSERT INTO FINALES VALUES ('2009/03/21',1004,69,6);
INSERT INTO FINALES VALUES ('2008/12/10',1005,69,6);
INSERT INTO FINALES VALUES ('2008/12/10',1006,69,6);
INSERT INTO FINALES VALUES ('2008/12/10',1007,69,9);
INSERT INTO FINALES VALUES ('2008/12/10',1008,69,6);

INSERT INTO FINALES VALUES ('2008/12/10',1000,109,6);
INSERT INTO FINALES VALUES ('2008/12/10',1001,109,6);
INSERT INTO FINALES VALUES ('2008/12/13',1002,109,2);
INSERT INTO FINALES VALUES ('2008/12/15',1003,109,5);
INSERT INTO FINALES VALUES ('2009/03/21',1004,109,6);

INSERT INTO FINALES VALUES ('2008/12/10',1001,138,4);
INSERT INTO FINALES VALUES ('2008/03/22',1002,138,2);
INSERT INTO FINALES VALUES ('2008/06/11',1002,138,2);
INSERT INTO FINALES VALUES ('2008/12/13',1002,138,2);
INSERT INTO FINALES VALUES ('2009/03/21',1002,138,6);
INSERT INTO FINALES VALUES ('2008/12/15',1003,138,4);
INSERT INTO FINALES VALUES ('2009/03/21',1000,138,5);
INSERT INTO FINALES VALUES ('2008/12/15',1004,138,4);
INSERT INTO FINALES VALUES ('2009/2/15',1005,138,4);
INSERT INTO FINALES VALUES ('2009/3/15',1006,138,4);
INSERT INTO FINALES VALUES ('2009/6/15',1007,138,4);
INSERT INTO FINALES VALUES ('2009/7/15',1008,138,4);

INSERT INTO FINALES VALUES ('2008/12/10',1000,160,8);
INSERT INTO FINALES VALUES ('2008/12/13',1008,160,7);
INSERT INTO FINALES VALUES ('2008/12/15',1003,160,10);

INSERT INTO FINALES VALUES ('2008/12/10',1000,179,4);
INSERT INTO FINALES VALUES ('2008/12/10',1006,179,4);
INSERT INTO FINALES VALUES ('2009/03/21',1007,179,2);
INSERT INTO FINALES VALUES ('2008/12/13',1007,179,2);
INSERT INTO FINALES VALUES ('2009/02/11',1003,179,4);

INSERT INTO FINALES VALUES ('2008/12/10',1000,207,3);
INSERT INTO FINALES VALUES ('2008/12/10',1001,207,4);
INSERT INTO FINALES VALUES ('2008/12/13',1002,207,2);
INSERT INTO FINALES VALUES ('2008/03/21',1002,207,6);
INSERT INTO FINALES VALUES ('2009/02/11',1003,207,2);
INSERT INTO FINALES VALUES ('2009/05/11',1003,207,2);
INSERT INTO FINALES VALUES ('2009/03/21',1003,207,6);

INSERT INTO FINALES VALUES ('2008/12/13',1002,51,2);
INSERT INTO FINALES VALUES ('2008/12/13',1003,51,2);
INSERT INTO FINALES VALUES ('2009/03/21',1004,51,7);

INSERT INTO FINALES VALUES ('2008/12/10',1000,210,8);
INSERT INTO FINALES VALUES ('2008/12/10',1001,210,6);
INSERT INTO FINALES VALUES ('2008/12/13',1002,210,2);
INSERT INTO FINALES VALUES ('2008/12/15',1003,210,5);
INSERT INTO FINALES VALUES ('2009/03/21',1004,210,6);
INSERT INTO FINALES VALUES ('2008/12/10',1005,210,3);
COMMIT;	
----------------------------------------------------------------------------
--
-- Tablas adicionales
--
--
-- Crear las tablas Profesores, Cursos e Inscripciones
--
Create table Profesores (prof int, nya varchar(30));
Insert into Profesores Values (   1, 'Juan Garcia');
Insert into Profesores Values (   2, 'Jose Perez');
--
Create table Cursos(mat int, anio int, prof int);
Insert into Cursos Values (1001, 2008, 1);
Insert into Cursos Values (1001, 2009, 3);
Insert into Cursos Values (1002, 2008, 1);
Insert into Cursos Values (1002, 2009, 1);
Insert into Cursos Values (1003, 2008, 2);
Insert into Cursos Values (1003, 2009, 1);
Insert into Cursos Values (1009, 2008, 2);
--
Create table Inscripciones(mat int, anio int, leg int);
Insert into Inscripciones Values (1001, 2008,  69);
Insert into Inscripciones Values (1001, 2008, 109);
Insert into Inscripciones Values (1001, 2008, 138);
Insert into Inscripciones Values (1001, 2009, 160);
Insert into Inscripciones Values (1001, 2009, 179);
Insert into Inscripciones Values (1001, 2009, 400);
Insert into Inscripciones Values (1001, 2009, 111);
Insert into Inscripciones Values (1002, 2008,  69);
Insert into Inscripciones Values (1002, 2008, 160);
Insert into Inscripciones Values (1008, 2008,  69);
Insert into Inscripciones Values (1002, 2009, 138);
--
------------------Fin script ----------------------------------------------

