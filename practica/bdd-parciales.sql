create database Escuela
go
use Escuela
go

create table Silla
(
	codSilla int,
	fechaCompra date,
	descripcion varchar(25),
	primary key(codSilla)
)

create table Aula
(
	codAula int,
	numero int,
	ubicacion varchar(15),
	maximas_sillas int,
	primary key (codAula)
)
create table Auditoria_Aulas
(
	id_log int identity(1,1),
	accion varchar(50),
	codAuditoria int,
	numero int,
	ubicacion varchar(50),
	maximas_sillas int,
	fechaAuditoria date,
	primary key (id_log)
)
drop table Auditoria_Aulas

create table Usado_en
(
	codSilla int not null,
	codAula int not null,
	fecha date,
	foreign key (codSilla) references Silla (codSilla),
	foreign key (codAula) references Aula (codAula),
	constraint PK_usado_en primary key (codSilla, codAula)

)

insert into aula (codaula, numero, ubicacion, maximas_sillas) values
(1, 101, 'planta baja', 30),
(2, 102, 'planta baja', 25),
(3, 201, 'planta alta', 35),
(4, 202, 'planta alta', 28),
(5, 301, 'planta alta', 32),
(6, 302, 'planta alta', 26),
(7, 103, 'planta baja', 40),
(8, 104, 'planta baja', 22),
(9, 203, 'planta alta', 29),
(10, 204, 'planta alta', 27);

insert into silla (codsilla, fechacompra, descripcion) values
(1, '2015-03-10', 'de madera'),
(2, '2015-08-22', 'de madera'),
(3, '2016-01-15', 'de madera'),
(4, '2016-05-30', 'de madera'),
(5, '2016-11-12', 'de madera'),
(6, '2017-02-28', 'de madera'),
(7, '2017-07-18', 'de madera'),
(8, '2017-12-05', 'de madera'),
(9, '2018-04-20', 'de madera'),
(10, '2018-09-08', 'de madera'),
(11, '2019-01-25', 'de plástico'),
(12, '2019-06-14', 'de plástico'),
(13, '2019-10-30', 'de plástico'),
(14, '2020-03-17', 'de plástico'),
(15, '2020-08-03', 'de plástico'),
(16, '2021-01-19', 'de plástico'),
(17, '2021-05-07', 'de plástico'),
(18, '2021-10-23', 'de plástico'),
(19, '2022-02-14', 'de plástico'),
(20, '2022-07-01', 'de plástico'),
(21, '2022-11-18', 'de plástico'),
(22, '2023-04-05', 'de plástico'),
(23, '2023-08-21', 'de plástico'),
(24, '2024-01-08', 'de plástico'),
(25, '2024-05-25', 'de plástico'),
(26, '2024-10-11', 'de plástico'),
(27, '2015-12-03', 'de madera'),
(28, '2016-09-19', 'de madera'),
(29, '2017-04-14', 'de madera'),
(30, '2018-11-27', 'de madera'),
(31, '2019-08-15', 'de plástico'),
(32, '2020-12-09', 'de plástico'),
(33, '2021-07-26', 'de plástico'),
(34, '2023-03-12', 'de plástico'),
(35, '2024-07-30', 'de plástico'),
(36, '2015-06-08', 'de oficina'),
(37, '2017-10-15', 'de oficina'),
(38, '2018-08-02', 'de oficina'),
(39, '2019-12-20', 'de oficina'),
(40, '2020-09-11', 'de oficina'),
(41, '2021-04-28', 'de oficina'),
(42, '2022-06-15', 'de oficina'),
(43, '2023-11-03', 'de oficina'),
(44, '2024-02-25', 'de oficina'),
(45, '2025-01-10', 'de oficina');

insert into usado_en values
(1, 1, '2015-03-20'), 
(2, 1, '2015-09-01'), 
(3, 1, '2016-01-25'), 
(4, 1, '2016-06-09'), 
(5, 1, '2016-11-22'),
(6, 2, '2017-03-10'), 
(7, 2, '2017-07-28'), 
(8, 2, '2017-12-15'), 
(9, 2, '2018-04-30'), 
(10, 2, '2018-09-18'),
(11, 3, '2019-02-04'), 
(12, 3, '2019-06-24'), 
(13, 3, '2019-11-09'), 
(14, 3, '2020-03-27'), 
(15, 3, '2020-08-13'),
(16, 4, '2021-01-29'), 
(17, 4, '2021-05-17'), 
(18, 4, '2021-11-02'), 
(19, 4, '2022-02-24'), 
(20, 4, '2022-07-11'),
(21, 5, '2022-11-28'), 
(22, 5, '2023-04-15'), 
(23, 5, '2023-08-31'), 
(24, 5, '2024-01-18'), 
(25, 5, '2024-06-04'),
(26, 6, '2024-10-21'), 
(27, 6, '2015-12-13'), 
(28, 6, '2016-09-29'), 
(29, 6, '2017-04-24'), 
(30, 6, '2018-12-07'),
(31, 7, '2019-08-25'), 
(32, 7, '2020-12-19'), 
(33, 7, '2021-08-05'), 
(34, 7, '2023-03-22'), 
(35, 7, '2024-08-09'),
(36, 9, '2015-06-18'), 
(37, 9, '2017-10-25'), 
(38, 9, '2018-08-12'), 
(39, 9, '2019-12-30'), 
(40, 9, '2020-09-21'),
(41, 10, '2021-05-08'), 
(42, 10, '2022-06-25'), 
(43, 10, '2023-11-13'), 
(44, 10, '2024-03-07'), 
(45, 10, '2025-01-20');


insert into Silla values
(46, '2015-04-12', 'de madera'),
(47, '2016-07-23', 'de plástico'),
(48, '2017-09-05', 'de madera'),
(49, '2018-11-18', 'de plástico'),
(50, '2019-02-14', 'de madera'),
(51, '2020-05-27', 'de plástico'),
(52, '2021-08-09', 'de madera'),
(53, '2022-10-22', 'de plástico'),
(54, '2023-12-15', 'de madera'),
(55, '2024-06-28', 'de plástico');