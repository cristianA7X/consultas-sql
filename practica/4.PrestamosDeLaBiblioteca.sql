create database Biblioteca;
use Biblioteca;

create table Usuario
(
	carnet int identity(1,1)
	primary key (carnet)
);

create table MaterialBibliografico
(
	ejemplar int identity(1,1),
	isbn varchar(13),
	cantidad_de_paginas int,
	constraint PK_material_bibliografico primary key (ejemplar, isbn)
);

create table Libro
(
	ejemplar int identity(1,1),
	isbn varchar(13),
	capitulos int,
	constraint PK_libro primary key (ejemplar, isbn),
	constraint FK_material_bibliografico foreign key (ejemplar, isbn) references MaterialBibliografico (ejemplar, isbn)
);

create table Revista
(
	ejemplar int identity(1,1),
	isbn varchar(13),
	categoria varchar(15),
	constraint PK_revista primary key (ejemplar, isbn),
	constraint FK_material_bibliografico_revista foreign key (ejemplar, isbn) references MaterialBibliografico (ejemplar, isbn)
);

create table [Sala de lectura]
(
	id_sala_de_lectura int primary key
);

create table [Pide prestado]
(
	carnet int not null,
	ejemplar int not null,
	isbn varchar(13) not null,
	fecha_de_prestamo date
	constraint PK_pide_prestado primary key (carnet, ejemplar, isbn)
	foreign key (carnet) references Usuario(carnet),
	constraint PK_material_bibliografico_pide_prestado foreign key (ejemplar, isbn) references MaterialBibliografico(ejemplar, isbn),
);

drop table [Pide prestado];

create table Consulta
(
	carnet int not null,
	ejemplar int not null,
	isbn varchar(13) not null,
	id_sala_de_lectura int not null,
	constraint PK_consulta primary key (carnet, ejemplar, isbn),
	foreign key (carnet) references Usuario(carnet),
	constraint PK_material_bibliografico_consulta foreign key (ejemplar, isbn) references MaterialBibliografico(ejemplar, isbn),

);
