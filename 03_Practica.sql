--
-- Version: 3-Oct-2023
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
-- Objetivo de la clase: > Select 
--                       > Funciones String, Numericas, Fecha
--                       > Like, iLike, Between, In, Exists, Is Null
--                       > SubSelect Correlacionados
--                       > Order by
------------------------------------------------------------------------------
--
-- Ejecutar: Para poblar las tablas "Base Alumnos - Script Datos.txt"
--          (Campus Virtual + Unidad IV + SQL - Scripts varios) 
--
------------------------------------------------------------------------------
--  Introduccion SELECT
------------------------------------------------------------------------------
--
--  SELECT <columnas>  FROM <lista de tablas> 
--   [WHERE <condiciones logicas> ]
--   [GROUP BY <columnas> ]
--   [HAVING <condiciones logicas> ]
--   [ORDER BY <columnas> ]
------------------------------------------------------------------------------
--
Select leg, nom, ape, fec_nac From Alumnos;
Select leg Legajo, nom Nombre, ape Apellido, fec_nac "Fec Nacimiento" From Alumnos;
Select * From Alumnos;
Select * From Alumnos Where Localidad = 'Merlo';
--
-- Funciones Numericas
Select Leg, Nom, Cuota, Cuota * 10, SIN(CUOTA), LOG(cuota), Trunc(SQRT(Cuota))
 From  Alumnos;
--
-- Funciones Texto: Left, Right, Substring, Concatenar 
Select Leg, Left(Nom,1), Nom, Right(Ape,2), SubString(Ape,2,3), Ape, 
       Nom || ', ' || Ape Nom_Ape 
  From Alumnos 
  Where left(Nom,1) = 'J' 
     or right(Ape,2) = 'ez'
     or SubString(Ape,2,3) = 'art'
--
--
-- Funciones Fecha
set datestyle = iso  ;  /* Formato: YYYY/MM/DD */
--
Select leg, nom, ape, fec_nac,
       date_part('year',Fec_nac) Anio, date_part('month',Fec_nac) Mes,
       date_part('day',Fec_nac) Dia,  
       Date_part('Year', Age(Current_Date, Fec_Nac)) Edad,
       Current_Date, Current_Time, Current_Timestamp
 From Alumnos Where date_part('month',Fec_nac) = 2;
--
Select leg, nom, ape, fec_nac,
       Extract(year from Fec_nac) Anio, Extract(month from Fec_nac) Mes,
       Extract(day from Fec_nac) Dia,   
       Age(Current_Date, Fec_Nac),
       Extract(Year from Age(Current_Date, Fec_Nac)) Edad,
       Current_Date, Current_Time, Current_Timestamp
 From Alumnos Where Extract(month from Fec_nac) = 2;
--
 select extract(year    from  timestamp'2009-12-31 12:25:50'); /* Retorna el a o '2009'  */ 
 select extract(month   from  timestamp'2009-12-31 12:25:50'); /* Retorna el mes '12'  */ 
 select extract(day     from  timestamp'2009-12-31 12:25:50'); /* Retorna el d a '31'  */ 
 select extract(hour    from  timestamp'2009-12-31 12:25:50'); /* Retorna la hora '12'  */ 
 select extract(minute  from  timestamp'2009-12-31 12:25:50'); /* Retorna el minuto '25' */ 
 select extract(second  from  timestamp'2009-12-31 12:25:50'); /* Retorna el segundo '50'  */ 
 select extract(century from  timestamp'2009-12-31 12:25:50'); /* Retorna el siglo '21'  */ 
--
-- Funcion: Is Null
Select * From Alumnos ;
Select * From Alumnos where cuota = 0;
Select * From Alumnos where cuota is null;
Select * From Alumnos where cuota is not null;
------------------------------------------------------------------------------
-- Funciones Logicas: Like, iLike, Between, In, Exists, Is Null
------------------------------------------------------------------------------
-- Funcion: Like
Select Leg, Nom, Ape From Alumnos Where Ape Like '_o%ez';
Select Leg, Nom, Ape From Alumnos Where Nom Like  '%pablo%';
--
-- Funcion: iLike
Select Leg, Nom, Ape From Alumnos Where Nom iLike '%pablo%';
Select Leg, Nom, Ape 
 From  Alumnos Where Ape Like '_o%ez' or Nom iLike '%pablo%';
--
-- Funcion: Between
Select * From Alumnos 
 Where Localidad = 'Merlo' And Cuota Between 200 And 500;
Select * From Alumnos 
 Where Localidad = 'Merlo' And Fec_Nac Between '2000/01/01' And '2000/01/31';
--
-- Funcion: In
--
-- In - Datos de los finales de los legajos 109, 138, 207
--
Select * From FINALES;
Select * From FINALES Where Leg In (109, 138, 207);
Select * From FINALES Where Leg Not In (109, 138, 207);
Select * From Alumnos
 Where Leg In (Select Leg From Finales Where Nota < 4);
Select * From Alumnos
 Where Leg Not In (Select Leg From Finales Where Nota < 4);
Select * From Alumnos a
 Where Leg In (Select f.Leg From Finales f Where a.leg = f.leg And Nota < 4);
--
-- Funcion: Exists
--
-- Alumnos que tienen (que existen) finales aplazados
-- 51, 109, 138, 179, 207, 210
--
Select * From Alumnos a
 Where Exists (Select 1 From Finales f Where a.leg = f.leg and Nota < 4) 
Select * From Alumnos a
 Where Not Exists (Select 1 From Finales f Where a.leg = f.leg and Nota < 4) 
--
--
Select Mat, Fec From FINALES
 Where Mat = 1003 And Fec Between '2008/06/01' AND '2009/03/30';
--
-- Se repite 1003 - 207
-- Se puede hacer como en el Algebra Relacional que elimina filas repetidas?
--
Select Distinct Mat, Fec From FINALES
 Where Mat = 1003 And Fec Between '2008/06/01' AND '2009/03/30';
--
-------------------------------------------------------------------------
--
--   Order by
--
-- Listar todos los FINALES del a o 2008 ordenados por fecha, materia
-- y legajo
--
--
Select Extract(year from Fec), Fec, Mat, Leg 
 From  FINALES Where Extract(year from Fec) = 2008
 order by Fec, Mat, Leg;
--
--
-- ...y si queremos ordenar Descendente x Fec y Ascendente x Mat y Leg?
Select Extract(year from Fec) Year_num, to_char(Fec,'YYYY') Year_Char, Fec, Mat, Leg 
 From  FINALES Where Fec Between '2008/01/01' And '2008/12/31'
 order by Fec DESC, Mat ASC, Leg ASC;
--
-- .... otras alternativas!!!
-- Order by: El ASC es optativo
Select Extract(year from Fec) Year_num, to_char(Fec,'YYYY') Year_Char, Fec, Mat, Leg 
 From  FINALES Where Fec Between '2008/01/01' And '2008/12/31'
 order by Fec DESC, Mat, Leg;
--
-- Order by: Se pueden numerar las columnas a ordenar
Select Extract(year from Fec) Year_num, to_char(Fec,'YYYY') Year_Char, Fec, Mat, Leg 
 From  FINALES Where Fec Between '2008/01/01' And '2008/12/31'
 order by 3 DESC, Mat, 5;
--
-------------------------------------------------------------------------
-------------------------------------------------------------------------
