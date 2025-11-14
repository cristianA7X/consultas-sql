use Escuela
/*
1. Hallar la descripción y la fecha de compra de la 
silla cuyo código (codSilla) es exactamente 7.
*/

select descripcion as 'Descripción', 
fechaCompra as 'Fecha de compra' 
from Silla
where codSilla = 7

/*
2. Listar el número y la ubicación de las aulas que estén 
en el 'primer piso' y que tengan una capacidad 
(maximas_sillas) superior a 40.
*/

select codAula, ubicacion from Aula a
where
ubicacion = 'primer piso' or 
ubicacion = 'planta baja' and
maximas_sillas > 40

/*
3. Hallar el código y la descripción de 
todas las sillas que contengan la palabra 'azul' 
en su descripción.
*/

select codSilla, descripcion from silla
where descripcion like '%azul%'

/*
4. Listar la descripción de las sillas compradas durante 
el mes de febrero de 2022 (entre '2022-02-01' y 
'2022-02-28'), ordenadas por fecha de compra 
(de la más nueva a la más vieja).
*/

select descripcion, fechaCompra from Silla s
where fechaCompra between '2022-02-01' and '2022-02-28'
order by fechaCompra desc

/*
5. Hallar la cantidad total de aulas que hay en 
la 'planta baja'.
*/

select count(*) as 'Cantidad de aulas en planta baja'
from Aula a
where ubicacion = 'planta baja'

/*
6. Mostrar la cantidad de aulas que hay por cada 
ubicacion distinta.
*/

select distinct ubicacion from Aula a

/*
7. Listar la capacidad máxima (maximas_sillas) y 
la capacidad promedio (avg(maximas_sillas)) por 
cada ubicacion.
*/

select 
max(maximas_sillas) as 'Capacidad máxima',
avg(maximas_sillas) as 'Promedio de capacidad' 
from Aula

/*
8. Hallar los nombres de las ubicaciones que tengan 
más de 2 aulas registradas.
*/

select ubicacion from Aula
group by ubicacion
having count(*) > 2

/*
9. Listar la descripción de la silla y el número del 
aula donde fueron usadas el día '2023-09-01'
*/

select descripcion, codAula from Silla s
inner join Usado_en u on s.codSilla = u.codSilla
where fecha = '2023-09-01'

/*
10. Hallar la descripción de todas las sillas que nunca 
han sido asignadas a un aula (es decir, que no tienen 
registro en la tabla Usado_en).
*/

select descripcion from Silla s
left join Usado_en u on s.codSilla = u.codSilla
where codAula is null

/*
11. Hallar las descripciones de las sillas que se han 
usado en algún aula de 'planta baja'.
*/

select descripcion  from Silla
where codSilla in
				(
					select codSilla from Usado_en u
					join Aula a on u.codAula = a.codAula
					where ubicacion = 'planta baja'
				)

/*
12. Hallar el número y ubicación del aula (o aulas) con 
la mayor capacidad (maximas_sillas) de todas.
*/

select * from Aula
where maximas_sillas = 
		(select max(maximas_sillas) from Aula)

/*
13. Hallar los números de las aulas que han utilizado 
más de 2 sillas diferentes en total.
*/

select numero from Aula a
join Usado_en u on a.codAula = u.codAula
group by a.codAula, a.numero
having count( distinct u.codSilla) > 2

/*
14. Listar las aulas (número y capacidad) cuya capacidad 
(maximas_sillas) sea mayor que la de todas las aulas de 
'planta baja'.
*/

select numero as 'Numero',
maximas_sillas as 'Capacidad de sillas' 
from Aula a
where maximas_sillas = 
					(
						select max(maximas_sillas) from Aula a
					)

/*
15. Hallar la descripción de la silla (o sillas) que se ha 
usado en todas las aulas ubicadas en el 'primer piso'.
*/

select s.descripcion, 
count(distinct a.codAula) as 'Cantidad de aulas en las que se usó'
from Usado_en u
join Aula a on u.codAula = a.codAula
join Silla s on u.codSilla = s.codSilla
where ubicacion = 'planta baja'
group by s.descripcion
having count (distinct a.codAula) =
									(
										select count(numero) as 
										'Cantidad de aulas en planta baja' 
										from Aula a
										where ubicacion = 'planta baja'
									)



