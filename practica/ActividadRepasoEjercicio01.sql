create database [Tienda online]
go
use [Tienda online]
go



create table Proveedor
(
	NumeroProveedor int identity(1,1),
	NombreProveedor nvarchar(100),
	CategoriaProveedor nvarchar(100),
	CiudadProveedor nvarchar(100),
	primary key(NumeroProveedor)
);

create table Articulo
(
	NumeroArticulo int identity(1,1),
	Descripcion nvarchar(100),
	CiudadArticulo nvarchar(100),
	Precio decimal(12,2),
	primary key(NumeroArticulo)
);

create table Cliente
(
	NumeroCliente int identity(1,1),
	NombreCliente nvarchar(100),
	CiudadCliente nvarchar(100),
	primary key(NumeroCliente)
);


create table Pedido
(
	NumeroPedido int identity(1,1),
	NumeroProveedor int not null,
	NumeroCliente int not null,
	NumeroArticulo int not null,
	FechaPedido date,
	Cantidad int,
	PrecioTotal decimal(12,2),
	primary key(NumeroPedido),
	foreign key (NumeroProveedor) references Proveedor(NumeroProveedor),
	foreign key (NumeroCliente) references Cliente(NumeroCliente),
	foreign key (NumeroArticulo) references Articulo(NumeroArticulo)
);


create table Stock
(
	NumeroArticulo int not null,
	Fecha date,
	cantidad int,
	constraint PK_Stock primary key (NumeroArticulo, Fecha),
	foreign key (NumeroArticulo) references Articulo(NumeroArticulo)
);


insert into Proveedor (NombreProveedor, CategoriaProveedor, CiudadProveedor) values 
('Distribuidora Oeste', 'Electrónica', 'Morón'),
('Alimentos Merlo S.A.', 'Alimentos', 'Merlo'),
('Ferretería El Tornillo', 'Ferretería', 'Ituzaingó'),
('Textiles Moreno', 'Ropa', 'Moreno'),
('TecnoCastelar', 'Tecnología', 'Castelar'),
('Bebidas Haedo', 'Bebidas', 'Haedo'),
('Panificados Ramos', 'Panadería', 'Ramos Mejía'),
('Muebles San Justo', 'Hogar', 'San Justo'),
('ElectroLaferrere', 'Electrodomésticos', 'Laferrere'),
('Catán Construcciones', 'Materiales', 'González Catán');


insert into Articulo (Descripcion, CiudadArticulo, Precio) values
('Auriculares Bluetooth', 'Morón', 15000.00),
('Yerba Mate 1kg', 'Merlo', 2500.00),
('Martillo Acero', 'Ituzaingó', 4000.00),
('Campera Deportiva', 'Moreno', 18000.00),
('Mouse Gamer', 'Castelar', 12000.00),
('Cerveza Artesanal Pack 6', 'Haedo', 6000.00),
('Pan Casero 1kg', 'Ramos Mejía', 1800.00),
('Mesa de Madera', 'San Justo', 35000.00),
('Heladera No Frost', 'Laferrere', 220000.00),
('Bolsa de Cemento 50kg', 'González Catán', 9000.00);

insert into Cliente (NombreCliente, CiudadCliente) values
('Carlos López', 'Merlo'),
('María González', 'Moreno'),
('Javier Torres', 'Castelar'),
('Lucía Ramírez', 'Morón'),
('Diego Fernández', 'Ituzaingó'),
('Sofía Méndez', 'Haedo'),
('Alejandro Ruiz', 'Ramos Mejía'),
('Natalia Pereyra', 'San Justo'),
('Hernán Castro', 'Laferrere'),
('Valeria Ortiz', 'González Catán');

insert into Pedido (numeroproveedor, NumeroCliente, numeroarticulo, fechapedido, cantidad, preciototal) values
(1, 1, 1, '2025-09-28', 2, 30000.00),   -- proveedor 1, cliente 1, artículo 1
(2, 2, 2, '2025-09-28', 5, 12500.00),   -- proveedor 2, cliente 2, artículo 2
(3, 3, 3, '2025-09-28', 1, 4000.00),    -- proveedor 3, cliente 3, artículo 3
(4, 4, 4, '2025-09-28', 3, 54000.00),   -- proveedor 4, cliente 4, artículo 4
(5, 5, 5, '2025-09-28', 1, 12000.00),   -- proveedor 5, cliente 5, artículo 5
(6, 6, 6, '2025-09-28', 4, 24000.00),   -- proveedor 6, cliente 6, artículo 6
(7, 7, 7, '2025-09-28', 2, 3600.00),    -- proveedor 7, cliente 7, artículo 7
(8, 8, 8, '2025-09-28', 1, 35000.00),   -- proveedor 8, cliente 8, artículo 8
(9, 9, 9, '2025-09-28', 1, 220000.00),  -- proveedor 9, cliente 9, artículo 9
(10, 10, 10, '2025-09-28', 10, 90000.00); -- proveedor 10, cliente 10, artículo 10
insert into Pedido (numeroproveedor, NumeroCliente, numeroarticulo, fechapedido, cantidad, preciototal) values
(9, 1, 9, '2025-09-29', 1, 220000.00),
(1, 2, 1, '2025-09-29', 1, 15000.00),
(7, 3, 7, '2025-09-29', 4, 7200.00),
(8, 4, 8, '2025-09-29', 2, 70000.00),
(6, 5, 6, '2025-09-29', 12, 72000.00),
(2, 6, 2, '2025-09-29', 10, 25000.00),
(5, 7, 5, '2025-09-29', 2, 24000.00),
(3, 8, 3, '2025-09-29', 3, 12000.00),
(4, 9, 4, '2025-09-29', 1, 18000.00),
(10, 10, 10, '2025-09-29', 5, 45000.00);

