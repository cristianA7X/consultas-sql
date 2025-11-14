use Escuela

create or alter procedure sp_calcularAulas 
@ubicacion varchar(50),
@conteo int output
as
begin
select @conteo = count(*) from Aula a
where ubicacion = @ubicacion
end

declare @cant_aulas int
exec sp_calcularAulas 'planta baja', @cant_aulas output 
select @cant_aulas as 'Conteo'

/*
1. (Básico) Obtener detalles de un Aula Crear un SP 
llamado sp_obtener_aula_por_numero que reciba un 
parámetro de entrada (@numero de tipo int) y devuelva 
todas las columnas del aula que coincida con ese número.
*/

create or alter procedure sp_obtener_aula_por_numero 
@numero int
as
begin
select * from Aula
where numero = @numero
end

exec sp_obtener_aula_por_numero 101

/*
2. (Básico) Buscar Sillas por Descripción Crear un SP 
llamado sp_buscar_sillas que reciba un parámetro de 
entrada (@patron de tipo varchar(50)) y devuelva 
todas las sillas (codSilla, descripcion, fechaCompra) 
cuya descripción coincida con el patrón (usando LIKE).
*/

create or alter procedure sp_buscar_sillas
@patron varchar(50)
as
select * from silla
where descripcion like '%' + @patron + '%'

exec sp_buscar_sillas 'made'

/*
3. (Básico) Insertar Nueva Aula Crear un SP llamado 
sp_insertar_aula que reciba tres parámetros de entrada 
(@numero, @ubicacion, @maximas_sillas) y realice la 
inserción de una nueva fila en la tabla Aula.
*/

create or alter procedure sp_insertar_aula
@codigo int,
@numero int,
@ubicacion varchar(50),
@capacidad int
as
insert into Aula values
(@codigo, @numero, @ubicacion, @capacidad)

exec sp_insertar_aula 11, 10, 'primer piso', 55

/*
4. (Intermedio) Insertar Silla y devolver ID 
Crear un SP llamado sp_insertar_silla que reciba 
fechaCompra y descripcion. El SP debe insertar la 
nueva silla y devolver el codSilla (el IDENTITY recién 
generado) mediante un parámetro OUTPUT (@nuevoCodSilla).
*/

create or alter procedure sp_insertar_silla
@codigo int,
@fecha date,
@descripcion varchar(50)
as
insert into Silla values
(@codigo, @fecha, @descripcion)



/*
5. (Intermedio) Contar Sillas por Fecha 
Crear un SP llamado sp_contar_sillas_por_fecha que 
reciba una @fechaDesde y una @fechaHasta. Debe devolver 
un parámetro OUTPUT (@conteo) con la cantidad total de 
sillas compradas en ese rango.
*/

create or alter procedure sp_contar_sillas_por_fecha
@fecha_desde date,
@fecha_hasta date,
@conteo int output
as
select @conteo = count(*) from Silla
where fechaCompra between @fecha_desde and @fecha_hasta

declare @total_sillas int
exec sp_contar_sillas_por_fecha '2020-08-21', '2025-08-21', @total_sillas output
select @total_sillas as 'Total de sillas compradas'

/*
6. (Intermedio) Registrar Uso de Silla 
Crear un SP llamado sp_registrar_uso que reciba 
codSilla, codAula y fecha. El SP debe insertar un nuevo 
registro en la tabla Usado_en.
*/

create or alter procedure sp_registrar_uso
@codigo_silla int,
@codigo_aula int,
@fecha_uso date 
as
insert into Usado_en (codSilla, codAula, fecha) 
values (@codigo_silla, @codigo_aula, @fecha_uso)

exec sp_registrar_uso 1, 9, '2018-12-09'

/*
7. (Avanzado) Obtener Reporte de Uso de Silla 
Crear un SP llamado sp_reporte_silla que reciba un 
@codSilla. El SP debe devolver un conjunto de resultados 
(un SELECT) que muestre el numero del aula, la ubicacion 
y la fecha en que esa silla fue utilizada (requiere JOIN).
*/
select * from usado_en
create or alter procedure sp_reporte_silla @codigo_silla int
as
select numero, ubicacion from Usado_en u
join Aula a on u.codAula = a.codAula
where u.codSilla = @codigo_silla

exec sp_reporte_silla 1

/*
8. (Avanzado) Verificar Capacidad de Aula 
Crear un SP llamado sp_verificar_capacidad que reciba un 
@codAula y una @fecha. Debe devolver dos parámetros 
OUTPUT:
@capacidadMaxima (obtenido de Aula.maximas_sillas).
@sillasEnUso (el conteo de sillas en Usado_en para esa 
aula en esa fecha).
*/

create or alter procedure sp_verificar_aula
@codigo_aula int, 
@fecha date,
@capacidad_maxima int output,
@sillas_en_uso int output
as
select @capacidad_maxima = maximas_sillas
from Aula a
where codAula = @codigo_aula

select @sillas_en_uso = count(*) from Usado_en u
where codAula = @codigo_aula and
fecha = @fecha

declare @sillas_usadas int
declare @max_capacidad int
exec sp_verificar_aula 11, '2018-12-09', @max_capacidad output, @sillas_usadas output
select @max_capacidad as 'Capacidad maxima', @sillas_usadas as 'Sillas usadas'

select * from usado_en
/*
9. (Avanzado) Actualizar Ubicación de Aula 
Crear un SP llamado sp_actualizar_ubicacion_aula que 
reciba un @numero de aula y una @nuevaUbicacion. 
El SP debe buscar el codAula correspondiente a ese 
número y ejecutar un UPDATE en la tabla Aula.
*/
select * from aula
create or alter procedure sp_actualizar_ubicacion_aula
@codigo_aula int,
@nueva_ubicacion varchar(50)
as
update Aula
set ubicacion = @nueva_ubicacion
where codAula = @codigo_aula

exec sp_actualizar_ubicacion_aula 1, 'primer piso'
/*
10. (Experto) Reasignar Sillas por Ubicación 
Crear un SP llamado sp_reasignar_sillas que reciba 
@ubicacionOrigen y @ubicacionDestino. El SP debe:
Encontrar la primera aula disponible en @ubicacionDestino.
Encontrar todas las sillas usadas hoy (GETDATE()) en 
la @ubicacionOrigen.
Borrar los registros de Usado_en de origen e insertarlos 
en el aula de destino. (Este ejercicio requiere lógica 
de variables, IF, y múltiples consultas).
*/