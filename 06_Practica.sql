-- +-------------------------------------------------------------------+
-- |              Base de datos de CIA de Seguros                      |
-- +-------------------------------------------------------------------+
--
-- Ultima actualizacion: 11-Nov-2021
--
-- Modelo Relacional de la base de datos DBFacu:
--	CLIENTES (DNI, licencia, nombre, apellido, direccion, localidad)
--	AUTOS (patente, DNI_Dueno, nro_chasis, nro_motor, año_fabricacion)
--	POLIZAS (nro_poliza, Patente, fec_inicio, fec_fin)
--	SINIESTROS (cod_siniestro, descripción, fec_alta)
--	CUBRE (nro_poliza, cod_siniestro)
--
Set Schema 'public'; 
Show search_path;
--
-- Drops:
Drop Table IF EXISTS Clientes;
Drop Table IF EXISTS Autos;
Drop table IF EXISTS Polizas;
Drop table IF EXISTS Siniestros;
Drop Table IF EXISTS Cubre;
--
--
Create table Clientes 
(DNI     INT primary key,
 LICENCIA INT,
 Nombre    Varchar(20),
 Apellido  Varchar(20),
 Direccion Varchar(20),
 Localidad Varchar(20));
--
--
Create table Autos 
(Patente    char(8),
 DNI_dueno  Int,
 nro_chasis Int,
 nro_motor  Int,
 anio_fabricacion int);
--
--
Create table Polizas 
(nro_poliza   int,
 Patente      char(8),
 fec_inicio   date,
 fec_fin      date);
--
--
Create table siniestros
(cod_siniestro int,
 descripcion varchar(20),
 fec_alta  date);
--
Create table cubre
(nro_poliza int,
 cod_siniestro int);
--
-- ejecutar para poblar las tablas
--
--	CLIENTES (DNI, licencia, nombre, apellido, direccion, localidad)
--	AUTOS (patente, DNI_Dueno, nro_chasis, nro_motor, año_fabricacion)
--	POLIZAS (nro_poliza, Patente, fec_inicio, fec_fin)
--
BEGIN TRANSACTION;
INSERT INTO Clientes VALUES (11111111,111,'Juan','Gomez','Jujuy 123', 'Merlo');
INSERT INTO Clientes VALUES (22222222,222,'Jose','Perez','Salta 133', 'Moron');
INSERT INTO Clientes VALUES (33333333,333,'Maria','torres','Cordoba 123', 'Merlo');
INSERT INTO Clientes VALUES (44444444,444,'xx','yyy','bs as 123', 'Merlo');
COMMIT;
--
--
BEGIN TRANSACTION;
INSERT INTO Autos VALUES ('AB123CD',11111111,1234,8899,2017);
INSERT INTO Autos VALUES ('AB456CD',11111111,5678,1133,2018);
INSERT INTO Autos VALUES ('AB789CD',44444444,9012,2244,2018);
INSERT INTO Autos VALUES ('AB123XD',22222222,3456,3311,2017);
INSERT INTO Autos VALUES ('AB456XD',22222222,7890,5544,2010);
INSERT INTO Autos VALUES ('AB789XD',33333333,1469,8877,2018);
COMMIT;	
--
--
BEGIN TRANSACTION;
INSERT INTO Polizas VALUES (1111,'AB123CD','2021-01-01','2022-01-01');
INSERT INTO Polizas VALUES (2222,'AB456CD','2020-01-01','2022-01-01');
INSERT INTO Polizas VALUES (3333,'AB789CD','2021-01-01','2022-01-01');
INSERT INTO Polizas VALUES (4444,'AB123XD','2021-01-01','2022-01-01');
INSERT INTO Polizas VALUES (5555,'AB456XD','2021-01-01','2022-01-01');
INSERT INTO Polizas VALUES (6666,'AB789XD','2021-01-01','2022-01-01');
INSERT INTO Polizas VALUES (7777,'AB789XD','2018-01-01','2019-01-01');
INSERT INTO Polizas VALUES (8888,'AB123CD','2018-01-01','2019-01-01');
INSERT INTO Polizas VALUES (9999,'AB456CD','2018-01-01','2019-01-01');
COMMIT;	
--
--	SINIESTROS (cod_siniestro, descripción, fec_alta)
--	CUBRE (nro_poliza, cod_siniestro)
--
BEGIN TRANSACTION;
INSERT INTO Siniestros VALUES (01,'aa','2020-01-01');
INSERT INTO Siniestros VALUES (02,'bb','2020-01-01');
INSERT INTO Siniestros VALUES (03,'cc','2021-01-01');
INSERT INTO Siniestros VALUES (04,'dd','2021-01-01');
INSERT INTO Siniestros VALUES (05,'ee','2019-01-01');
INSERT INTO Siniestros VALUES (06,'ff','2019-01-01');
INSERT INTO Siniestros VALUES (07,'gg','2020-01-01');
INSERT INTO Siniestros VALUES (08,'hh','2020-01-01');
INSERT INTO Siniestros VALUES (09,'ii','2018-01-01');
INSERT INTO Siniestros VALUES (10,'jj','2018-01-01');
COMMIT;	
--
BEGIN TRANSACTION;
INSERT INTO Cubre VALUES (1111,01);
INSERT INTO Cubre VALUES (1111,02);
INSERT INTO Cubre VALUES (1111,03);
INSERT INTO Cubre VALUES (2222,03);
INSERT INTO Cubre VALUES (2222,04);
INSERT INTO Cubre VALUES (2222,05);
INSERT INTO Cubre VALUES (3333,05);
INSERT INTO Cubre VALUES (3333,06);
INSERT INTO Cubre VALUES (3333,09);
INSERT INTO Cubre VALUES (4444,08);
INSERT INTO Cubre VALUES (4444,09);
INSERT INTO Cubre VALUES (5555,10);

