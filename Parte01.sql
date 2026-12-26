-- 
-- Materia: Base de datos 1
-- Fecha: 24/03/2024
--
------------------------------------------------------------------------
--
-- Objetivos del taller: 
-- > Inroduccion.                 
-- > Tipos de datos.                  
-- > Documentacion de primer nivel, comentarios por linea y por bloque.                
-- > Manejo de fechas y zonas horarias.
-- > Modificacion de la base de datos (Creacion, insercion, modificacion y eliminacion de datos y tablas).                
-- > Operaciones basicas en SQL.
--   � Aspectos basicos sobre el SELECT.
--   � Aspectos basicos sobre el WHERE.
--   � Aspectos basicos sobre el FROM.
--   � Operacion sobre cadenas.
--   � Orden en la presentaci�n de las tuplas.
--   � Operaciones sobre conjuntos.
------------------------------------------------------------------------


-- =====================================================================
--                        Introduccion.                      
-- =====================================================================
Entorno de PGAdmin.
Creacion de servidor.
Creacion de la base de datos en el servidor.
Query Tool.


-- =====================================================================
--                        Tipos de datos.                      
-- =====================================================================
SQL admite varios tipos de datos para almacenar diferentes tipos de informaci�n.

Enteros:
INT (entero): Almacena n�meros enteros.
SMALLINT, BIGINT: Tambi�n almacenan enteros, pero con diferentes rangos.

Decimales o Punto flotante:
DECIMAL o NUMERIC: Almacena n�meros decimales precisos.
FLOAT, REAL: Almacenan n�meros decimales aproximados.

Cadenas de caracteres:
CHAR y VARCHAR: Almacenan cadenas de caracteres. CHAR tiene una longitud fija, mientras que VARCHAR es variable.
TEXT: Almacena cadenas de longitud variable (generalmente para textos m�s largos).

Fecha y Hora:
DATE: Almacena fechas.
TIME: Almacena horas.
DATETIME o TIMESTAMP: Almacena fecha y hora.

Booleano:
BOOLEAN, BOOL: Almacena valores de verdad o falsedad.

Binarios:
BINARY y VARBINARY: Almacenan datos binarios de longitud fija o variable.
BLOB (Binary Large Object): Almacena datos binarios m�s grandes.

Otros tipos especiales:
ENUM: Almacena un conjunto de valores posibles definidos durante la creaci�n de la tabla.
JSON: Almacena datos en formato JSON.

Tipos de datos espaciales (para bases de datos espaciales):
GEOMETRY, GEOGRAPHY, etc.: Almacenan datos espaciales como puntos, l�neas o pol�gonos.
Otros tipos espec�ficos de bases de datos:

Algunas bases de datos pueden tener tipos de datos espec�ficos no est�ndar o extensiones a los tipos mencionados.


-- =====================================================================
--  Documentacion de primer nivel, comentarios por linea y por bloque.                      
-- =====================================================================
-- En cualquier tipo de desarrollo es crucial mantener una descripcion de lo que el sistema hace.
-- Es en estos casos que registrar que hace cada parte de nuestro codigo, se vuelve una tarea de gran importancia.
-- Para cumplir con esta labor, podemos valernos del uso de comentarios en SQL.

-- Tenemos el comentario por linea:
-- Esto es un comentario por linea de codigo.

-- Tambien existe el comentario por bloque:
/*
Esto es un comentario por bloque.
Quizas en algunos casos sea mas conveniente utilizarlo.
*/


-- =====================================================================
--                Manejo de fechas y zonas horarias.                      
-- =====================================================================

En PostgreSQL, la configuraci�n DATESTYLE es parte de las configuraciones de formato de fecha y hora. 
La configuraci�n ISO establece el estilo de fecha y hora seg�n la norma ISO 8601. 
Adem�s, en PostgreSQL, hay otras configuraciones relacionadas con el formato de fecha y hora. 
Algunas de las configuraciones clave incluyen:

