# 🏥 MediSistema – Gestión Hospitalaria

## 📌 Descripción del Proyecto

Este proyecto consiste en el diseño y desarrollo de una base de datos para el sistema **MediSistema**, cuyo objetivo es gestionar la información de un centro de salud.

El sistema permite:

* Registrar médicos y sus especialidades
* Gestionar pacientes
* Registrar consultas médicas
* Realizar consultas SQL para análisis y reportes

---

## 🎯 Objetivo

Diseñar un modelo relacional correctamente normalizado que garantice:

* Integridad de los datos
* Relaciones adecuadas entre entidades
* Soporte para consultas complejas

---

## 🗂️ Estructura del Repositorio

```
medisistema_taller/
├── README.md
└── almacenamiento/
    ├── mysql/
    │   ├── db.sql
    │   ├── insert.sql
    │   └── consultas.sql
    └── diagramas/
        └── diagrama_logico.png
```

---

## 📁 Descripción de Archivos

### 📌 `db.sql`

Contiene la definición de la base de datos (DDL):

* Creación de tablas
* Claves primarias (PK)
* Claves foráneas (FK)
* Relaciones entre entidades

Tablas incluidas:

* `medicos`
* `especialidades`
* `pacientes`
* `consultas`
* `medico_especialidad`

---

### 📌 `insert.sql`

Contiene los datos de prueba (DML):

* Inserción de médicos, pacientes y especialidades
* Relación entre médicos y especialidades
* Registro de consultas médicas

Permite validar el funcionamiento del sistema y ejecutar consultas.

---

### 📌 `consultas.sql`

Incluye la solución de las 20 consultas del taller, organizadas y comentadas:

* Consultas básicas (SELECT, WHERE)
* JOIN entre tablas
* Funciones de agregación (COUNT, AVG)
* Agrupaciones (GROUP BY, HAVING)
* Consultas analíticas

---

### 📌 `diagrama_logico.png`

Diagrama relacional del sistema diseñado en **StarUML**, que representa:

* Entidades
* Atributos
* Relaciones
* Claves primarias y foráneas

---

## 🧠 Modelo de Datos

El sistema está compuesto por las siguientes entidades:

* **Medicos** → Información del personal médico
* **Especialidades** → Catálogo de especialidades
* **Pacientes** → Información de los pacientes
* **Consultas** → Registro de atenciones médicas
* **Medico_Especialidad** → Relación muchos a muchos

---

## 🔗 Relaciones

* Un médico puede tener múltiples especialidades
* Una especialidad puede pertenecer a varios médicos
* Un paciente puede tener múltiples consultas
* Una consulta pertenece a un médico y a un paciente

---

## ⚙️ Tecnologías Utilizadas

* MySQL 8.x
* DBeaver
* StarUML
* GitHub

---

## ▶️ Cómo ejecutar el proyecto

1. Crear la base de datos:

```sql
CREATE DATABASE medisistema;
USE medisistema;
```

2. Ejecutar el archivo:

```sql
db.sql
```

3. Insertar datos:

```sql
insert.sql
```

4. Ejecutar consultas:

```sql
consultas.sql
```

---

## ✅ Requisitos cumplidos

* ✔️ Modelo relacional correcto
* ✔️ Uso de PK y FK
* ✔️ Normalización de datos
* ✔️ Uso de JOIN
* ✔️ Consultas SQL completas
* ✔️ Estructura organizada del repositorio

---

## 👨‍💻 Autor

Proyecto académico desarrollado como preparación para evaluación de bases de datos.

---
