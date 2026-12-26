-- 
-- Materia: Base de Datos 1
-- Fecha: 24/03/2024
--
------------------------------------------------------------------------
--
-- Objetivos del taller:               
-- > Operaciones basicas en SQL.
--   � Funciones de agregaci�n.
--   � Valores nulos.
--   � Subconsultas anidadas.
--   � Vistas.
--   � Reunion de relaciones.
--   � Consultas complejas.
------------------------------------------------------------------------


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
-- Funciones de agregaci�n.
-- =====================================================================
Las funciones de agregaci�n son funciones que toman una colecci�n (un conjunto o multiconjunto) de valores
como entrada y producen un �nico valor como salida.
� Media: AVG
� M�nimo: MIN
� M�ximo: MAX
� Total: SUM
� Contar: COUNT

La entrada a sum y avg debe ser una colecci�n de n�meros, pero los otros operadores pueden operar sobre
colecciones de datos de tipo no num�rico, tales como las cadenas.
En SQL, las funciones de agregaci�n no se pueden componer. As�, no est� permitido el uso de max (avg (�)).

-- AVG
SELECT AVG (f.imp_fac) AS promedio
FROM Clientes c, Facturas f
WHERE c.id_cli = f.id_cli
AND c.loc_cli ILIKE 'merlo'

-- MIN
SELECT MIN (a.precio_art) AS minimo
FROM Articulos a

-- MAX
SELECT MAX (a.precio_art) AS maximo
FROM Articulos a

-- SUM
SELECT SUM (a.precio_art) AS suma
FROM Articulos a

-- COUNT
SELECT COUNT (c.loc_cli) AS total
FROM Clientes c, Facturas f
WHERE c.id_cli = f.id_cli
AND c.loc_cli ILIKE 'merlo'


-- DISTINCT
Hay casos en los que se deben eliminar los duplicados antes de calcular una funci�n de agregaci�n. Para
eliminar duplicados se utiliza la palabra clave distinct en la expresi�n de agregaci�n.
SELECT COUNT (DISTINCT c.loc_cli) AS totales_distintos
FROM Clientes c, Facturas f
WHERE c.id_cli = f.id_cli
AND c.loc_cli ILIKE 'merlo'

SQL no permite el uso de distinct con count (*). S� se permite, sin embargo, el uso de distinct con max y
min, incluso cuando el resultado no cambia. Se puede usar la palabra clave all en lugar de distinct para especificar
la retenci�n de duplicados, pero como all se especifica de manera predeterminada, no es necesario incluir
dicha cl�usula.


-- GROUP BY 
Existen situaciones en las cuales ser�a deseable aplicar las funciones de agregaci�n no s�lo a un �nico conjunto de tuplas 
sino tambi�n a un grupo de conjuntos de tuplas; esto se especifica en SQL usando la cl�usula group by. 
El atributo o atributos especificados en la cl�usula group by se usan para formar grupos. 
Las tuplas con el mismo valor en todos los atributos especificados en la cl�usula group by se colocan en un grupo.
SELECT c.loc_cli, AVG (f.imp_fac) AS promedio
FROM Clientes c, Facturas f
WHERE c.id_cli = f.id_cli
GROUP BY c.loc_cli

-- No olvidar colocar en el GROUP BY las columnas que no formen parte de una funcion de agregacion.
SELECT c.loc_cli, AVG (f.imp_fac) AS promedio, f.fec_fac
FROM Clientes c, Facturas f
WHERE c.id_cli = f.id_cli
GROUP BY c.loc_cli

-- Arreglando el error.
SELECT c.loc_cli, AVG (f.imp_fac) AS promedio, f.fec_fac
FROM Clientes c, Facturas f
WHERE c.id_cli = f.id_cli
GROUP BY c.loc_cli, f.fec_fac