DATESTYLE: Controla el estilo de formato de fecha.

ISO: Utiliza el formato ISO 8601 (predeterminado).
SQL: Utiliza el formato SQL est�ndar.
German: Utiliza el formato europeo DD.MM.YYYY.
Postgres: Utiliza el formato tradicional de PostgreSQL, MM/DD/YYYY.

TIMEZONE: Controla c�mo se manejan las zonas horarias. Puede ser configurado para UTC o LOCAL.

LC_TIME: Controla el formato de fecha y hora espec�fico del locale.

-- Establecer DATESTYLE en ISO en una sesi�n espec�fica
SET DATESTYLE = ISO; /* Setea las fechas como YYYY/MM/DD */

-- Consulta que devolver� la fecha en formato ISO
SELECT CURRENT_DATE;

-- Consulta que devolver� la fecha y hora en formato ISO
SELECT CURRENT_TIMESTAMP;


-- =====================================================================
--  Modificacion de la base de datos (Creacion, insercion, modificacion y eliminacion de datos y tablas).                    
-- =====================================================================
-- Creacion de tabla:
CREATE TABLE nombre_tabla(atributos); -- Ver script "Libre_Compra_CREATE.sql".

-- Ejemplo tabla de Rubros
CREATE TABLE Rubros (
    cod_rub INT,
    nom_rub VARCHAR(255)
);

-- Insertar datos en una tabla existente:
INSERT INTO nombre_tabla (atributo_a, atributo_b) 
VALUES(valor_a, valor_b); -- Ver script "Libre_Compra_INSERT.sql".

-- Ejemplo insertar datos en la tabla Rubros.
INSERT INTO Rubros (cod_rub, nom_rub) VALUES
    (1, 'Electr�nica'),
    (2, 'Ropa'),
    (3, 'Hogar'),
    (4, 'Juguetes'),
    (5, 'Alimentaci�n'),
    (6, 'Deportes'),
    (7, 'Libros'),
    (8, 'Muebles'),
    (9, 'Joyer�a'),
    (10, 'Calzado'),
    (11, 'Cosm�ticos'),
    (12, 'Autom�viles'),
    (13, 'Instrumentos Musicales'),
    (14, 'Arte y Manualidades'),
    (15, 'Herramientas');


-- Actualizar valor de una columna:
UPDATE nombre_tabla
SET columna2 = 'NuevoValor'
WHERE columna1 = 'ValorBuscado';

-- Visualizamos previamente:
SELECT * 
FROM rubros

-- Actualizamos el nombre del rubro que contenga el codigo 1.
UPDATE Rubros
SET nom_rub = 'NuevoNombre'
WHERE cod_rub = 1;

-- �Que sucede si omitimos la linea con el WHERE?
UPDATE Rubros
SET nom_rub = 'NuevoNombre'

-- Visualizamos nuevamente y veremos que reemplazo todas las tuplas del campo nom_rub con el valor "NuevoNombre":
SELECT * 
FROM rubros


-- Borrado de tuplas en una tabla:
DELETE FROM nombre_de_tabla
WHERE condici�n;

nombre_de_tabla: Especifica el nombre de la tabla de la cual se eliminar�n los registros.
condici�n: Define una condici�n opcional para seleccionar qu� registros se eliminar�n. 
           Si no se especifica ninguna condici�n (WHERE), todos los registros de la tabla se eliminar�n.

DELETE FROM Rubros
WHERE cod_rub = 1;

-- Eliminar todo el contenido de una tabla.
TRUNCATE TABLE nombre_tabla;
TRUNCATE TABLE Rubros;

-- Eliminar la tabla.
DROP TABLE nombre_tabla;
DROP TABLE Rubros;

-- Existen dos tipos de borrados, el borrado logico y el borrado fisico.
-- Dependiendo de la empresa u organizacion, pueden estar sometidas a mantener determinada informacion
-- por regulaciones externas.