INSERT INTO Cubre VALUES (6666,01);
INSERT INTO Cubre VALUES (6666,02);
INSERT INTO Cubre VALUES (6666,03);
INSERT INTO Cubre VALUES (7777,03);
INSERT INTO Cubre VALUES (7777,04);
INSERT INTO Cubre VALUES (8888,05);
INSERT INTO Cubre VALUES (9999,08);
INSERT INTO Cubre VALUES (9999,09);
COMMIT;	
--
--
------------------Fin script ----------------------------------------------
Listar todos los datos de los clientes de Merlo que tienen más de una póliza vigente (fec_fin >= ‘2021-11-05’) o tienen al menos una póliza que cubren siniestros dados de alta en el año 2020.


select cl.dni, cl.localidad, a.patente, a.anio_fabricacion, p.nro_poliza, p.fec_fin, c.cod_siniestro, s.fec_alta 
from clientes cl, autos a, polizas p, cubre c, siniestros s
where cl.dni = a.dni_dueno
  and a.patente = p.patente
  and p.nro_poliza = c.nro_poliza
  and s.cod_siniestro = c.cod_siniestro
--  and (date_part('year',s.fec_alta) = 2018 or p.fec_fin > '2021-11-05') and cl.localidad ilike 'merlo'
order by cl.dni, p.nro_poliza


Select * From Clientes c
where Localidad = 'Merlo'
   and (   1 < (Select count(*) From Autos A, Polizas P
                 Where a.patente = p.patente
                   and a.DNI_dueno = c.DNI
                  and p.fec_fin >= '2021-11-05')
        OR Exists (Select 1 From Autos a, Polizas p, cubre cc, siniestros s
                    Where a.DNI_Dueno = c.DNI
                      and a.patente   = p.patente
                      and cc.nro_poliza = p.nro_poliza
                      and cc.cod_siniestro = s.cod_siniestro
                      and s.fec_alta between '2020-01-01' and '2020-12-31'))

Listar todos los datos de las polizas de unidades fabricadas el año 2018 que no cubren siniestros dados de alta el año 2020.

Select * From Polizas p, Autos a
where p.patente = a.patente
  and a.anio_fabricacion = 2018
  and p.nro_poliza not in (select cc.nro_poliza from cubre cc, siniestros s
                             where cc.cod_siniestro = s.cod_siniestro
                               and s.fec_alta between '2020-01-01' and '2020-12-31')