-- Clausula HAVING
A veces es m�s �til establecer una condici�n que se aplique a los grupos que una que se aplique a las tuplas.
Para expresar este tipo de consultas se utiliza la cl�usula having de SQL. Los predicados de la cl�usula having
se aplican despu�s de la formaci�n de grupos, de modo que se pueden usar las funciones de agregaci�n.
SELECT c.loc_cli, AVG (f.imp_fac) AS promedio
FROM Clientes c, Facturas f
WHERE c.id_cli = f.id_cli
GROUP BY c.loc_cli
HAVING COUNT (c.loc_cli) >= 2

Si en una misma consulta aparece una cl�usula where y una cl�usula having, se aplica primero el predicado
de la cl�usula where. Las tuplas que satisfagan el predicado de la cl�usula where se colocan en grupos
seg�n la cl�usula group by. La cl�usula having, si existe, se aplica entonces a cada grupo; los grupos que no
satisfagan el predicado de la cl�usula having se eliminan. La cl�usula select utiliza los grupos restantes para
generar las tuplas resultado de la consulta.
SELECT c.loc_cli, AVG (f.imp_fac) AS promedio
FROM Clientes c, Facturas f
WHERE c.id_cli = f.id_cli
GROUP BY c.loc_cli
HAVING COUNT (c.loc_cli) >= 2
AND c.loc_cli ILIKE 'merlo'


-- =====================================================================
-- Valores nulos.
-- =====================================================================
SQL permite el uso de valores nulos para indicar la ausencia de informaci�n sobre el valor de un atributo.
En un predicado se puede usar la palabra clave especial null para comprobar si un valor es nulo.
SELECT c.*, f.*
FROM Clientes c, Facturas f
WHERE c.id_cli = f.id_cli
AND c.loc_cli IS NULL;

El predicado is not null pregunta por la ausencia de un valor nulo.
SELECT c.*, f.*
FROM Clientes c, Facturas f
WHERE c.id_cli = f.id_cli
AND c.loc_cli IS NOT NULL;

El resultado de una expresi�n aritm�tica (incluyendo por ejemplo +,�,* o /) es nulo si cualquiera de los
valores de entrada es nulo. SQL trata como desconocido el resultado de cualquier comparaci�n que implique
un valor nulo (aparte de is null e is not null). Dado que el predicado en una cl�usula where puede
incluir operaciones booleanas tales como and, or y not sobre los resultados de las comparaciones, las definiciones
de estas operaciones se extienden para manejar el valor desconocido,

La existencia de valores nulos tambi�n complica el procesamiento de los operadores de agregaci�n.
En general, las funciones de agregaci�n tratan los valores nulos seg�n la regla siguiente: todas las funciones
de agregaci�n excepto count(*) ignoran los valores nulos de la colecci�n de datos de entrada. Como resultado
de ignorar los valores nulos, la colecci�n de valores de entrada puede resultar vac�a. El c�lculo de count
de una colecci�n vac�a se define como 0 y todas las dem�s operaciones de agregaci�n devuelven un valor nulo cuando
se aplican sobre una colecci�n de datos vac�a. El efecto de los valores nulos en algunas de las construcciones
m�s complicadas de SQL puede ser m�s sutil.
Hay que aclarar que la funci�n COUNT(*), cuenta todos los registros en una tabla, incluidos los que contienen valores nulos. 
Sin embargo, la funci�n COUNT(columna) cuenta solo los registros donde la columna especificada no es nula.

SQL tambi�n permite determinar si el resultado de una comparaci�n es desconocido en lugar de cierto o
falso usando las cl�usulas is unknown (es desconocido) e is not unknown (no es desconocido).
La expresi�n IS UNKNOWN es espec�fica para columnas de tipo booleano.

SELECT c.*, f.*
FROM Clientes c, Facturas f
WHERE c.id_cli = f.id_cli
AND c.loc_cli IS UNKNOWN;


-- =====================================================================
-- Subconsultas anidadas.
-- =====================================================================
SQL proporciona un mecanismo para las subconsultas anidadas. Una subconsulta es una expresi�n select-from-where
que se anida dentro de otra consulta. Un uso com�n de subconsultas es llevar a cabo comprobaciones
sobre pertenencia a conjuntos, comparaci�n de conjuntos y cardinalidad de conjuntos.

