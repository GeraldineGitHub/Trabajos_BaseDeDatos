-- 
-- Materia: Base de Datos 1
-- Fecha: 24/03/2024
--
-- =====================================================================
--               Base de datos "Libre Compra".                       
-- =====================================================================
--
-- Modelo Relacional de la base de datos:
-- Clientes  (id_cli, nom_cli, loc_cli, email_cli) 
-- Facturas  (num_fac, fec_fac, imp_fac, id_cli)
-- Detalles  (num_fac, cod_art, cant_det) 
-- Art�culos (cod_art, cod_rub, descrip_art, stock_art, precio_art)
-- Rubros    (cod_rub, nom_rub) 
--

-- =====================================================================

-- Insertar datos en la tabla Rubros.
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

-- Insertar datos en la tabla Articulos.
INSERT INTO Articulos (cod_art, cod_rub, descrip_art, stock_art, precio_art) VALUES
    (101, 1, 'Tel�fono inteligente', 50, 499.99),
    (102, 2, 'Camiseta', 100, 19.99),
    (103, 3, 'Sof�', 20, 699.99),
    (104, 1, 'Auriculares inal�mbricos', 30, 79.99),
    (105, 2, 'Vaqueros', 80, 39.99),
    (106, 3, 'Mesa de centro', 15, 149.99),
    (107, 4, 'Rompecabezas', 50, 9.99),
    (108, 5, 'Arroz', 200, 2.99),
    (109, 6, 'Bal�n de f�tbol', 40, 14.99),
    (110, 7, 'Novela de misterio', 60, 12.99),
    (111, 8, 'Silla de escritorio', 25, 89.99),
    (112, 9, 'Collar de plata', 15, 149.99),
    (113, 10, 'Zapatillas deportivas', 50, 59.99),
    (114, 11, 'Kit de maquillaje', 30, 29.99),
    (115, 12, 'Aceite de motor', 100, 19.99),
    (116, 13, 'Guitarra ac�stica', 10, 299.99),
    (117, 14, 'Set de pintura', 20, 24.99),
    (118, 15, 'Taladro el�ctrico', 15, 79.99),
    (119, 1, 'Cargador port�til', 40, 29.99),
    (120, 2, 'Bufanda', 60, 12.99);

-- Insertar datos en la tabla Clientes.
INSERT INTO Clientes (id_cli, nom_cli, loc_cli, email_cli) VALUES
    (1001, 'Juan P�rez', 'Buenos Aires', 'juan@example.com'),
    (1002, 'Mar�a Rodr�guez', 'La Plata', 'maria@example.com'),
    (1003, 'Carlos G�mez', 'Quilmes', 'carlos@example.com'),
    (1004, 'Ana Garc�a', 'Avellaneda', 'ana@example.com'),
    (1005, 'Luis Mart�nez', 'Tigre', 'luis@example.com'),
    (1006, 'Laura L�pez', 'Merlo', 'laura@example.com'),
    (1007, 'Javier Hern�ndez', 'Lan�s', 'javier@example.com'),
    (1008, 'Sof�a D�az', 'Berazategui', 'sofia@example.com'),
    (1009, 'Diego Torres', 'Vicente L�pez', 'diego@example.com'),
    (1010, 'Carmen Ruiz', 'Mor�n', 'carmen@example.com'),
    (1011, 'Francisco S�nchez', 'Quilmes', 'francisco@example.com'),
    (1012, 'Elena Castro', 'Merlo', 'elena@example.com'),
    (1013, 'Manuel Vargas', 'San Fernando', 'manuel@example.com'),
    (1014, 'Isabel Flores', 'Escobar', 'isabel@example.com'),
    (1015, 'Jos� Ram�rez', 'San Miguel', 'jose@example.com'),
    (1016, 'Paula Torres', 'Pilar', 'paula@example.com'),
    (1017, 'Alberto Herrera', 'Florencio Varela', 'alberto@example.com'),
    (1018, 'Raquel Soto', 'Ituzaing�', 'raquel@example.com'),
    (1019, 'Pedro Castro', 'San Nicol�s', 'pedro@example.com'),
    (1020, 'Silvia Navarro', 'Z�rate', 'silvia@example.com'),
    (1021, 'Marin Sares', NULL, 'Marin@example.com'),
    (1022, 'Ludmila Antelo', NULL, 'Ludmila@example.com'),
    (1023, 'Miguel Suarez', 'Moreno', 'Miguel@example.com'),
    (1024, 'Tulio Vega', 'Merlo', 'Tulio@example.com');

-- Insertar datos en la tabla Facturas.
INSERT INTO Facturas (num_fac, fec_fac, imp_fac, id_cli) VALUES
    (5001, '2016-03-15', 199.99, 1001),
    (5002, '2017-05-22', 49.99, 1002),
    (5003, '2018-08-12', 899.99, 1003),
    (5004, '2019-11-03', 129.99, 1004),
    (5005, '2020-02-17', 299.99, 1005),
    (5006, '2021-06-05', 59.99, 1006),
    (5007, '2022-09-20', 479.99, 1007),
    (5008, '2023-01-01', 199.99, 1008),
    (5009, '2024-04-09', 349.99, 1009),
    (5010, '2024-07-14', 79.99, 1010),
    (5011, '2018-10-29', 169.99, 1011),
    (5012, '2021-12-02', 599.99, 1012),
    (5013, '2020-03-21', 239.99, 1013),
    (5014, '2024-05-08', 129.99, 1014),
    (5015, '2017-08-11', 449.99, 1015),
    (5016, '2019-11-25', 89.99, 1016),
    (5017, '2022-02-03', 319.99, 1017),
    (5018, '2023-06-30', 199.99, 1018),
    (5019, '2017-09-05', 249.99, 1019),
    (5020, '2018-12-20', 119.99, 1020),
    (5021, '2020-03-27', 330.99, 1021),
    (5022, '2019-07-18', 451.99, 1022),
	(5023, '2019-12-25', 356.99, NULL),
    (5024, '2017-11-04', 201.99, NULL);

-- Insertar datos en la tabla Detalles.
INSERT INTO Detalles (num_fac, cod_art, cant_det) VALUES
    (5001, 101, 2),
    (5001, 102, 3),
    (5002, 103, 1),
    (5002, 104, 2),
    (5003, 105, 1),
    (5003, 106, 1),
    (5004, 107, 5),
    (5004, 108, 2),
    (5005, 109, 1),
    (5005, 110, 4),
    (5006, 111, 3),
    (5006, 112, 1),
    (5007, 113, 2),
    (5007, 114, 3),
    (5008, 115, 1),
    (5008, 116, 1),
    (5009, 117, 2),
    (5009, 118, 1),
    (5010, 119, 3),
    (5010, 120, 2),
    (5011, 101, 1),
    (5011, 104, 3),
    (5012, 107, 2),
    (5012, 110, 1),
    (5013, 113, 1),
    (5013, 116, 2),
    (5014, 119, 3),
    (5014, 120, 1),
    (5015, 101, 2),
    (5015, 104, 1);
