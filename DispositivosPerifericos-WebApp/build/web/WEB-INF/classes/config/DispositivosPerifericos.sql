-- Drop database if exists DB_DispositvosPerifericos;
create database DB_DispositvosPerifericos;
use DB_DispositvosPerifericos;

create table Categorias (
	codigoCategoria int auto_increment,
	nombreCategoria varchar(50),
	descripcionCategoria varchar(100),
	primary key PK_codigoCategoria (codigoCategoria)
);

create table Perifericos (
	codigoPeriferico int auto_increment,
	nombrePeriferico varchar(80),
	marcaPeriferico varchar(50),
	modeloPeriferico varchar(50),
	precioPeriferico decimal(10,2),
	stockPeriferico int,
	codigoCategoria int,
	primary key PK_codigoPeriferico (codigoPeriferico),
	constraint FK_Perifericos_Categorias foreign key (codigoCategoria)
		references Categorias (codigoCategoria)
);

-- PROCEDIMIENTOS ALMACENADOS (CATEGORIAS) -------------------------
-- AGREGAR CATEGORIA
Delimiter $$
create procedure sp_AgregarCategoria (
	in nombre varchar(50),
	in descripcion varchar(100))
begin
	insert into Categorias (nombreCategoria, descripcionCategoria)
	values (nombre, descripcion);
end$$
Delimiter ;
call sp_AgregarCategoria('Teclados', 'Dispositivos de entrada para escritura');
call sp_AgregarCategoria('Ratones', 'Dispositivos de puntero y navegación');
call sp_AgregarCategoria('Monitores', 'Pantallas y displays externos');
call sp_AgregarCategoria('Impresoras', 'Dispositivos de impresión y escaneado');
call sp_AgregarCategoria('Audio', 'Dispositivos de sonido y audio');
call sp_AgregarCategoria('Almacenamiento', 'Discos duros y memorias USB');
call sp_AgregarCategoria('Webcams', 'Cámaras web y videoconferencia');
call sp_AgregarCategoria('Altavoces', 'Sistemas de sonido externos');
call sp_AgregarCategoria('Microfonos', 'Dispositivos de grabación de audio');
call sp_AgregarCategoria('Tablets Graficas', 'Dispositivos para diseño digital');
Select * from Categorias;

-- LISTAR CATEGORIAS
Delimiter $$
create procedure sp_ListarCategorias ()
begin
	select * from Categorias;
end$$
Delimiter ;
call sp_ListarCategorias();

-- ELIMINAR CATEGORIA
Delimiter $$
create procedure sp_EliminarCategoria (
	in codCategoria int)
begin
	delete from Categorias where codigoCategoria = codCategoria;
end$$
Delimiter ;

-- BUSCAR CATEGORIA
Delimiter $$
create procedure sp_BuscarCategoria (
	in codCategoria int)
begin
	select * from Categorias where codigoCategoria = codCategoria;
end$$
Delimiter ;
call sp_BuscarCategoria(1);

-- EDITAR CATEGORIA
Delimiter $$
create procedure sp_EditarCategoria (
	in codCategoria int,
	in nombre varchar(50),
	in descripcion varchar(100))
begin
	update Categorias set nombreCategoria = nombre, descripcionCategoria = descripcion
		where codigoCategoria = codCategoria;
end$$
Delimiter ;
call sp_EditarCategoria(1, 'Teclados Mecanicos', 'Dispositivos de entrada mecánicos especializados');

-- PROCEDIMIENTOS ALMACENADO PERIFERICOS -------------------------
-- AGREGAR PERIFERICO
Delimiter $$
create procedure sp_AgregarPeriferico (
	in nombre varchar(80),
	in marca varchar(50),
	in modelo varchar(50),
	in precio decimal(10,2),
	in stock int,
	in codCategoria int)
begin
	insert into Perifericos (nombrePeriferico, marcaPeriferico, modeloPeriferico, 
		precioPeriferico, stockPeriferico, codigoCategoria)
	values (nombre, marca, modelo, precio, stock, codCategoria);
end$$
Delimiter ;

call sp_AgregarPeriferico('Teclado Mecánico RGB', 'Logitech', 'G915', 1250.00, 15, 1);
call sp_AgregarPeriferico('Mouse Gaming', 'Razer', 'DeathAdder V3', 850.00, 25, 2);
call sp_AgregarPeriferico('Monitor 24 pulgadas', 'Samsung', 'F24T450FQL', 2100.00, 8, 3);
call sp_AgregarPeriferico('Impresora Multifuncional', 'HP', 'DeskJet 2720', 750.00, 12, 4);
call sp_AgregarPeriferico('Audífonos Inalámbricos', 'Sony', 'WH-1000XM4', 3200.00, 6, 5);
call sp_AgregarPeriferico('Disco Duro Externo 1TB', 'Western Digital', 'My Passport', 650.00, 20, 6);
call sp_AgregarPeriferico('Webcam Full HD', 'Logitech', 'C920', 950.00, 18, 7);
call sp_AgregarPeriferico('Altavoces 2.1', 'Creative', 'A250', 450.00, 14, 8);
call sp_AgregarPeriferico('Micrófono USB', 'Blue', 'Yeti', 1800.00, 9, 9);
call sp_AgregarPeriferico('Tablet Gráfica', 'Wacom', 'Intuos Pro', 2800.00, 5, 10);
Select * from Perifericos;
-- LISTAR PERIFERICOS
Delimiter $$
create procedure sp_ListarPerifericos ()
begin
	select * from Perifericos;
end$$
Delimiter ;
call sp_ListarPerifericos();

-- ELIMINAR PERIFERICO
Delimiter $$
create procedure sp_EliminarPeriferico (
	in codPeriferico int)
begin
	delete from Perifericos where codigoPeriferico = codPeriferico;
end$$
Delimiter ;
call sp_EliminarPeriferico(0);

-- BUSCAR PERIFERICO
Delimiter $$
create procedure sp_BuscarPeriferico (
	in codPeriferico int)
begin
	select * from Perifericos where codigoPeriferico = codPeriferico;
end$$
Delimiter ;
call sp_BuscarPeriferico(1);

-- EDITAR PERIFERICO
Delimiter $$
create procedure sp_EditarPeriferico (
	in codPeriferico int,
	in nombre varchar(80),
	in marca varchar(50),
	in modelo varchar(50),
	in precio decimal(10,2),
	in stock int,
	in codCategoria int)
begin
	update Perifericos set nombrePeriferico = nombre, marcaPeriferico = marca,
		modeloPeriferico = modelo, precioPeriferico = precio, 
		stockPeriferico = stock, codigoCategoria = codCategoria
			where codigoPeriferico = codPeriferico;
end$$
Delimiter ;
call sp_EditarPeriferico(1, 'Teclado Mecánico RGB Pro', 'Logitech', 'G915 TKL', 1350.00, 12, 1);