-- Pertenencia a conjuntos.
SQL utiliza el c�lculo relacional para las operaciones que permiten comprobar la pertenencia de una tupla a
una relaci�n. La conectiva in comprueba la pertenencia a un conjunto, donde el conjunto es la colecci�n de
valores resultado de una cl�usula select. La conectiva not in comprueba la no pertenencia a un conjunto.

-- IN
SELECT f.num_fac, f.fec_fac, f.imp_fac, f.id_cli
FROM Facturas f
WHERE f.id_cli IN (
                   SELECT c.id_cli
				   FROM clientes c
				   WHERE c.loc_cli = 'Quilmes'
				  )

-- NOT IN
SELECT f.num_fac, f.fec_fac, f.imp_fac, f.id_cli
FROM Facturas f
WHERE f.id_cli NOT IN (
                       SELECT c.id_cli
				       FROM clientes c
				       WHERE c.loc_cli = 'Quilmes'
				      )

-- En este caso que no se encuentre en un conjunto de localidades especifico.
SELECT c.id_cli, c.nom_cli, c.loc_cli, c.email_cli
FROM clientes c
WHERE c.loc_cli NOT IN ('Quilmes', 'Merlo')

-- Otra forma de aplicarlo.
SELECT
    F.num_fac,
    F.fec_fac,
    F.imp_fac,
    C.id_cli,
    C.nom_cli,
    C.loc_cli,
    C.email_cli,
    D.cod_art,
    D.cant_det
FROM
    Facturas F,
	Clientes C,
	Detalles D
WHERE F.id_cli = C.id_cli
  AND F.num_fac = D.num_fac
  AND (C.id_cli, F.imp_fac) IN (SELECT C.id_cli, F.imp_fac
							    FROM Facturas F, Clientes C
								WHERE F.id_cli = C.id_cli
								AND F.imp_fac > 400
								)


-- Comparaci�n de conjuntos
-- SOME
En SQL, SOME es un sin�nimo de ANY (SQL92) y se utiliza en combinaci�n con una subconsulta para 
comparar un valor con algunos de los valores resultantes de esa subconsulta. 
La subconsulta debe devolver un conjunto de valores que se puedan comparar con el valor proporcionado. 
La condici�n SOME devolver� verdadero si la comparaci�n es verdadera para al menos uno de los valores en la subconsulta.
La expresi�n: �mayor que al menos una� se representa en SQL por > some. 
Esta constructora permite reescribir la consulta en una forma m�s parecida a la 
formulaci�n de la consulta en lenguaje natural.
SQL tambi�n permite realizar las comparaciones < some, <= some, >= some, = some y <> some
-- Ejemplo, mostrar las facturas que tienen un ID de cliente mayor que al menos uno de la localidad de Quilmes.
SELECT f.num_fac, f.fec_fac, f.imp_fac, f.id_cli
FROM Facturas f
WHERE f.id_cli > SOME (
                       SELECT c.id_cli
				       FROM clientes c
				       WHERE c.loc_cli = 'Quilmes'
				      )

-- ALL
El operador ALL en SQL se utiliza para comparar un valor con todos los valores resultantes de una subconsulta. 
La subconsulta debe devolver un conjunto de valores que se pueda comparar con el valor proporcionado. 
La condici�n ALL devolver� verdadero si la comparaci�n es verdadera para todos los valores en la subconsulta.
La constructora > all corresponde a la expresi�n �superior a todas�.
SQL tambi�n permite utilizar las comparaciones < all, <= all, >= all, = all y <> all.
Es importante tener en cuenta que el uso de ALL implica que la subconsulta debe devolver al menos un resultado. 
Adem�s, si la subconsulta devuelve valores nulos, la condici�n ALL no evaluar� como verdadera, 
ya que un valor nulo no se considera ni verdadero ni falso en una comparaci�n.
-- Ejemplo, encontrar todos los productos que tienen un precio mayor que todos los productos de la localidad de "La PLata".
SELECT f.num_fac, f.fec_fac, f.imp_fac, f.id_cli
FROM Facturas f
WHERE f.imp_fac > ALL (SELECT F.imp_fac
                       FROM Facturas F, Clientes C
					   WHERE F.id_cli = C.id_cli
					   AND C.loc_cli ILIKE 'La Plata'
					   )


