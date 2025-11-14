use Escuela
/*
1. (Básico) Auditar Nuevas Aulas 
Crear un trigger AFTER INSERT en la tabla Aula. 
Cada vez que se inserte un aula nueva, el trigger
debe guardar en Auditoria_Aulas la acción ('INSERT'), 
el codAula, numero, ubicacion (de la tabla inserted) y 
la fecha actual (GETDATE()).
*/
create or alter trigger tr_auditoria_aulas_inserted
on Aula after insert
as
begin
insert into Auditoria_Aulas 
(accion, codAuditoria, numero, ubicacion, maximas_sillas, fechaAuditoria)
select 'INSERTED', codAula, numero, ubicacion, maximas_sillas, getdate()
from inserted
end

exec sp_insertar_aula 12, 24, 'primer piso', 39
select * from auditoria_aulas
select * from aula

/*
2. (Básico) Auditar Borrado de Aulas 
Crear un trigger AFTER DELETE en la tabla Aula. Cada vez 
que se borre un aula, debe insertar en Auditoria_Aulas 
la acción ('DELETE'), y los datos (codAula, numero, 
ubicacion) de la tabla deleted.
*/
create or alter trigger tr_auditoria_aulas_deleted
on Aula after delete
as
begin
insert into Auditoria_Aulas 
(accion, codAuditoria, numero, ubicacion, maximas_sillas, fechaAuditoria)
select 'DELETED', codAula, numero, ubicacion, maximas_sillas, getdate()
from deleted
end

delete from Aula
where codAula = 12
select * from aula

select * from auditoria_aulas
/*
3. (Intermedio) Impedir Borrado de Aulas con Sillas 
Crear un trigger AFTER DELETE en la tabla Aula. 
El trigger debe verificar si el codAula (de la tabla 
deleted) todavía existe en la tabla Usado_en. 
Si existe, debe mostrar un error (RAISERROR) y 
revertir la transacción (ROLLBACK).
*/

/*
4. (Intermedio) Auditar Cambios de Ubicación 
Crear un trigger AFTER UPDATE en la tabla Aula. 
El trigger debe comprobar si la ubicacion ha cambiado 
(comparando inserted.ubicacion y deleted.ubicacion). 
Si cambió, debe insertar un registro en Auditoria_Aulas 
con la acción ('UPDATE') y los datos relevantes.
*/

/*
5. (Intermedio) Convertir Descripción a Mayúsculas 
Crear un trigger INSTEAD OF INSERT en la tabla Silla. 
En lugar de insertar la fila directamente, el trigger 
debe tomar los datos de inserted, modificar la 
descripcion convirtiéndola a mayúsculas (UPPER()), 
y luego realizar el INSERT real.
*/

/*
6. (Avanzado) Impedir Capacidades Negativas 
Crear un trigger AFTER INSERT, UPDATE en la tabla Aula. 
El trigger debe verificar si la maximas_sillas 
(en inserted) es menor que 1. Si lo es, debe fallar 
(RAISERROR y ROLLBACK).
*/
/*
7. (Avanzado) Borrado en Cascada (Manual) 
Crear un trigger AFTER DELETE en la tabla Silla. 
Cuando se borre una silla, el trigger debe eliminar 
automáticamente todos los registros asociados a esa 
codSilla (de deleted) en la tabla Usado_en.
*/
/*
8. (Avanzado) "Borrado Lógico" de Sillas
Preparación: Añadir una columna a Silla: ALTER TABLE 
Silla ADD activa bit DEFAULT 1;
Ejercicio: Crear un trigger INSTEAD OF DELETE en la 
tabla Silla. En lugar de borrar la fila, el trigger debe 
ejecutar un UPDATE en Silla, estableciendo activa = 0 
para el codSilla (obtenido de deleted).
*/

/*
9. (Experto) Control de Capacidad en Usado_en 
Crear un trigger AFTER INSERT en la tabla Usado_en. 
El trigger debe:
• Obtener el codAula, fecha y maximas_sillas 
  (de inserted y Aula).
• Contar cuántas sillas (COUNT) ya están en Usado_en 
  para ese codAula en esa fecha.
• Si el nuevo conteo supera maximas_sillas, debe revertir 
  la inserción (ROLLBACK).

10. (Experto) Impedir Asignación de Sillas "Inactivas" 
(Asumiendo que se completó el ejercicio 8). 
Crear un trigger AFTER INSERT en Usado_en. 
El trigger debe verificar si la codSilla (de inserted) 
tiene la columna activa = 0 en la tabla Silla. 
Si la silla está inactiva, debe revertir (ROLLBACK) 
el registro de uso.
*/