use MediSistema;

INSERT INTO medicos (nombre, apellido, anios_experiencia) VALUES
('Ana', 'Gomez', 18),
('Carlos', 'Ramirez', 12),
('Luisa', 'Martinez', 20);

INSERT INTO especialidades (nombre) VALUES
('Pediatría'),
('Cardiología'),
('Dermatología');

INSERT INTO pacientes (nombre, apellido, numero_documento, fecha_nacimiento) VALUES
('Maria', 'Lopez', '1001', '1970-05-10'),
('Juan', 'Perez', '1002', '1995-09-21'),
('Sofia', 'Torres', '1003', '1968-01-15');

INSERT INTO medico_especialidad (id_medico, id_especialidad) VALUES
(1,1),
(1,2),
(2,3),
(3,1);

INSERT INTO consultas (
    id_paciente,
    id_medico,
    fecha_consulta,
    motivo_consulta,
    diagnostico,
    estado
) VALUES
(1, 1, '2025-01-10', 'Dolor de cabeza', 'Migraña', 'Completada'),
(2, 2, '2025-02-15', 'Problemas de piel', 'Dermatitis', 'Completada'),
(3, 1, '2025-03-01', 'Control pediátrico', 'Saludable', 'Completada'),
(1, 3, '2025-03-20', 'Chequeo general', 'Buen estado', 'Cancelada'),
(2, 1, '2025-03-25', 'Fiebre', 'Infección leve', 'Pendiente'),
(3, 2, '2025-03-26', 'Dolor en el pecho', 'Evaluación cardiaca', 'Completada');

INSERT INTO consultas (
    id_paciente,
    id_medico,
    fecha_consulta,
    motivo_consulta,
    diagnostico,
    estado
) VALUES
(1, 1, CURDATE(), 'Prueba hoy', 'Test', 'Pendiente');