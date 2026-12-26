--
-- Version: 9-Oct-2023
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
-- Objetivo del taller:  > Producto Cartesiano
--                       > Join: INNER, LEFT, RIGHT y FULL JOIN 
--                       > Group By - Having
--                       > Subselects Correlacionados
--
------------------------------------------------------------------------------
------------------------------------------------------------------------------
--
-- Ejecutar para poblar las tablas "Base Alumnos - Script Datos.txt"
-- (Campus Virtual + Unidad IV + SQL - Scripts varios) 
--
------------------------------------------------------------------------------
set datestyle = iso  ;    /* Setea las fechas como YYYY/MM/DD */
------------------------------------------------------------------------------
------------------------------------------------------------------------------
-- Como hacemos un producto cartesiano?
--
-- Alumnos que tienen mas de un final aprobado?
--
--
Select f1.leg, f1.mat, f1.nota, f2.leg, f2.mat, f2.nota
 From  Finales f1, Finales f2
 Order by f1.leg, f1.mat;
--
-- En AR, habria que agregar una Seleccion. Como seria?
-- Como hacemos un producto cartesiano MAS una seleccion?
--
--
Select f1.leg, f1.mat, f1.nota, f2.leg, f2.mat, f2.nota
 From  Finales f1, Finales f2
 Where f1.leg = f2.leg
   And f1.mat > f2.mat
   And f1.nota >= 4
   And f2.nota >= 4
 Order by f1.leg;
--
--
-- y si queremos los datos completos de los alumnos que tienen mas de un final aprobado?
--
--
Select * From Alumnos 
 Where leg in (Select f1.leg
		 From  Finales f1, Finales f2
		 Where f1.leg = f2.leg
		   And f1.mat > f2.mat
		   And f1.nota >= 4
		   And f2.nota >= 4 )
 Order by leg;
 
----------------------------------------------------------------------------------------------
-- Operaciones sobre conjuntos.
----------------------------------------------------------------------------------------------
-- UNION con eliminacion de repetidos.
(
Select m.nombre AS materia, a.nom AS alumno
 From Finales f, Materias m, Alumnos a, Carreras c
 Where f.mat = m.mat
   And f.leg = a.leg
   And c.id  = a.id_carr
   And c.nom ilike '%SISTEMAS%'
)
UNION
(
Select m.nombre AS materia, a.nom AS alumno
 From Finales f, Materias m, Alumnos a, Carreras c
 Where f.mat = m.mat
   And f.leg = a.leg
   And c.id  = a.id_carr
   And c.nom ilike '%ABOGACIA%'
)

-- UNION sin eliminacion de repetidos.
(
Select m.nombre AS materia, a.nom AS alumno
 From Finales f, Materias m, Alumnos a, Carreras c
 Where f.mat = m.mat
   And f.leg = a.leg
   And c.id  = a.id_carr
   And c.nom ilike '%SISTEMAS%'
)
UNION ALL
(
Select m.nombre AS materia, a.nom AS alumno
 From Finales f, Materias m, Alumnos a, Carreras c
 Where f.mat = m.mat
   And f.leg = a.leg
   And c.id  = a.id_carr
   And c.nom ilike '%ABOGACIA%'
)

-- INTERSECT (iNTERSECCION)
(
Select a.nom AS alumno
 From Finales f, Materias m, Alumnos a, Carreras c
 Where f.mat = m.mat
   And f.leg = a.leg
   And c.id  = a.id_carr
   And Fec Between '2008/02/01' AND '2008/03/31'
   And c.nom ilike '%SISTEMAS%'
)
INTERSECT
(
Select a.nom AS alumno
 From Finales f, Materias m, Alumnos a, Carreras c
 Where f.mat = m.mat
   And f.leg = a.leg
   And c.id  = a.id_carr
   And Fec Between '2009/02/01' AND '2009/03/31'
   And c.nom ilike '%SISTEMAS%'
)

-- EXCEPT (DIFERENCIA) con eliminacion de repetidos.
(
Select m.nombre AS materia, a.nom AS alumno
 From Finales f, Materias m, Alumnos a, Carreras c
 Where f.mat = m.mat
   And f.leg = a.leg
   And c.id  = a.id_carr
   And c.nom ilike '%SISTEMAS%'
)
EXCEPT
(
Select m.nombre AS materia, a.nom AS alumno
 From Finales f, Materias m, Alumnos a, Carreras c
 Where f.mat = m.mat
   And f.leg = a.leg
   And c.id  = a.id_carr
   And c.nom ilike '%ABOGACIA%'
)

