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
SELECT * FROM alumnos;
SELECT * FROM carreras;
SELECT * FROM cursos;
SELECT * FROM finales;
SELECT * FROM inscripciones;
SELECT * FROM materias;
SELECT * FROM profesores;
-- =====================================================================
-- Finales de la Materia 1003
Select Fec as FECHA, Mat MATERIA, Leg 
From FINALES 
Where Mat = 1003;

-- Legajo y codigo de materia de los Alumnos que dieron final de la Materia 1003 entre Jun del 2008 y Mar del 2009.
Select Mat, Leg
From FINALES 
Where Mat = 1003
And Fec Between '2008/06/01' AND '2009/03/30';
--
Select Mat, Leg 
From FINALES 
Where Mat = 1003
And Fec >= '2008/06/01' AND Fec <= '2009/03/30';

-- Legajo y codigo de materia de los Alumnos que dieron final de la Materia 1003 entre Jun del 2008 y Mar del 2009.
-- Pero eliminar el caso repetido 1003 - 207, dejar solo uno.
Select DISTINCT Mat, Leg
From FINALES 
Where Mat = 1003
And Fec Between '2008/06/01' AND '2009/03/30'; 

-- Alumnos cuyo apellido finaliza con 'ez'
Select Leg, Nom, Ape 
From Alumnos 
Where Ape Like '%ez';

-- Alumnos cuyo apellido tiene una 'o' como 2do caracter y finaliza con 'ez'
Select Leg, Nom, Ape 
From Alumnos 
Where Ape Like '_o%ez';

-- Alumnos cuyo nombre es 'Pablo'
Select Leg, Nom, Ape 
From Alumnos 
Where Nom iLike '%pablo%';

Select Leg, Nom, Ape 
From Alumnos 
Where Nom Like '%Pablo%';

-- Listar los alumnos que tienen sin informar (NULL) el valor de la cuota
Select * 
From Alumnos 
where cuota is null;

-- Listar todos los alumnos que SI tienen informado un valor de cuota
Select * 
From Alumnos 
where cuota is not null;

-- Listar todos los FINALES del año 2008 ordenados por fecha, materia y legajo
Select date_part('year',Fec), Fec, Mat, Leg 
From  FINALES 
Where date_part('year',Fec) = 2008
order by Fec, Mat, Leg;

-- Todos los datos de los alumnos que tienen mas de un final aprobado
Select * From Alumnos 
 Where leg in (Select f1.leg
		 From  Finales f1, Finales f2
		 Where f1.leg = f2.leg
		   And f1.mat > f2.mat
		   And f1.nota >= 4
		   And f2.nota >= 4 )
 Order by leg;

-- Alumnos que no aprobaron ninguna materia
Select * 
From Alumnos A, Finales F
where a.leg = f.leg
and f.leg not in (select leg 
				  from finales where nota < 4
				 );

Select * 
From Alumnos A, Finales F
where a.leg = f.leg
and f.leg not in (select leg 
				  from finales ff 
				  where ff.leg = f.leg and nota < 4
				 );

Select * 
From Alumnos A, Finales F
where a.leg = f.leg
and NOT EXISTS (select 1 
				from finales ff 
				where ff.leg = f.leg and nota < 4
			   );
			   
-- Listar la cantidad, el promedio, la nota minima y la maxima de los finales de la materia 1003 durante el año 2008			   
Select Count(*), AVG(Nota), MIN(Nota), MAX(Nota), Sum(Nota)
From  FINALES 
Where Mat = 1003 
And date_part('year',Fec) = 2008; 

-- Listar la cantidad, el promedio, la nota minima y la maxima de los finales durante el año 2008 pero de cada materia (1001, 1002, 1003, etc).
-- Ademas ordenarlo por el promedio
Select Mat, Count(*), AVG(Nota), MIN(Nota), MAX(Nota), Sum(Nota)
From  FINALES 
Where date_part('year',Fec) = 2008
Group by Mat 
Order by AVG(Nota);

-- Listar la cantidad, el promedio, la nota minima y la maxima de los finales durante el año 2008 pero de cada materia (1001, 1002, 1003, etc).
-- Ademas ordenarlo por el promedio y solo de las materias con mas de tres finales.
Select Mat, Count(*), AVG(Nota), MIN(Nota), MAX(Nota), Sum(Nota)
From  FINALES 
Where date_part('year',Fec) = 2008
Group by Mat
Having count(*) > 3
Order by AVG(Nota);

-- Listar la cantidad, el promedio, la nota minima y la maxima de los finales durante el año 2008 pero de cada materia (1001, 1002, 1003, etc).
-- Ademas ordenarlo por el promedio y solo de las materias con mas de tres finales y con promedio mayor a 4.
-- Debe estar ordenado por promedio Ascendente y materia Descendente.
Select Mat, Count(*), AVG(Nota) as Promedio, MIN(Nota), MAX(Nota), Sum(Nota)
From  FINALES
Where date_part('year',Fec)= 2008 
Group by Mat
HAVING Count(*) > 3 And Avg(nota) > 4
Order by 3 ASC, 1 DESC ;