-- Comprobaci�n de relaciones vac�as.
SQL incluye la posibilidad de comprobar si una subconsulta no produce ninguna tupla como resultado. La
constructora exists devuelve el valor cierto si la subconsulta argumento no es vac�a.
Utilizando la constructora not exists se puede comprobar la inexistencia de tuplas en el resultado de una
subconsulta. Adem�s, es posible usar la constructora not exists para simular la operaci�n de continencia de
conjuntos (es decir, superconjunto). As�, se puede escribir la expresi�n �la relaci�n A contiene a la relaci�n B�
como �not exists (B except A)�. Aunque no forma parte de SQL est�ndar, el operador contains aparece en
algunos sistemas relacionales.
-- Ejemplo, encontrar clientes para los cuales fue emitida alguna factura de Pilar, Merlo o Tigre.
SELECT c.*
FROM Clientes c
WHERE EXISTS (SELECT f.*
              FROM Facturas f
			  WHERE f.id_cli = c.id_cli
			  AND c.loc_cli IN ('Pilar', 'Merlo', 'Tigre')
			  )
			  
-- Ejemplo con NOT EXISTS, encontrar clientes para los cuales no fue emitida alguna factura de Pilar, Merlo o Tigre.
SELECT c.*
FROM Clientes c
WHERE NOT EXISTS (SELECT f.*
                  FROM Facturas f
				  WHERE f.id_cli = c.id_cli
				  AND c.loc_cli IN ('Pilar', 'Merlo', 'Tigre')
				  )

�Como hace la validacion internamente el EXIST sobre las tuplas analizadas? �Su uso puede ayudarnos a mejorar tiempos de consultas? Justifique.

-- Resumiendo;
La cl�usula EXISTS en SQL se utiliza para verificar la existencia de registros que satisfacen 
cierta condici�n dentro de una subconsulta. La subconsulta puede ser una consulta SELECT, 
una expresi�n de tabla derivada o incluso otra subconsulta con EXISTS. 
La cl�usula EXISTS devuelve un valor booleano (VERDADERO o FALSO) indicando si la subconsulta devuelve alg�n resultado.
Es importante destacar que la subconsulta dentro de EXISTS no tiene que devolver datos reales; 
solo necesita devolver alg�n resultado para que EXISTS eval�e como verdadero.
La cl�usula EXISTS es �til cuando deseas verificar la existencia de registros que cumplan ciertas condiciones, 
pero no necesitas recuperar los datos espec�ficos de esos registros.


-- Comprobaci�n de tuplas duplicadas.
-- NOTA: No es est�ndar en SQL. 
SQL incluye la posibilidad de comprobar si una subconsulta produce como resultado tuplas duplicadas. La
constructora unique devuelve el valor cierto si la subconsulta que se le pasa como argumento no produce
tuplas duplicadas.
-- Ejemplo, obtener todos los rubros que tienen un solo articulo.
SELECT r.*
FROM Rubros r
WHERE UNIQUE (
              SELECT a.cod_rub
			  FROM Articulos a 
             )


-- Regla general de las subconsultas.
En consultas que contengan subconsultas se aplica una regla de visibilidad para las variables tupla. 
En una subconsulta, s�lo se pueden usar variables tupla que est�n definidas en la propia subconsulta o en cualquier
consulta que contenga a dicha subconsulta. Si una variable tupla est� definida tanto localmente (en una sub-consulta) 
como globalmente (en una consulta que contenga a la subconsulta) se aplica la definici�n local. 
Esta regla es an�loga a la utilizada para las variables en los lenguajes de programaci�n.