-- EXCEPT (DIFERENCIA) SIN eliminacion de repetidos.
(
Select m.nombre AS materia, a.nom AS alumno
 From Finales f, Materias m, Alumnos a, Carreras c
 Where f.mat = m.mat
   And f.leg = a.leg
   And c.id  = a.id_carr
   And c.nom ilike '%SISTEMAS%'
)
EXCEPT ALL
(
Select m.nombre AS materia, a.nom AS alumno
 From Finales f, Materias m, Alumnos a, Carreras c
 Where f.mat = m.mat
   And f.leg = a.leg
   And c.id  = a.id_carr
   And c.nom ilike '%ABOGACIA%'
)

 
--
------------------------------------------------------------------------------
--
-- Join (Producto cartesiano + Seleccion)
--
-- Finales de Marzo del 2009. Indicar el Nombre de la Mat
--
Select f.*, m.*
 From Finales f, Materias m
 Where f.mat = m.mat
   And Fec Between '2009/02/01' AND '2009/03/31'
 Order by f.leg;
--
-- Al igual que con AR, existe Join � Inner Join
--
Select f.*, m.*
 From Finales f Inner Join Materias m On f.mat = m.mat
 Where Fec Between '2009/02/01' AND '2009/03/31'
 Order by f.leg;
--
-- Join con 3 o mas tablas
--
-- Finales de SISTEMAS de Marzo del 2009. 
-- Incluir los datos de la materia, de los alumnos y de la carrera del alumno 
--
--
Select f.*, nombre, a.nom, ape, c.nom
 From Finales f, Materias m, Alumnos a, Carreras c
 Where f.mat = m.mat
   And f.leg = a.leg
   And c.id  = a.id_carr
   And Fec Between '2009/02/01' AND '2009/03/31'
   And c.nom ilike '%SISTEMAS%'
 Order by f.leg;
--
-- Inner Join?
--
Select f.*, nombre, a.nom, ape, c.nom
 From  Finales f Inner Join Materias m On f.mat = m.mat
                 Inner Join Alumnos  a On f.leg = a.leg
                 Inner Join Carreras c On c.id = a.id_carr
 Where Fec Between '2009/02/01' AND '2009/03/31'
   And c.nom ilike '%sistemas%'
 Order by f.leg;
-------------------------------------------------------------------------
--   === Inner, Left, Right join ===
-------------------------------------------------------------------------
-- Select * From Cursos C Full Join Inscripciones I
--                        On C.Mat = I.Mat And C.Anio = I.Anio
-- Order by c.mat, c.anio; 
-- 
-- Ultimas filas del Select Full Join:
--
--   C.Mat  C.Anio C.Prof  	I.Mat   I.Anio  I.Leg
--   1002   2009     1	  	  1002	  2009	  138
--   1003   2008     2	 	<null>	 <null>	 <null>
--   1003   2009     1	 	<null>	 <null>	 <null>		
--   1009   2008     2	 	<null>	 <null>	 <null>		
--   <null> <null> <null>	  1008	  2008	   69
--
-- Usar Inner Join: Listar los cursos con los alumnos inscriptos
--
Select * From Cursos C Inner Join Inscripciones I
                       On C.Mat = I.Mat And C.Anio = I.Anio
 Order by c.mat, c.anio;
--
-- Son 7 los cursos. No aparecen todos!!
-- Estan (1001,2008), (1001,2009), (1002,2008), (1001,2009)
--
-- Listar todos los cursos tengan o no alumnos inscriptos
--
Select * From Cursos C Left Join Inscripciones I
                       On C.Mat = I.Mat And C.Anio = I.Anio
 Order by c.mat, c.anio;
--
-- Listar todas las inscripciones aunque sea a cursos inexistentes
--
Select * From Cursos C Right Join Inscripciones I
                       On C.Mat = I.Mat And C.Anio = I.Anio
 Order by c.mat, c.anio;
--
-- Listar todos los cursos con o sin alumnos inscriptos
-- (Incluir todas las inscripciones)
--
Select * From Cursos C Full Join Inscripciones I
                       On C.Mat = I.Mat And C.Anio = I.Anio
 Order by c.mat, c.anio;
--
-------------------------------------------------------------------
-------------------------------------------------------------------
--     === Group by + Having ===
-------------------------------------------------------------------
--
Select * From FINALES Where leg = 138 And Extract(year from Fec) = 2008;
--
-- Listar la cantidad, el promedio, la nota minima y la maxima 
-- de los finales del alumno con Legajo 138 durante el a�o 2008
--
--
Select Count(*), AVG(Nota), MIN(Nota), MAX(Nota), Sum(Nota)
 From  FINALES 
Where leg = 138 And Extract(year from Fec) = 2008;
--
-- ... lo mismo, pero de cada alumno
--     Ordenado por el promedio
--
-- La primera solucion intuitiva es:
-- > Sacar "Leg = 138" del Where
-- > Agregar "Leg" en la lista de columnas del Select
--
Select Leg, Count(*), AVG(Nota), MIN(Nota), MAX(Nota), Sum(Nota)
 From  FINALES 
 Where Extract(year from Fec) = 2008;