-- Listar la cantidad, el promedio, nombre de la materia, la nota minima y la maxima de los finales de todos los años pero de cada materia (1001, 1002, 1003, etc).
-- Ademas ordenarlo por el promedio y solo de las materias con mas de tres finales y con promedio mayor a 4.
-- Debe estar ordenado por promedio Ascendente y materia Descendente.
Select date_part('year',Fec) as Anio, f.Mat, m.Nombre, AVG(Nota) As Promedio
From FINALES f, Materias m
Where f.mat = m.mat
Group by f.Mat, m.Nombre, date_part('year',Fec)
HAVING Count(*) > 3 And Avg(nota) > 4
Order by Promedio ASC, Anio DESC; 

-- Listar los finales del año 2008 de las materias de Base de Datos ("BD%")
-- que tengan una nota mayor, que el promedio de las notas de los finales del año 2009.
-- Incluir en el listado el nombre y apellido del alumno, nombre de la carrera del alumno y nombre de la materia.
Select f.*, a.Nom, a.Ape, c.Nom, m.Nombre
From  Finales f, Alumnos a, Carreras c, Materias m
Where f.leg = a.leg
and f.mat = m.mat
and a.id_carr = c.id
and date_part('year',Fec) = 2008
and f.mat in (Select mat 
			  from Materias 
			  Where Nombre Like 'BD%')
and nota > (Select Round(Avg(nota), 2)
            From  Finales 
			Where date_part('year',Fec) = 2009)

-- Listar la cantidad, el promedio, la nota minima y la maxima de los finales de cada materia durante el año 2008 y
-- que sea el promedio mayor al de la materia 1001 en el a o 2008 y la cantidad de finales sea igual o mas que la cantidad de finales de
-- la materia 1002 en el año 2009
Select date_part('year',Fec) as Anio, count(*) Cant_Finales, f.Mat, m.Nombre, 
       Round(AVG(Nota), 2) As Promedio, Max(Nota), Min(Nota),
      (Select AVG(nota) From  Finales 
                        Where mat = 1001 And date_part('year',Fec) = 2008 ) as prom_1001,
       (Select Count(*) From  Finales
                        Where mat = 1002 and date_part('year',Fec) = 2009 ) as count_1001		
 From  FINALES f, Materias m
 Where f.mat = m.mat
 Group by f.Mat, m.Nombre, Anio
 HAVING AVG(nota) > (Select AVG(nota) From Finales 
                      Where mat = 1001 And date_part('year',Fec) = 2008 )
    And Count(*) >= (Select Count(*)  From Finales
                      Where mat = 1002 and date_part('year',Fec) = 2009 )
 Order by Promedio ASC, Anio DESC;

-- Listar los finales de las materias de "Base de Datos" (BD%) donde la nota del final sean mayor al promedio de las notas del alumno en 2008.
-- (Ej: Si leg 222 tiene 3 finales en el 2008 con 2, 6 y 7, o sea promedio 5, listar SUS finales de BD si tiene nota mayor a 5)
Select * from Finales f, materias m
Where f.mat = m.mat
And m.nombre like 'BD%'
And nota > (Select AVG(nota) From Finales ff
            Where ff.leg = f.leg
            And date_part('year',ff.Fec) = 2008)

-- Listar los alumnos de las carreras de abogacia que no rindieron ningun final en el 2009.
Select * from Alumnos a, carreras c
Where a.id_carr = c.id
And c.nom ilike 'Aboga%'
And NOT EXISTS (Select 1 From Finales f
                Where f.leg = a.leg
                And date_part('year',f.Fec) = 2009)

-- Listar las Materias con promedio mayor al promedio del alumno leg=179
Select Mat, Count(*), AVG(Nota) as Promedio, MIN(Nota), MAX(Nota), Sum(Nota)
From FINALES
Group by Mat
HAVING AVG(Nota) > (Select AVG(nota) 
					From Finales 
					where leg = 179)
Order by Mat

-- Listar las Materias de base de datos con promedio mayor al promedio del alumno leg=179
Select f.Mat, m.Nombre, a.Nom, a.Ape, c.nom, Count(*), Round(AVG(Nota), 2) as Promedio
From  Finales f, Materias m, Alumnos a, Carreras c
Where f.mat = m.mat
and f.leg = a.leg
and a.id_carr = c.id
and m.nombre like 'BD%'
Group by f.Mat, m.nombre, a.nom, a.ape, c.nom
HAVING AVG(Nota) > (Select AVG(nota) 
					From Finales 
					where leg = 179)
Order by f.Mat

Select f.Mat, a.Nom, a.Ape, c.nom, Count(*), Round(AVG(Nota), 2) as Promedio
From  Finales f, Alumnos a, Carreras c
Where f.leg = a.leg
and a.id_carr = c.id
and f.mat in (Select mat 
			  from Materias 
			  Where nombre like 'BD%')
