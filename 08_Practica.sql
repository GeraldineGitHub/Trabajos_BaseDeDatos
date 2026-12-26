-- 
-- Materia: Base de Datos 1
-- Fecha: 24/03/2024
--
-- =====================================================================
--               Base de datos "Universidad Nova".                       
-- =====================================================================
--
-- Modelo Relacional de la base de datos:
-- CARRERAS     (*Id,Nom)
-- ALUMNOS	    (*Leg, Nom, Ape, id_carr, localidad)
-- MATERIAS	    (*Mat, Nombre) 
-- FINALES	    (*Fec, *Mat, *Leg, Nota)
-- Profesores   (*Prof,NyA)
-- Cursos       (*Mat, Prof, *Anio)
-- Inscripciones(*Mat, *Anio, *Leg)
--
-- =====================================================================

Set Schema 'public'; 
Show search_path;
--
-- Drops:
Drop View IF EXISTS Finales_Sist_Aprobados;
Drop View IF EXISTS Alumnos_Con_BD;
Drop View IF EXISTS Promedio_2008_2009;
Drop View IF EXISTS Promedio_ConBD_2008_2009;
Drop View IF EXISTS Alum_BD_con_Aplazo;
Drop View IF EXISTS Alum_BD_sin_Aplazo;
Drop View IF EXISTS Alum_BD;


drop view if exists finales_sist_aprobados;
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
--      (Cascade, Set Null, Set Default � No Action)
--
--
Create table alumnos 
(leg    int,
 nom    varchar(20),
 ape    varchar(20) not null default 'Desconocido',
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

Create table Profesores (prof int, nya varchar(30));
--
Create table Cursos(mat int, anio int, prof int);
--
Create table Inscripciones(mat int, anio int, leg int);

