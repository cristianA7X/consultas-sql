create database academia;
use academia;

create table instructor
(
	legajo int identity(1,1) primary key,
	apellido varchar(50),
	nombre varchar(50),
);

 create table TelefonoInstructor
 (
	legajo int identity(1,1),
	telefono varchar(100),
	constraint PK_telefonoInstructor primary key (legajo, telefono),
	foreign key (legajo) references instructor(legajo)
 );

CREATE TABLE curso
(
    codigo int identity(1,1) primary key,
	nombre varchar(25),
	cuota decimal(9,2),
	instructorLegajo int,
	foreign key (instructorLegajo) references instructor(legajo)
);

create table alumnos
(
	id int identity(1,1) primary key,
	nombre varchar(25),
	apellido varchar(25),
	telefono int
);

exec sp_rename 'alumnos', 'alumno';
alter table alumno drop column telefono;

create table telefonoAlumno
(
	id_alumno int identity(1,19),
	numero varchar(100),
	constraint PK_telefonoAlumno primary key (id_alumno, numero),
	foreign key (id_alumno) references alumno(id)
);

create table es_tomado
(
	codigo_alumno int not null,
	codigo_curso int not null,
	constraint pk_es_tomado primary key (codigo_alumno, codigo_curso),
	constraint fk_es_tomado_curso foreign key (codigo_curso) references curso(codigo),
	constraint fk_es_tomado_alumno foreign key (codigo_alumno) references alumnos(id)
);

insert into alumno values 
('Cristian', 'Lopez'), 
('Juancho', 'Tacortta'), 
('Monica', 'Galindo'),
('Alma Marcela', 'Gozo'),
('Ana Liza', 'Melchotto')
;

select * from alumno
order by nombre asc;

select * from alumno
where apellido like 'L%';

select count(*) as [Cantidad de alumnos] from alumno;

insert into instructor  values
('Jalil', 'Hernan'),
('Noguera',' Emiliano'),
('Mojsa','Juan'),
('Gonzales','Ivan'),
('Cardozo','Lucas'),
('Vigiani','Guido'),
('Patri','Monica'),
('Del Castillo','Ines'),
('Mejuto','Ivana')
;

select * from instructor
order by apellido asc;

delete from instructor
where legajo = 9;

insert into instructor values
('Mejuto','Ivana')

update instructor
set nombre = 'Carla', apellido = 'Colina'
where legajo = 9;

--La funcion 'identity' puede traer problemas debido a que se borra toda la informacion menos el valor auto incrementado


