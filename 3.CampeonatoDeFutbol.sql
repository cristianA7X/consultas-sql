create database campeonatoDeFutbol;
use campeonatoDeFutbol;

create table Equipo
(
	id_equipo int identity(1,1),
	nombre varchar(50),
	goles int
	primary key (id_equipo)
);

create table Partido
(
	id_partido int identity(1,1),
	fecha date,
	hora time,
	primary key (id_partido)
);

create table Juega
(
	id_equipo int not null,
	id_partido int not null,
	localia varchar(10)
	constraint PK_juega primary key (id_equipo, id_partido),
	foreign key (id_equipo) references equipo(id_equipo),
	foreign key (id_partido) references partido(id_partido)
);