Select * From Polizas p, Autos a
where p.patente = a.patente
  and a.anio_fabricacion = 2018
  and not exists (select 1  from cubre cc, siniestros s
                           where cc.cod_siniestro = s.cod_siniestro
                             and cc.nro_poliza = p.nro_poliza
                             and s.fec_alta between '2020-01-01' and '2020-12-31')


sin resta - no anda:
Select distinct p.* From Polizas p, Autos a, Cubre cc, Siniestros s
where p.patente = a.patente
  and p.nro_poliza = cc.nro_poliza
  and cc.cod_siniestro = s.cod_siniestro
  and a.anio_fabricacion = 2018
  and not s.fec_alta between '2020-01-01' and '2020-12-31'


--	CLIENTES (DNI, licencia, nombre, apellido, direccion, localidad)
--	AUTOS (patente, DNI_Dueno, nro_chasis, nro_motor, año_fabricacion)
--	POLIZAS (nro_poliza, Patente, fec_inicio, fec_fin)
--	SINIESTROS (cod_siniestro, descripción, fec_alta)
--	CUBRE (nro_poliza, cod_siniestro)
--
--
group: Seguros
Clientes={dni:number, licencia:number, nom:string, ape:string, direccion:string, localidad:string
11111111, 111, Juan, Gomez, Jujuy123, Merlo
22222222, 222, Jose, Perez, Salta133, Moron
33333333, 333, Maria, torres, Cordoba123, Merlo
44444444, 444, xxxx, yyy, bsas123, Merlo
55555555, 555, aaaa, bbb, bsas555, Moron
}

Autos = {patente:string, dni:number, motor:number, chasis:number, anio_fabricacion:number
AB123CD, 11111111, 1234, 8899, 2017
AB456CD, 11111111, 5678, 1133, 2018
AB789CD, 44444444, 9012, 2244, 2018
AB123XD, 22222222, 3456 ,3311, 2017
AB456XD, 22222222, 7890, 5544, 2010
AB789XD, 33333333, 1469, 8877, 2018
AB123ZD, 55555555, 5555, 6666, 2018
}

Polizas = {nro_poliza:number, patente:string, fec_inicio:number, fec_fin:number
1111, AB123CD, 20210101, 20220101
2222, AB456CD, 20200101, 20220101
3333, AB789CD, 20210101, 20220101
4444, AB123XD, 20210101, 20220101
5555, AB456XD, 20210101, 20220101
6666, AB789XD, 20210101, 20220101
7777, AB789XD, 20180101, 20190101
8888, AB123CD, 20180101, 20190101
9999, AB456CD, 20180101, 20190101
1234, AB123ZD, 20190202, 20200202}

Cubre = {nro_poliza:number, cod_siniestro:number
1111, 01
1111, 02
1111, 03
2222, 03
2222, 04
2222, 05
3333, 05
3333, 06
3333, 09
4444, 08
4444, 09
5555, 10
6666, 01
6666, 02
6666, 03
7777, 03
7777, 04
8888, 05
9999, 08
9999, 09
1234, 01}

Siniestros = {cod_siniestro:number, descripcion:string, fec_alta:number
01, aa, 20200202
02, bb, 20200202
03, cc, 20210202
04, dd, 20210202
05, ee, 20190202
06, ff, 20190202
07, gg, 20210202
08, hh, 20210202
09, ii, 20180202
10, jj, 20180202}



-- a. Obtener DNI, Nombre y Apellido de los clientes que tengan al menos una póliza que cubra TODOS los siniestros dados de alta durante el año 2020

Cubre ? s fec_alta = 20200101 and fec_alta = 20201231 (Siniestros)


Cubre ÷ p cod_siniestro ( s fec_alta = 20200101 and fec_alta = 20201231 (Siniestros))


-- b. Obtener DNI, Nombre y Apellido de los clientes que NO tengan NINGUNA póliza que cubra los siniestros dados de alta durante el año 2020.

s (nro_poliza = 1111 ? nro_poliza = 6666) (Autos ? Polizas)

P20 = Cubre ? s fec_alta = 20200101 and fec_alta = 20201231 (Siniestros)
P = p nro_poliza (Polizas) - p nro_poliza (P20)
p Clientes.dni, Clientes.nom, Clientes.ape (Clientes ? P ? Polizas ? Autos)
