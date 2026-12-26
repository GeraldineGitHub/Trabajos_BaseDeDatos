--
-- Version: 25-Sept-2023
--
-- Manual: https://www.postgresql.org/files/documentation/pdf/13/postgresql-13-A4.pdf
--         https://www.postgresql.org/docs/manuals/
--
--
-- pasw: 1234
--
-- +-------------------------------------------------------------------+
-- |              Base de datos de la Universidad                      |
-- +-------------------------------------------------------------------+
--
-- Modelo Relacional de la base de datos DBFacu:
--   - CARRERAS     (*Id,Nom)
--   - MATERIAS	    (*Mat, Nombre, Id_carr) 
--   - ALUMNOS	    (*Leg, Nom, Ape, fec_nac, cuota, matr, id_carr, localidad)
--   - FINALES	    (*Fec, *Mat, *Leg, Nota)
--   - Profesores   (*Prof,NyA)
--   - Cursos       (*Mat, Prof, *Anio)
--   - Inscripciones(*Mat, *Anio, *Leg)
--
------------------------------------------------------------------------------
--
-- Objetivo de la clase: > Sentencia "Create Table"
------------------------------------------------------------------------------
--
-- DROP TABLE
--
Drop Table If Exists Finales;
Drop Table If Exists Alumnos;
Drop Table If Exists Materias;
Drop Table If Exists Carreras;
--
------------------------------------------------------------------------------
-- Generar DB: DBFacu + Tools + Query Tool
------------------------------------------------------------------------------
-- En Query Editor
--
--
-- CREAR LA TABLA CARRERAS(*ID,NOM)
--   -> Id es un char de 4 bytes y > ' '
--   -> NOM es de 40 caracteres como maximo
--
--
Create table carreras 
 (id     char(4) primary key,
  nom    varchar(40),
 CONSTRAINT CHK_Carreras_id CHECK (id > ' '));
-- -----------------------------------------------------------------------------
-- Tipos de datos que usaremos: Char, Varchar, Int, Dec, Date, Time y Timestamp
-- -----------------------------------------------------------------------------
--
-- CREAR LA TABLA MATERIAS(*MAT > 0, NOMBRE char(20))
--
--
Create table materias 
 (mat    integer,
  nombre varchar(20)
 CONSTRAINT CHK_Materias_mat CHECK (mat >  0));
--
ALTER TABLE materias ADD CONSTRAINT Pk_Materias PRIMARY KEY(mat);
--
-- 
-- CREAR LA TABLA ALUMNOS(*LEG,NOM,APE,CUOTA,MATR,ID_CARR)
--   -> legajo > 50
--   -> valor default para apellido = 'Desconocido'
--   -> Indicar FKs
--   -> ASIGNAR LAS OPCIONES ON UPDATE + ON DELETE
--      (Cascade, Set Null, Set Default, No Action)
--
--
Create table alumnos 
(leg    int,
 nom    varchar(20),
 ape    varchar(20) not null default 'Desconocido',
 fec_nac date,
 cuota  decimal(9,2),
 matr   decimal(9,2),
 id_carr char(4) );
--
ALTER TABLE Alumnos ADD CONSTRAINT Pk_Alumnos PRIMARY KEY(leg);
ALTER TABLE Alumnos ADD CONSTRAINT CHK_Materias_mat CHECK (matr > 50);
ALTER TABLE Alumnos ADD CONSTRAINT FK_Alumnos_id_carr FOREIGN KEY (id_carr)
            REFERENCES carreras  ON UPDATE cascade ON DELETE no action;
--
-- Un Alter se puede droppear y generar nuevamente. 
--  -> ALTER TABLE ALUMNOS DROP CONSTRAINT FK_Alumnos;
--
-- Las opciones para ON UPDATE/ON DELETE son: Cascade, No Action, Set Default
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
Create table finales 
(fec    date,
 mat    int,
 leg    int,
-- nota   int CHECK (nota >= 0 AND nota <= 10),
 nota   int,
 CONSTRAINT CHK_NOTA  CHECK (nota >=0 AND nota <= 10),
 CONSTRAINT CHK_FECHA CHECK (fec >= '2000-01-01'),
 PRIMARY KEY (fec, mat, leg),
 FOREIGN KEY (mat) REFERENCES materias ON UPDATE CASCADE ON DELETE NO ACTION,
 FOREIGN KEY (leg) REFERENCES alumnos  ON UPDATE CASCADE ON DELETE CASCADE);
--
-- Drop Table - Que pasa si eliminamos primero Carreras??
-- 
------------------------------------------------------------------------------
---------------------------- F  I  N   -  C R E A T E   T A B L E ------------
------------------------------------------------------------------------------