-- =====================================================================
--                 Operaciones basicas en SQL.                     
-- =====================================================================
--
-- Utilizaremos la base de datos "Libre Compra" para los ejemplos citados.
--
-- Modelo Relacional de la base de datos:
-- Clientes  (id_cli, nom_cli, loc_cli, email_cli) 
-- Facturas  (num_fac, fec_fac, imp_fac, id_cli)
-- Detalles  (num_fac, cod_art, cant_det) 
-- Art�culos (cod_art, cod_rub, descrip_art, stock_art, precio_art)
-- Rubros    (cod_rub, nom_rub) 

-- =====================================================================
-- Aspectos basicos sobre el SELECT.
-- =====================================================================
SELECT * -- El asterisco indica todas las columnas de la tabla.
FROM clientes

-- Traemos una columna en especifico.
SELECT loc_cli
FROM clientes

-- Traemos una columna en especifico pero eliminando duplicados.
SELECT DISTINCT loc_cli
FROM clientes

-- Podemos indicar que deseamos mantener los duplicados, por defecto siempre se los mantiene.
SELECT ALL loc_cli
FROM clientes

-- �Por que los motores de bases de datos mantienen las tuplas duplicadas por defecto?

-- Podemos aplicar operaciones aritmeticas sobre las columnas.
SELECT (id_cli * 100)
FROM clientes

-- Operacion renombramiento.
-- Podemos renombrar el nombre de una columna o resultado de una operacion.
SELECT (id_cli * 100) AS resultado
FROM clientes


-- =====================================================================
-- Aspectos basicos sobre el WHERE.
-- =====================================================================
-- Podemos utilizar operadores logicos como AND, OR y NOT. 
-- No olvidar los operadores basicos:
-- < > <= >= <>

SELECT id_cli, nom_cli, loc_cli, email_cli
FROM clientes
WHERE loc_cli = 'Merlo'
AND id_cli > 1010

-- Podemos establecer rango de valores. 
SELECT id_cli, nom_cli, loc_cli, email_cli
FROM clientes
WHERE id_cli >= 1010
AND id_cli <= 1020

-- Existe una alternativa usando BETWEEN. 
SELECT id_cli, nom_cli, loc_cli, email_cli
FROM clientes
WHERE id_cli BETWEEN 1010 AND 1020


-- =====================================================================
-- Aspectos basicos sobre el FROM.
-- =====================================================================
-- Tengamos en cuenta que el FROM aplica un producto cartesiano sobre las tablas definidas.
-- Recordemos nuestro Modelo Relacional de la base de datos:
-- Clientes  (id_cli, nom_cli, loc_cli, email_cli) 
-- Facturas  (num_fac, fec_fac, imp_fac, id_cli)
-- En el siguiente ejemplo se presenta un error de ambiguedad:
SELECT id_cli, nom_cli, loc_cli, email_cli, num_fac, fec_fac
FROM Clientes, Facturas
WHERE id_cli = id_cli

-- Solucionamos el error definiendo de que tabla deseo cada valor de columna:
SELECT Clientes.id_cli, Clientes.nom_cli, Clientes.loc_cli, Clientes.email_cli, Facturas.num_fac, Facturas.fec_fac
FROM Clientes, Facturas
WHERE Clientes.id_cli = Facturas.id_cli

-- Variables tuplas.
-- Podemos renombrar el nombre de una tabla.
SELECT c.id_cli, c.nom_cli, c.loc_cli, c.email_cli, f.num_fac, f.fec_fac
FROM Clientes AS c, Facturas AS f
WHERE c.id_cli = f.id_cli


-- =====================================================================
-- Operacion sobre cadenas.
-- =====================================================================
-- Hacemos una busqueda en la cadena localidad:
SELECT c.id_cli, c.nom_cli, c.loc_cli, c.email_cli
FROM clientes c
WHERE c.loc_cli = 'La Plata'

