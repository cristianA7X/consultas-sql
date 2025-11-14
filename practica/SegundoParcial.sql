create database SegundoParcial
go
use SegundoParcial
go

create table Silla
(
	codSilla int identity(1,1),
	fechaCompra date,
	descripcion varchar(50),
	primary key(codsilla)
)


create table Aula
(
	codAula int identity(1,1),
	numero int,
	ubicacion varchar(20),
	maximas_sillas int,
	primary key(codAula)
)

create table Usado_en
(
	codSilla int not null,
	codAula int not null,
	fecha date,
	constraint PK_Usado_en primary key(codSilla, codAula, fecha),
	foreign key (codSilla) references Silla(codSilla),
	foreign key (codAula) references Aula(codAula)
)

insert into Silla values
('2022-01-10', 'silla escolar azul'),
('2022-01-15', 'silla escolar roja'),
('2022-02-05', 'silla de madera clara'),
('2022-02-20', 'silla de madera oscura'),
('2022-03-10', 'silla plástica verde'),
('2022-03-25', 'silla plástica amarilla'),
('2022-04-05', 'silla metálica gris'),
('2022-04-18', 'silla metálica negra'),
('2022-05-12', 'silla plegable azul'),
('2022-05-30', 'silla plegable roja'),
('2022-06-08', 'silla ergonómica negra'),
('2022-06-22', 'silla ergonómica gris'),
('2022-07-15', 'silla ejecutiva marrón'),
('2022-07-28', 'silla ejecutiva negra'),
('2022-08-10', 'silla con ruedas azul'),
('2022-08-25', 'silla con ruedas verde'),
('2022-09-05', 'silla de conferencia blanca'),
('2022-09-20', 'silla de conferencia negra'),
('2022-10-12', 'silla giratoria azul'),
('2022-10-30', 'silla giratoria roja'),
('2022-11-08', 'silla de biblioteca beige'),
('2022-11-25', 'silla de biblioteca marrón'),
('2022-12-10', 'silla infantil multicolor'),
('2022-12-28', 'silla infantil azul'),
('2023-01-15', 'silla estudiantil verde'),
('2023-01-30', 'silla estudiantil roja'),
('2023-02-14', 'silla universitaria negra'),
('2023-02-28', 'silla universitaria gris'),
('2023-03-10', 'silla de auditorio azul'),
('2023-03-25', 'silla de auditorio roja'),
('2023-04-05', 'silla de laboratorio blanca'),
('2023-04-20', 'silla de laboratorio negra'),
('2023-05-12', 'silla de computadora gris'),
('2023-05-30', 'silla de computadora azul'),
('2023-06-08', 'silla de oficina marrón'),
('2023-06-22', 'silla de oficina negra'),
('2023-07-15', 'silla de espera beige'),
('2023-07-28', 'silla de espera verde'),
('2023-08-10', 'silla plegable metálica'),
('2023-08-25', 'silla plegable plástica'),
('2023-09-05', 'silla escolar nueva azul'),
('2023-09-20', 'silla escolar nueva roja'),
('2023-10-12', 'silla ergonómica premium'),
('2023-10-30', 'silla ejecutiva premium'),
('2023-11-08', 'silla de conferencia lujosa'),
('2023-11-25', 'silla de biblioteca vintage'),
('2023-12-10', 'silla infantil segura'),
('2023-12-28', 'silla universitaria cómoda'),
('2024-01-15', 'silla de auditorio moderna'),
('2024-01-30', 'silla de laboratorio profesional');


insert into Aula values
(101, 'planta baja', 40),
(102, 'planta baja', 35),
(201, 'primer piso', 50),
(202, 'primer piso', 45),
(203, 'primer piso', 30),
(301, 'segundo piso', 60),
(302, 'segundo piso', 55),
(401, 'tercer piso', 40),
(402, 'tercer piso', 35),
(501, 'cuarto piso', 25);

insert into usado_en values
(1, 1, '2023-09-01'),
(2, 1, '2023-09-01'),
(3, 2, '2023-09-01'),
(4, 2, '2023-09-01'),
(5, 3, '2023-09-02'),
(6, 3, '2023-09-02'),
(7, 4, '2023-09-02'),
(8, 4, '2023-09-02'),
(9, 5, '2023-09-03'),
(10, 5, '2023-09-03'),
(11, 6, '2023-09-03'),
(12, 6, '2023-09-03'),
(13, 7, '2023-09-04'),
(14, 7, '2023-09-04'),
(15, 8, '2023-09-04'),
(16, 8, '2023-09-04'),
(17, 9, '2023-09-05'),
(18, 9, '2023-09-05'),
(19, 10, '2023-09-05'),
(20, 10, '2023-09-05'),
(21, 1, '2023-09-06'),
(22, 2, '2023-09-06'),
(23, 3, '2023-09-06'),
(24, 4, '2023-09-06'),
(25, 5, '2023-09-07'),
(26, 6, '2023-09-07'),
(27, 7, '2023-09-07'),
(28, 8, '2023-09-07'),
(29, 9, '2023-09-08'),
(30, 10, '2023-09-08');

select A.numero, count(codSilla) as [Cantidad de sillas por aula] from Usado_en U
join Aula A on U.codAula = A.codAula
group by U.codAula, A.numero

--Punto 1
select * from Usado_en u
join Aula a on u.codAula = a.codAula
where fecha = '2025-01-01' and maximas_sillas = (
									select maximas_sillas from Aula
									where numero = 100
								);


--Punto 2