insert into Stock (NumeroArticulo, Fecha, cantidad) values
(1, '2025-09-27', 20),
(2, '2025-09-27', 50),
(3, '2025-09-27', 15),
(4, '2025-09-27', 10),
(5, '2025-09-27', 25),
(6, '2025-09-27', 40),
(7, '2025-09-27', 30),
(8, '2025-09-27', 5),
(9, '2025-09-27', 8),
(10, '2025-09-27', 60);

select Descripcion from Articulo


--1. Hallar el código (nroProv) de los proveedores que
--proveen el artículo a146. 
select distinct numeroProveedor from Pedido
join Articulo on Pedido.NumeroArticulo = Articulo.NumeroArticulo
where Descripcion like 'a%'

/*2. Hallar los clientes (nomCli) que solicitan artículos provistos por p015.*/
select distinct NombreCliente from Pedido
join Articulo on Pedido.NumeroArticulo = Articulo.NumeroArticulo
join Cliente on Pedido.NumeroCliente = Cliente.NumeroCliente
join Proveedor on Pedido.NumeroCliente = Proveedor.NumeroProveedor
where NombreProveedor like 'Alimentos Merlo S.A.'

/*
3. Hallar los clientes que solicitan algún item provisto por proveedores con 
   categoría mayor que 4.
*/

select NombreCliente from Pedido
join Cliente on Pedido.NumeroCliente = Cliente.NumeroCliente
join Proveedor on Pedido.NumeroProveedor = Proveedor.NumeroProveedor
where CategoriaProveedor like 'Tec%'
--consulta de prueba
select * from Proveedor;

/*
4. Hallar los pedidos en los que un cliente de Rosario solicita artículos 
   producidos en la ciudad de Mendoza.
*/
select * from Pedido
join Cliente on Pedido.NumeroCliente = Cliente.NumeroCliente
join Articulo on Pedido.NumeroArticulo = Articulo.NumeroArticulo
where CiudadCliente = 'Rosario' and CiudadArticulo = 'Mendoza'

/*
5. Hallar los pedidos en los que el cliente c23 solicita artículos solicitados 
   por el cliente c30.
*/
select * from Pedido
join Cliente on Pedido.NumeroCliente = Cliente.NumeroCliente
where NombreCliente like '%López' and Pedido.NumeroArticulo in
	(
	select NumeroArticulo from Pedido
	join Cliente on Pedido.NumeroCliente = Cliente.NumeroCliente
	where NombreCliente like '%Castro'
	);

select * from Cliente

/*
6. Hallar los proveedores que suministran todos los artículos cuyo precio es 
   superior al precio promedio de los artículos que se producen en La Plata.
*/
select NombreProveedor, Precio from Pedido
join Proveedor on Pedido.NumeroProveedor = Proveedor.NumeroProveedor
join Articulo on Pedido.NumeroArticulo = Articulo.NumeroArticulo
where Precio <=(select avg(precio) as [Precio promedio] from Articulo);

/*
7. Hallar la cantidad de artículos diferentes provistos por cada proveedor que 
   provee a todos los clientes de Junín.
*/
select Proveedor.NumeroProveedor, count(distinct Pedido.NumeroArticulo) as [Cantidad de articulos]  from Pedido
join Cliente on Pedido.NumeroCliente = Cliente.NumeroCliente
join Proveedor on Pedido.NumeroProveedor = Proveedor.NumeroProveedor
where CiudadCliente like 'Merlo'
group by Proveedor.NumeroProveedor

/*
9. Hallar los proveedores que han provisto más de 1000 unidades entre los 
   artículos A001y A100.
*/
select Proveedor.NombreProveedor, sum(Cantidad) as Cantidad from Pedido
join Proveedor on Pedido.NumeroProveedor = Proveedor.NumeroProveedor
group by Proveedor.NombreProveedor
having sum(Cantidad) >= 10

/*
10. Listar la cantidad y el precio total de cada artículo que han pedido los 
	Clientes a sus proveedores entre las fechas 01-01-2004 y 31-03-2004 (se requiere 
	visualizar Cliente, Articulo, Proveedor, Cantidad y Precio).
*/

select 
	sum(cantidad) as [Cantidad total], 
	sum([PrecioTotal]) as [Precio total], 
	Descripcion,
	Cliente.NombreCliente, 
	Proveedor.NombreProveedor 
from Pedido
join Articulo on Pedido.NumeroArticulo = Articulo.NumeroArticulo
join Cliente on Pedido.NumeroCliente = Cliente.NumeroCliente
join Proveedor on Pedido.Numeroproveedor = proveedor.Numeroproveedor
--where FechaPedido between '2004-01-01' and '2004-03-31'
group by
	Descripcion, Cliente.NombreCliente, Proveedor.NombreProveedor
--11. Idem anterior y que además la Cantidad sea mayor o igual a 1000 o el 
--	  Precio sea mayor a 1000.
having sum(cantidad) >= 1000 or sum(PrecioTotal) > 1000 

/*
12. Listar la descripción de los artículos en donde se hayan pedido en el día 
	más del stock existente para ese mismo día.
*/
select A.Descripcion from Pedido P
join Articulo A on P.NumeroArticulo = A.NumeroArticulo
join Stock S on P.NumeroArticulo = S.NumeroArticulo and P.FechaPedido = S.Fecha
group by
	A.NumeroArticulo,
	A.Descripcion,
	S.cantidad
having sum(P.Cantidad) > S.cantidad

