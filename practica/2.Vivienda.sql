create database vivienda;
use vivienda;
/*
MR:
Municipio (id, cantidad-de-habitantes, superficie, nombre)
Inmueble (id, superficie, superficie-edificio, calle, numero, codigo-postal, municipio-id )
Persona (tipo-documento, num-documento, fecha-de-nacimiento,  nombre, apellido, inmueble-id)
Propietario (tipo-documento, num-documento, inmueble-id)
*/
create table municipio
(
	id_municipio int identity(1,1),
	nombre varchar(25),
	cantidad_de_habitantes int,
	superficie decimal(12,2),
	primary key (id_municipio)
);

create table inmueble
(
	id_inmueble int identity(1,1),
	superficie_edificio decimal(12,2),
	calle varchar(50),
	numero int,
	codigo_postal int,
	id_municipio int,
	primary key (id_inmueble),
	foreign key (id_municipio) references municipio(id_municipio)
);

create table persona
(
	tipo_documento varchar(15),
	numero_documento int identity(1,1),
	nombre varchar(50),
	apellido varchar(50),
	fecha_de_nacimiento datetime,
	id_inmueble int,
	constraint PK_persona primary key (tipo_documento, numero_documento),
	foreign key (id_inmueble) references inmueble(id_inmueble)
);

create table propietario
(
	tipo_documento varchar(15),
	numero_documento int not null,
	id_inmueble int not null,
	constraint PK_propietario primary key (tipo_documento, numero_documento, id_inmueble),
	constraint FK_persona foreign key (tipo_documento, numero_documento) references persona(tipo_documento, numero_documento),
	foreign key (id_inmueble) references inmueble(id_inmueble)
);