-- Ejemplo 1, variable tupla definida en la subconsulta (localmente).
SELECT f.num_fac, f.fec_fac, f.imp_fac, f.id_cli
FROM Facturas f
WHERE f.id_cli IN (
                   SELECT c.id_cli
				   FROM clientes c, Facturas f1
				   WHERE c.id_cli = f1.id_cli -- Usamos la variable tupla "f1" de la consulta local.
				   AND c.loc_cli = 'Quilmes'
				   )

-- Ejemplo 2, variable tupla definida en la consulta (globalmente).
SELECT f.num_fac, f.fec_fac, f.imp_fac, f.id_cli
FROM Facturas f
WHERE f.id_cli IN (
                   SELECT c.id_cli
				   FROM clientes c
				   WHERE c.id_cli = f.id_cli -- Usamos la variable tupla "f" de la consulta global.
				   AND c.loc_cli = 'Quilmes'
				   )


-- =====================================================================
-- Vistas.
-- =====================================================================
En SQL, una vista (o view en ingl�s) es una consulta almacenada que puede ser referenciada como si fuera una tabla. 
Una vista no contiene datos en s� misma, sino que proporciona una forma virtual de estructurar y presentar 
datos almacenados en tablas subyacentes. Las vistas se utilizan para simplificar consultas complejas, 
proporcionar un nivel de abstracci�n de la estructura de la base de datos y mejorar la seguridad al limitar 
el acceso directo a las tablas.

Una vista en SQL se define utilizando la orden create view. Para definir una vista se le debe dar un nombre y
se debe construir la consulta que genere dicha vista. La forma de la orden create view es la siguiente:

create view v as <expresi�n de consulta>

donde <expresi�n de consulta> puede ser cualquier consulta v�lida. El nombre de la vista se representa por v.


-- Estructura basica.
CREATE VIEW nombre_vista AS
SELECT columna1, columna2, ...
FROM tabla
WHERE condicion;

-- Uso de la vista.
SELECT * FROM nombre_vista;

-- Ejemplo de uso, armamos una vista con todos clientes que compraron algun articulo, lo llamaremos v_compras.
CREATE VIEW v_compras AS
SELECT
    F.num_fac,
    F.fec_fac,
    F.imp_fac,
    C.id_cli,
    C.nom_cli,
    C.loc_cli,
    C.email_cli,
    D.cod_art,
    D.cant_det
FROM
    Facturas F,
	Clientes C,
	Detalles D
WHERE F.id_cli = C.id_cli
  AND F.num_fac = D.num_fac;

-- Consultamos nuestra vista creada.
SELECT *
FROM v_compras


-- Beneficios de las Vistas:
Simplificaci�n de Consultas:
Las vistas pueden ocultar la complejidad de las consultas, permitiendo a los usuarios realizar consultas 
simples en lugar de lidiar con consultas complicadas y extensas.

Abstracci�n de la Estructura de la Base de Datos:
Las vistas proporcionan una capa de abstracci�n sobre la estructura de la base de datos. 
Puedes cambiar la estructura subyacente de las tablas sin afectar las consultas que utilizan la vista.

Seguridad:
Puedes usar vistas para limitar el acceso directo a las tablas. Esto significa que puedes otorgar permisos 
solo para acceder a las vistas, protegiendo as� los detalles internos de la base de datos.

Reutilizaci�n de Consultas:
Las vistas permiten definir consultas complejas una vez y utilizarlas en varios lugares.

-- Actualizaci�n de Vistas:
En muchos sistemas de gesti�n de bases de datos, las vistas son generalmente de solo lectura. 
Sin embargo, algunos sistemas permiten vistas actualizables, lo que significa que puedes realizar operaciones de inserci�n, 
actualizaci�n y eliminaci�n a trav�s de la vista, y estas operaciones se reflejar�n en las tablas subyacentes.


