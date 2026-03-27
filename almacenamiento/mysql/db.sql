
CREATE database MediSistema;
use MediSistema;
CREATE TABLE if not EXISTS medicos (
	id_medico int auto_increment primary key,
	nombre varchar(100) not null,
	apellido varchar(100) not null,
	anios_experiencia int not NULL 
);

CREATE TABLE if not EXISTS especialidades (
	id_especialidad int auto_increment primary key,
	nombre varchar(100) not null
);

CREATE TABLE if not EXISTS pacientes (
	id_paciente int auto_increment primary key,
	nombre varchar(100) not null,
	apellido varchar(100) not null,
	numero_documento varchar(20) not NULL UNIQUE,
	fecha_nacimiento date not NULL
);

create table if not exists consultas (
	id_consulta int auto_increment primary key,
	id_paciente int not null,
	id_medico int not null,
	fecha_consulta date not null,
	motivo_consulta varchar(255) not null,
	diagnostico text,
	estado enum('Pendiente', 'Completada', 'Cancelada') not null,
	FOREIGN key (id_paciente) references pacientes(id_paciente),
	FOREIGN key (id_medico) references medicos(id_medico)
);

create table if not exists medico_especialidad (
	id_medico int not null,
	id_especialidad int not null,
	primary key (id_medico, id_especialidad),
	FOREIGN key (id_medico) references medicos(id_medico),
	FOREIGN key (id_especialidad) references especialidades(id_especialidad)
);