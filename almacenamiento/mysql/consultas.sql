use MediSistema;

-- 1. Listar todos los médicos junto con sus especialidades.
SELECT m.nombre, m.apellido, e.nombre AS especialidad
FROM medicos m
INNER JOIN medico_especialidad me
    ON m.id_medico = me.id_medico
INNER JOIN especialidades e
    ON me.id_especialidad = e.id_especialidad;

-- 2. Buscar médicos con la especialidad de Pediatría
SELECT m.nombre, m.apellido
FROM medicos m
INNER JOIN medico_especialidad me
    ON m.id_medico = me.id_medico
INNER JOIN especialidades e
    ON me.id_especialidad = e.id_especialidad
WHERE e.nombre = 'Pediatría';

-- 3. Contar el total de médicos registrados en la institución
SELECT count(*)
from medicos;

-- 4. Obtener los médicos que tienen más de 15 años de experiencia profesional
SELECT nombre, apellido
FROM medicos
where anios_experiencia > 15;

-- 5. Listar las especialidades únicas que ofrece el centro médico
SELECT distinct nombre
from especialidades;

-- 6. Mostrar todos los pacientes registrados en orden alfabético por apellido
SELECT nombre, apellido
from pacientes
order by apellido asc;

-- 7. Buscar la información de un paciente mediante su número de documento
SELECT *
from pacientes
where numero_documento = '1001';

-- 8. Listar las consultas programadas para el día de hoy
select *
from consultas
where fecha_consulta = curdate();

-- 9. Contar cuántas citas han sido marcadas como "Completadas"
select count(*) as 'total completadas'
from consultas
where estado = 'Completada';

-- 10. Obtener el historial completo de citas de un paciente específico
SELECT 
    c.fecha_consulta,
    c.motivo_consulta,
    c.diagnostico,
    c.estado
FROM consultas c
INNER JOIN pacientes p
    ON c.id_paciente = p.id_paciente
WHERE p.numero_documento = '1001';