Group by f.Mat, a.nom, a.ape, c.nom
HAVING AVG(Nota) > (Select AVG(nota) From Finales where leg = 179)
Order by f.Mat

-- Listar los alumnos que tuvieron promedio mayor a 6 en 2009
Select * from alumnos a
where (select AVG(nota) 
	   from finales f 
	   where f.leg = a.leg) >= 6

-- Alumnos con 4 o mas finales en el año 2008
Select a.*, c.nom From Alumnos a, Carreras c
where id_carr = id
And 4 <= (Select count(*) 
		  From Finales f
          where date_part('year',f.Fec) = 2008
          And f.leg = a.leg)
order by leg

-- Listar los alumnos que aprobaron todas las materias de %SISTEMAS%
select * 
from Alumnos a
where id_carr In (Select id 
				  From Carreras 
				  Where nom ilike '%SISTEMAS%')
And not exists (select a.leg, mat 
				from materias m
				where not exists (select leg, mat 
								  from finales f
								  where f.leg = a.leg
								  and f.mat = m.mat
								  and nota >= 4));

Select * from Alumnos a
where id_carr In (Select id 
				  From Carreras 
				  Where nom ilike '%SISTEMAS%')
AND (Select count(*) 
	 from Materias) = (Select count(*) 
					   from Finales f 
					   where nota >= 4
					   and a.leg = f.leg )

-- Los alumnos de sistemas que aprobaron todas las materias de Base de Datos (%DB%')
Select * from Alumnos a
where id_carr In (Select id 
				  From Carreras 
				  Where nom ilike '%SISTEMAS%')
AND (Select count(*) 
	 from Materias 
	 where nombre ilike '%BD%') = (Select count(*) 
								   from Finales f 
								   where nota >= 4
								   and a.leg = f.leg 
								   and f.mat in (Select mat 
												 from Materias
												 where nombre ilike 'BD%'))

select * from Alumnos a
where id_carr In (Select id 
				  From Carreras 
				  Where nom ilike '%SISTEMAS%')
And not exists (select a.leg, mat 
				from materias m
				where mat in (Select mat 
							  from Materias 
							  where nombre ilike 'BD%')
                And not exists (select leg, mat 
								from finales f
								where f.leg = a.leg 
								and f.mat = m.mat
								and nota >= 4));

-- Los Alumnos que aprobaron las materias de base de datos. 
-- Ademas de los datos del alumno, se requiere la fecha en que rindio y la nota con que aprobo
Select a.*, m.Nombre, f.Fec, f.Nota
From  Alumnos a inner join Finales f  on a.leg = f.leg
                inner join Materias m on f.mat = m.mat
Where nota > 4
And m.Nombre ilike '%BD%';

-- Los Alumnos y sus promedios en 2008 y en 2009
Select a.leg, nom || ' ' || ape as NyA, localidad, 
         (Select Round(Avg(nota), 2) From Finales f1 
		  Where f1.leg = a.leg 
		  and date_part('year',Fec) = 2008) As Prom_2008,
         (Select Round(Avg(nota), 2) From Finales f1 
		  Where f1.leg = a.leg 
		  and date_part('year',Fec) = 2009) As Prom_2009
From  Alumnos a ;

-- Alumnos que tuvieron algun aplazo en finales de BD
Select a.leg, nom || ' ' || ape as NyA, localidad 
From Alumnos a
Where Exists (Select 1 
			  From Finales f, Materias m
              Where f.mat = m.mat 
			  And f.leg = a.leg
              And m.nombre ilike 'bd%' 
			  and Nota < 4);

-- Alumnos que rindieron final de BD y nunca tuvieron aplazo (en finales de BD)
Select a.leg, nom || ' ' || ape as NyA, localidad 
From Alumnos a
Where Exists (Select 1 
			  From Finales f, Materias m
			  Where f.mat = m.mat 
			  And f.leg = a.leg
              And m.nombre ilike 'bd%')
And Not Exists (Select 1 
				From Finales f, Materias m
                Where f.mat = m.mat 
				And f.leg = a.leg
                And m.nombre ilike 'bd%'
				and Nota < 4);

-- Alumnos que dieron finales de BD
(
Select a.leg, nom || ' ' || ape as NyA, localidad 
From Alumnos a
Where Exists (Select 1 
			  From Finales f, Materias m
              Where f.mat = m.mat 
			  And f.leg = a.leg
              And m.nombre ilike 'bd%' 
			  and Nota < 4)
)
Union
(
Select a.leg, nom || ' ' || ape as NyA, localidad 
From Alumnos a
Where Exists (Select 1 
			  From Finales f, Materias m
			  Where f.mat = m.mat 
			  And f.leg = a.leg
              And m.nombre ilike 'bd%')
And Not Exists (Select 1 
				From Finales f, Materias m
                Where f.mat = m.mat 
				And f.leg = a.leg
                And m.nombre ilike 'bd%'
				and Nota < 4)
)

