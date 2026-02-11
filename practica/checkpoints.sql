use GestionCocheras

--• RECUPERATORIO CHECKPOINT 1:

/*
2) Realice el script necesario para modificar los KM de los autos siendo este a 0. Elimine todos los
registros de Estacionado cuando su fecha sea menor al año 2020.
*/
update Auto
set KM = 0

delete from Auto
where fechaCompra < '2020-01-01'

/*
3) Escriba una consulta en sql para determinar los garage que tienen capacidad entre 100 y 149
autos.
*/
select * from Garage
where capacidad_max between 100 and 149

/*
4) Determine los autos que fueron comprada en los últimos 2 años y cuya descripción contiene la
palabra 4x4
*/
select * from Auto
where fechaCompra between '2023-01-01' and getdate() and
descripcion = '4x4'

/*
5) Determine los autos que fueron estacionados durante el periodo ‘2025-01-01’ y ‘2025-05-25’ en
los garage de ‘Laferrere’.
*/

select e.patente, a.descripcion from Estacionado e
join Auto a on e.patente = a.patente
join Garage g on e.codigo = g.codigo
where fechaDesde between '2025-01-01' and '2025-05-25' and
g.localidad like '%Laferrere%'


--• RECUPERATORIO CHECKPOINT 2: 

/*
1) Hallar los garages que fueron estacionados en la fecha ‘2025-10-26’ y cuya capacidad máxima de
autos sea igual a la del garage 100.
*/
select g.* from Garage g
join Estacionado e on g.codigo = e.codigo
where '2025-10-26' between e.fechaDesde and e.fechaHasta and 
capacidad_max = 
				(
					select capacidad_max from Garage 
					where codigo = 100
				)

/*
2) Determine todos los autos que nunca fueron estacionados.
*/

select a.* from Auto a
left join Estacionado e on a.patente = e.patente
where e.patente is null

/*
3) Determine cuantos autos hay por garage para la fecha ‘2025-10-25’
*/
select g.localidad, count(patente) as 'Cantidad de autos' from Estacionado e
join Garage g on e.codigo = g.codigo
where '2025-10-25' between e.fechaDesde and e.fechaHasta
group by e.codigo, g.localidad

/*
4) Determine aquellos garage de ‘San Justo’ que han tenido más de 150 autos 4x4.
*/
select g.codigo from Estacionado e
join Auto a on e.patente = a.patente
join Garage g on e.codigo = g.codigo
where g.localidad like '%San Justo%' and a.descripcion like '%4x4%'
group by g.codigo
having count(e.patente) > 150

/*
5) Determine la cantidad de autos distintos que ha tenido cada garage , en caso de no tener
ninguna deberá mostrar 0.
*/
select count(distinct e.patente) as 'Cantidad de autos por garage' from Estacionado e
right join Garage g on e.codigo = g.codigo
group by g.codigo


--• RECUPERATORIO CHECKPOINT 3: 

/*
1) Cree un SP que muestre los garage que fueron usados en la fecha enviada por parámetro y cuya
máxima cantidad de autos sea igual a la del garage enviado por parámetro.
*/
create or alter procedure sp_mostrarGarages 
@fechaIngreso date, @codGarage int
as
declare @capacidadComparar int;
select @capacidadComparar =capacidad_max from Garage
where codigo = @codGarage
select g.* from Garage g
join Estacionado e on g.codigo = e.codigo
where @fechaIngreso between fechaDesde and fechaHasta 
and 
g.capacidad_max = @capacidadComparar

exec sp_mostrarGarages '2025-08-21', 10

/*
2) Realice un sp que inserte autos, pero si existe que 
actualice sus datos
*/
create or alter procedure sp_crear_o_actualizar_auto
@patente varchar(10),
@fechaCompra date,
@descripcion varchar(50),
@KM int
as
if exists (select patente from Auto where patente = @patente)
begin
	update Auto
set
fechaCompra = @fechaCompra,
descripcion = @descripcion,
KM = @km,
fecha_eliminacion = null
where patente = @patente
end
else
begin 
	insert into Auto values
	(@patente,@fechaCompra,@descripcion, @KM, null)
end

/*
3) Cree un sp que determine cuantos autos hay por garage 
para un rango de fecha enviado por parámetro.
*/
create or alter procedure sp_autosPorGarage
@fechaDesde date, @fechaHasta date
as 
begin
	select g.codigo, count(distinct a.patente) as 'Cantidad de autos' from Estacionado e
	join Auto a on e.patente = a.patente
	join Garage g on e.codigo = g.codigo
	where e.fechaDesde between @fechaDesde and @fechaHasta
	group by g.codigo
end