-- =====================================================================
-- Reunion de relaciones.
-- =====================================================================
SQL proporciona varios mecanismos para reunir relaciones, incluyendo reuniones condicionales y reuniones naturales,
as� como varias formas de reuni�n externa. Estas operaciones adicionales se usan a menudo como subconsultas
dentro de la cl�usula from.

-- INNER JOIN.
En SQL, un "inner join" es un tipo de operaci�n de uni�n que combina filas de dos o m�s tablas bas�ndose en una condici�n de coincidencia entre columnas. 
La cl�usula INNER JOIN se utiliza para combinar filas que tienen valores coincidentes en las columnas especificadas.
Es importante destacar que el "inner join" es el tipo de uni�n m�s com�n, 
y cuando simplemente utilizas la palabra clave JOIN, por defecto se trata de un "inner join".

-- Primera forma con producto cartesiano.
SELECT
    F.num_fac,
    F.fec_fac,
    F.imp_fac,
    C.id_cli,
    C.nom_cli,
    C.loc_cli,
    C.email_cli,
    D.cod_art,
    D.cant_det,
    A.descrip_art,
    A.stock_art,
    A.precio_art,
    R.nom_rub
FROM
    Facturas F,
	Clientes C,
	Detalles D,
	Articulos A,
	Rubros R
WHERE F.id_cli = C.id_cli
  AND F.num_fac = D.num_fac
  AND D.cod_art = A.cod_art
  AND A.cod_rub = R.cod_rub;

-- Segunda forma con INNER JOIN.
SELECT
    F.num_fac,
    F.fec_fac,
    F.imp_fac,
    C.id_cli,
    C.nom_cli,
    C.loc_cli,
    C.email_cli,
    D.cod_art,
    D.cant_det,
    A.descrip_art,
    A.stock_art,
    A.precio_art,
    R.nom_rub
FROM
    Facturas F JOIN Clientes C ON F.id_cli = C.id_cli
	JOIN Detalles D ON F.num_fac = D.num_fac
	JOIN Articulos A ON D.cod_art = A.cod_art
	JOIN Rubros R ON A.cod_rub = R.cod_rub;


-- NATURAL JOIN.
El NATURAL JOIN es una operaci�n de uni�n en SQL que combina autom�ticamente las columnas de dos tablas que tienen el mismo nombre. 
En lugar de especificar expl�citamente las columnas en las que se basa la uni�n, 
el NATURAL JOIN utiliza las columnas que tienen el mismo nombre en ambas tablas.
SELECT c.*
FROM Clientes c
NATURAL JOIN Facturas f;

-- Ejemplo, NATURAL JOIN con todas las tablas.
SELECT *
FROM Clientes
NATURAL JOIN Facturas
NATURAL JOIN Detalles
NATURAL JOIN Articulos
NATURAL JOIN Rubros;


-- LEFT JOIN.
El LEFT JOIN es un tipo de operaci�n de uni�n en SQL que devuelve todas las filas de la tabla izquierda (tabla principal) 
y las filas coincidentes de la tabla derecha (tabla secundaria). Si no hay coincidencias en la tabla derecha, 
se devuelven valores NULL en las columnas de la tabla derecha.
El LEFT JOIN es �til cuando deseas incluir todas las filas de la tabla izquierda en el resultado, 
independientemente de si hay coincidencias en la tabla derecha. Este tipo de uni�n es especialmente �til para obtener 
una vista completa de los datos de la tabla principal junto con informaci�n adicional de la tabla secundaria.

-- Ejemplo, todos los clientes que estan registrados y si tienen o no facturas registradas.
SELECT c.nom_cli, c.loc_cli, f.num_fac
FROM Clientes c
LEFT JOIN Facturas f ON c.id_cli = f.id_cli;