-- LIKE e ILIKE son operadores de comparaci�n de patrones en SQL utilizados en las cl�usulas WHERE 
-- para realizar b�squedas de patrones en cadenas de texto. 
-- En ambos casos podemos combinarlas con el NOT.
-- La principal diferencia entre ellos radica en la sensibilidad a may�sculas y min�sculas.

LIKE:
LIKE se utiliza para realizar comparaciones de patrones de cadenas de texto, pero es sensible a may�sculas y min�sculas.
Utiliza % como comod�n para representar cualquier conjunto de caracteres (cero o m�s caracteres).
Utiliza _ como comod�n para representar un solo car�cter.

-- Ejemplo: Buscar todas las filas donde la columna "loc_cli" comienza con "La"
SELECT c.id_cli, c.nom_cli, c.loc_cli, c.email_cli
FROM clientes c
WHERE c.loc_cli LIKE 'La%';
--WHERE c.loc_cli LIKE '%Plata';
--WHERE c.loc_cli LIKE '_a %';

ILIKE:
ILIKE es similar a LIKE, pero es insensible a may�sculas y min�sculas.
Tambi�n utiliza % y _ como comodines, pero no distingue entre may�sculas y min�sculas en la comparaci�n.

-- Ejemplo: Buscar todas las filas donde la columna "loc_cli" contiene "PLA"
SELECT c.id_cli, c.nom_cli, c.loc_cli, c.email_cli
FROM clientes c
WHERE c.loc_cli ILIKE '%PLA%';

-- Secuencias de escape
Para que los patrones puedan contener los caracteres especiales patr�n (esto es, % y _ ), 
SQL permite la especificaci�n de un car�cter de escape. El car�cter de escape
se utiliza inmediatamente antes de un car�cter especial patr�n para indicar que ese car�cter especial va a
ser tratado como un car�cter normal.
SELECT c.id_cli, c.nom_cli, c.loc_cli, c.email_cli
FROM clientes c
--WHERE c.loc_cli ILIKE '%an\%s' ESCAPE '\';
--WHERE c.loc_cli ILIKE '%an\\s' ESCAPE '\';


-- =====================================================================
-- Orden en la presentaci�n de las tuplas.
-- =====================================================================
-- Clausula ORDER BY
-- ASC ordenamiento ascendente.
-- DESC ordenamiento descendente.
SELECT c.id_cli, c.nom_cli, c.loc_cli, c.email_cli
FROM clientes c
ORDER BY c.nom_cli ASC

-- Podemos combinarlos en mas de una columna.
SELECT c.id_cli, c.nom_cli, c.loc_cli, c.email_cli
FROM clientes c
ORDER BY c.nom_cli ASC, c.loc_cli DESC

�Es recomendable aplicar el ordenamiento de tuplas en una consulta? Justifique.


-- =====================================================================
-- Operaciones sobre conjuntos.
-- =====================================================================
Al igual que la uni�n, intersecci�n y diferencia de conjuntos en el �lgebra relacional, 
las relaciones que participan en las operaciones han de ser compatibles; esto es, 
deben tener el mismo conjunto de atributos.

-- Operacion UNION / union en algebra relacional
(
SELECT c.id_cli
FROM clientes c
)
UNION
(
SELECT f.id_cli
FROM Facturas f
)

-- Manteniendo las tuplas duplicadas:
(
SELECT c.id_cli
FROM clientes c
)
UNION ALL
(
SELECT f.id_cli
FROM Facturas f
)


-- Operacion INTERSECT / intersecci�n en algebra relacional
(
SELECT c.id_cli
FROM clientes c
)
INTERSECT --ALL
(
SELECT f.id_cli
FROM Facturas f
WHERE f.num_fac > 400
)


-- Operacion EXCEPT / Diferencia en algebra relacional
(
SELECT c.id_cli
FROM clientes c
)
EXCEPT --ALL
(
SELECT f.id_cli
FROM Facturas f
WHERE f.num_fac > 5010
)


