create database ESI;
use ESI;
--Estudiante (PK:id_estudiante, edad, genero, curso)
create table Estudiante
(
	id_estudiante int identity(1,1),
	edad int,
	genero varchar(50), --'Masculino', 'Femenino', 'No binario', 'Prefiero no decirlo', 'Otro' 
	curso varchar(10)
	primary key(id_estudiante)
);
drop table Estudiante;

--Encuesta (PK:id_encuesta, resp_respeto, resp_diversidad, resp_info, FK:id_estudiante)
create table Encuesta
(
	id_encuesta int identity(1,1),
	id_estudiante int not null,
	resp_respeto varchar(100), --Te sentís respetado en la escuela?
	resp_diversidad varchar(100), --La escuela respeta la diversidad?
	resp_info varchar(100), --Recibiste info sobre la salud sexual y vínculos
	foreign key (id_estudiante) references Estudiante(id_estudiante)
);

insert into Estudiante values
(15, 'Masculino', '3A'),
(16, 'Femenino', '3A' ),
(15, 'No binario', '3B' ),
(17, 'Prefiere no decir', '4A' ),
(16, 'Femenino', '4B' );

insert into Encuesta values
(1,'Sí','Sí','Sí'),
(2,'A veces','Sí','No'),
(3,'Sí','No','Sí'),
(4,'No','No','No'),
(5,'Sí','Sí','Sí');


select genero, count(id_estudiante) as cant_generos 
from Estudiante
group by genero;

SELECT genero, COUNT(*) AS cantidad_informados
FROM Estudiante
JOIN Encuesta ON estudiante.id_estudiante = encuesta.id_estudiante
WHERE resp_info = 'Sí'
GROUP BY genero;

SELECT curso, COUNT(*) AS cantidad_no_respetados
FROM Estudiante
JOIN Encuesta  ON estudiante.id_estudiante = Encuesta.id_estudiante
WHERE resp_respeto = 'No'
GROUP BY curso;