-- RIGHT JOIN.
El tipo de relaci�n reuni�n externa por la derecha (right outer join) es sim�trico al de reuni�n externa por la
izquierda (left outer join). Las tuplas de la relaci�n del lado derecho que no encajen con ninguna tupla de la relaci�n
del lado izquierdo se rellenan con valores nulos y se a�aden al resultado de la reuni�n externa por la derecha.
El RIGHT JOIN es un tipo de operaci�n de uni�n en SQL que devuelve todas las filas de la tabla derecha (tabla secundaria) 
y las filas coincidentes de la tabla izquierda (tabla principal). Si no hay coincidencias en la tabla izquierda, 
se devuelven valores NULL en las columnas de la tabla izquierda.

-- Ejemplo, todos las facturas que fueron emitidas y si tienen o no clientes asociados.
SELECT c.nom_cli, c.loc_cli, f.num_fac
FROM Clientes c
RIGHT JOIN Facturas f ON c.id_cli = f.id_cli;


-- FULL OUTER JOIN.
El tipo de reuni�n externa completa (full outer join) es una combinaci�n de los tipos de reuni�n externa por
la derecha y por la izquierda. Despu�s de calcular el resultado de la reuni�n interna, las tuplas de la relaci�n
del lado izquierdo que no encajen con ninguna tupla de la relaci�n del lado derecho se completan con valores
nulos y se a�aden al resultado. De forma an�loga, las tuplas de la relaci�n del lado derecho que no encajen
con ninguna tupla de la relaci�n del lado izquierdo, se completan con valores nulos y se a�aden al resultado.
Resumiendo, el FULL OUTER JOIN es un tipo de operaci�n de uni�n en SQL que devuelve todas las filas de ambas tablas, 
incluyendo las filas que no tienen coincidencias en ambas tablas. 
Si no hay coincidencias en una tabla, las columnas de la otra tabla mostrar�n valores NULL.

-- Ejemplo, clientes y facturas que fueron emitidas o no.
SELECT c.nom_cli, c.loc_cli, f.num_fac
FROM Clientes c
FULL JOIN Facturas f ON c.id_cli = f.id_cli;


-- =====================================================================
-- Consultas complejas.
-- =====================================================================
Las consultas complejas son a menudo dif�ciles o imposibles de escribir como un �nico bloque SQL o
una uni�n, intersecci�n o diferencia de bloques SQL (un bloque SQL consiste en una �nica instrucci�n
select from where, posiblemente con cl�usulas group by y having).

-- Relaciones derivadas.
SQL permite el uso de una expresi�n de subconsulta en la cl�usula from. Si se usa una expresi�n de este tipo
se debe dar un nombre a la relaci�n resultado y se pueden renombrar los atributos usando la cl�usula as.

-- Ejemplo, obtenemos las localidades con el importe promedio. 
SELECT localidad, importe_promedio
FROM (SELECT c.loc_cli, AVG (f.imp_fac)
      FROM Clientes c, Facturas f
	  WHERE c.id_cli = f.id_cli
	  GROUP BY c.loc_cli
) AS resultado1 (localidad, importe_promedio)


-- La clausula WITH:
Las consultas complicadas son mucho m�s f�ciles de formular y de entender si se descomponen en vistas
m�s simples y despu�s se combinan, al igual que se estructuran los programas, descomponiendo sus tareas
en procedimientos. Sin embargo, son distintas a la definici�n de procedimientos en cuanto a que una cl�usula
create view crea una definici�n de vista en la base de datos y esa definici�n de vista permanece en la base
de datos hasta que se ejecuta una orden drop view nombre-vista.
La cl�usula with proporciona una forma de definir una vista temporal cuya definici�n est� disponible s�lo
para la consulta en la que aparece esta cl�usula.

-- Ejemplo, creamos una vista temporal con clientes de la localidad de "Quilmes".
WITH clientes_de_quilmes AS (
SELECT f.num_fac, f.fec_fac, f.imp_fac, f.id_cli
FROM Facturas f
WHERE f.id_cli IN (
                   SELECT c.id_cli
				   FROM clientes c
				   WHERE c.id_cli = f.id_cli -- Usamos la variable tupla "f" de la consulta global.
				   AND c.loc_cli = 'Quilmes'
				   )
)
SELECT *
FROM clientes_de_quilmes