--
-- Por que da error? Entonces
--
--
Select Leg, Count(*), AVG(Nota), MIN(Nota), MAX(Nota), Sum(Nota)
 From  FINALES 
 Where Extract(year from Fec) = 2008
 Group by Leg 
Order by AVG(Nota);
--
-- ... lo mismo pero solo los que tienen m�s de 3 finales y promedio > 4
--
--
Select Leg, Count(*), AVG(Nota) as Promedio, MIN(Nota), MAX(Nota), Sum(Nota)
 From  FINALES 
 Where Extract(year from Fec) = 2008
 Group by Leg 
 Having count(*) > 3 And Avg(nota) > 4
 Order by 3 ASC, 1 DESC ;
--
--
-- Agregar nombre y apellido de los alumnos 
--
--
Select Extract(year from Fec) as Anio, f.Leg, a.Nom, a.Ape, AVG(Nota) As Promedio
 From FINALES f, Alumnos a
 Where f.leg = a.leg
   And Extract(year from Fec)= 2008 
 Group by f.leg, Extract(year from Fec)
 HAVING Count(*) > 3 And Avg(nota) > 4
 Order by Promedio ASC, Anio DESC; 
--
-- �Por que no funciona?
--
--
-- Agregar a.Nom, a.Ape en el Group By y ejecutar
--
-- �Qu� pasa si cambiamos en el Group by "Extract(year from Fec)" x Anio?
--
-------------------------------------------------------------------------------
--
-- De cada carrera, la cantidad de Alumnos con algun final con nota >= 8  
--
--
-- veamos los finales con nota mayor a 8 y de que carrera son
--
select * From  Finales f, Alumnos a
 Where a.leg = f.leg
   And Nota >= 8;
--
-- son 2 alumnos de SIST (69,210) y 1 de ADM (160)
--
-- RESOLVAMOS
--
Select a.id_carr, Count(*) 
 From  Finales f, Alumnos a
 Where a.leg = f.leg
   And Nota >= 8
Group by a.id_carr;
--
-- se ven mas de los que son. Por que?
--
-- El problema es que se esta contando Finales... y se debe contar Alumnos!!!!
--
Select a.id_carr, Count(*) 
 From  Alumnos a
 Where leg in (Select f.leg from finales f
                where f.leg = a.leg
                  And Nota >= 8)
Group by a.id_carr;
--
-------------------------------------------------------------------------------
-------------------------------------------------------------------------------
--
-- == SubSelect ==
--
-- Listar los datos de los Alumnos y su Carrera.
-- Seleccionar solo los alumnos que pagan la matricula mas cara. 
-- Y los alumnos que pagan la cuota mas alta
--
--
Select *
 From Alumnos a, Carreras c
 Where a.id_carr = c.id
   and (   cuota = (Select Max(cuota) from Alumnos)
        or matr  = (Select Max(matr)  from Alumnos))
--
--
-- Listar los finales de las materias de Base de Datos ("BD%") del a�o 2008
-- que tengan una nota mayor que el promedio de las notas del a�o 2009.
-- Incluir el nombre y apellido del alumno y nombre de la carrera.
--
Select f.*, a.Nom, a.Ape, c.Nom
 From  Finales f, Alumnos a, Carreras c
 Where f.leg = a.leg
   and a.id_carr = c.id
   and Extract(year from Fec) = 2008
   and f.mat in (Select mat from Materias Where Nombre Like 'BD%')
   and nota >   (Select Round(Avg(nota), 2)
                  From  Finales Where Extract(year from Fec) = 2009);
-------------------------------------------------------------------------------
-------------------------------------------------------------------------------
--
-- == SubSelect Correlacionados ==
--
-- Listar los finales de las materias de Base de Datos ("BD%") del a�o 2008
-- de los alumnos que hayan rendido 5 o mas finales.
-- Incluir el nombre y apellido del alumno y nombre de la carrera.
--
--
Select f.*, a.Nom, a.Ape, c.Nom
 From  Finales f, Alumnos a, Carreras c
 Where f.leg = a.leg
   and a.id_carr = c.id
   and Extract(year from Fec) = 2008
   and f.mat in (Select mat from Materias Where Nombre Like 'BD%')
   and (select COUNT(*) from finales ff where ff.leg = f.leg) > 5
--
-- Listar los Alumnos que rindieron mas finales el a�o 2008 que el a�o 2009
--
--
Select a.Leg, a.Nom, a.Ape, c.nom, Count(*) #Finales, Round(AVG(Nota), 2) as Promedio
 From  Finales f, Alumnos a, Carreras c
 Where f.leg = a.leg
   and a.id_carr = c.id
   and Extract(year from Fec) = 2008
Group by a.Leg, a.nom, a.ape, c.nom
Having count(*) > (select COUNT(*) from  finales ff 
                                   where ff.leg = a.leg 
                                     and Extract(year from Fec) = 2009)
--
--
-- Alumnos con 4 o mas finales en el a�o 2008
--
--
Select a.*, c.nom
 From  Alumnos a, Carreras c
 where id_carr = id
   And (Select count(*) From Finales f
         where Extract(year from Fec) = 2008
           And f.leg = a.leg) >= 4
order by leg
--
-- Total Cost: 10233  (Explain + Click en icono del resultado (el ultimo)
--
Select a.*, c.nom, count(*) 
 From  Alumnos a, Carreras c, finales f
 where id_carr = id
   And a.leg   = f.leg
   and Extract(year from Fec) = 2008
Group by a.leg, a.ape, a.nom, a.cuota, a.matr, a.id_carr, a.localidad, c.nom
Having count(*) >= 4
order by a.leg
--
-- Total Cost: 55	
--
-- Alumnos que NO tienen finales con notas igual al MINIMO ni igual al MAXIMO
--
Select * From Alumnos a
 Where    (Select Min(nota) From Finales f where a.leg = f.leg)
       <> (Select Min(nota) From Finales)
   And    (Select Max(nota) From Finales f where a.leg = f.leg)
       <> (Select Max(nota) From Finales)
--
-- costo 20.295
--
Select a.* From Alumnos a, Finales f
 Where a.leg = f.leg
Group by a.leg, a.nom, a.ape, a.fec_nac, a.cuota, a.matr, a.id_carr, a.localidad
Having Min(nota) <> (Select Min(nota) From Finales)    
   And Max(nota) <> (Select Max(nota) From Finales)
--
-- costo: 135,19
--
-----------------------------------------------------------------------------------
--
--
-- Listar los Alumnos de la carrera de Sistemas. 
-- Por cada Alumno, ademas de sus datos, se requiere la cantidad de
-- finales aprobados y la cantidad de finales desaprobados
--
Select *, 
       (Select Count(*) From Finales F Where F.Leg = A.Leg And Nota >= 4) Aprobados,
       (Select Count(*) From Finales F Where F.Leg = A.Leg And Nota < 4) Desaprobados
 From  Alumnos A
 Where id_carr In (Select id From Carreras Where nom ilike '%SISTEMAS%') 
--
-----------------------------------------------------------------------------------
--
-- Listar los datos de los alumnos con mejor promedio en 2008 que en 2009
--
Select a.leg, a.Nom, a.Ape, c.nom, Count(*), Round(AVG(Nota), 2) as Promedio
 From  Finales f, Alumnos a, Carreras c
 Where f.leg = a.leg
   and a.id_carr = c.id
   and Extract(year from f.Fec) = 2008
 Group by a.leg, a.nom, a.ape, c.nom
 HAVING AVG(Nota) > (Select AVG(nota) From Finales ff
                      where ff.leg = a.leg and Extract(year from Fec) = 2009)
 Order by a.leg;
--
-- Otra manera
--
Select a.leg, a.Nom, a.Ape, c.nom, 
       (Select AVG(nota) From Finales ff
        where ff.leg = a.leg and Extract(year from Fec) = 2008) Prom2008,
       (Select AVG(nota) From Finales ff
        where ff.leg = a.leg and Extract(year from Fec) = 2009) Prom2009
 From  Alumnos a, Carreras c
 Where a.id_carr = c.id
   and (Select AVG(nota) From Finales ff
        where ff.leg = a.leg and Extract(year from Fec) = 2008) >
       (Select AVG(nota) From Finales ff
        where ff.leg = a.leg and Extract(year from Fec) = 2009) 
 Order by a.leg;
-----------------------------------------------------------------------------------
-----------------------------------------------------------------------------------

----------------------------------------------------------------------------------------------
-- Vistas.
----------------------------------------------------------------------------------------------
-- UNION con eliminacion de repetidos.
CREATE VIEW alumnos_con_final AS
(
Select m.nombre AS materia, a.nom AS alumno
 From Finales f, Materias m, Alumnos a, Carreras c
 Where f.mat = m.mat
   And f.leg = a.leg
   And c.id  = a.id_carr
   And c.nom ilike '%SISTEMAS%'
)

----------------------------------------------------------------------------------------------
-- Modificacion de la base de datos.
----------------------------------------------------------------------------------------------
DELETE FROM materia;
DELETE FROM materia
WHERE mat = 1002;

TRUNCATE TABLE materia;
DROP TABLE materia;
