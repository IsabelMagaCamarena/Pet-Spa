# 🐾 PET Glam – Sistema de Gestión para Estética Canina a Domicilio

> **Diseño e implementación de una base de datos relacional para la administración de servicios de estética canina a domicilio y venta de productos para mascotas.**

---

## 🐶 ¿En qué consiste este proyecto?

PET Glam es un proyecto de diseño e implementación de una base de datos relacional para una estética canina que ofrece servicios de grooming a domicilio.

Su propósito es organizar y administrar la información relacionada con las operaciones del negocio, facilitando el registro de clientes, mascotas, servicios, citas, productos y ventas.

La base de datos permite centralizar la información y mantener relaciones entre los diferentes registros, facilitando su consulta, administración y seguimiento.

---

## 🎯 Objetivo del proyecto

Diseñar e implementar una base de datos relacional que permita organizar, almacenar y administrar la información operativa de PET Glam, aplicando los conocimientos adquiridos en la materia de bases de datos.

Mediante este proyecto se busca:

- 🗄️ Diseñar e implementar un esquema de base de datos relacional.
- 📋 Crear tablas con sus respectivas claves primarias y foráneas.
- 🔗 Establecer relaciones entre las diferentes entidades.
- 🔐 Implementar restricciones para mantener la integridad de los datos.
- 💻 Manipular información mediante sentencias SQL.
- 📊 Realizar consultas para obtener información y generar reportes.
- 🧾 Administrar registros de servicios, citas, productos y ventas.

---

## ✨ Módulos de la base de datos

La base de datos contempla los siguientes módulos:

🐕 **Clientes y mascotas**

Registro de los propietarios y sus mascotas, incluyendo información de contacto, raza, tamaño, peso y características relevantes.

✂️ **Servicios**

Catálogo de servicios de estética canina, con descripción, precio, duración y disponibilidad.

📅 **Citas**

Administración de citas programadas, incluyendo fecha, horario, dirección del servicio, estilista asignado y estado de la cita.

🧴 **Productos e inventario**

Registro de productos para mascotas, categorías, precios de venta y existencias disponibles.

💰 **Ventas**

Registro de las operaciones de venta, métodos de pago, subtotales, descuentos, IVA y totales.

🧾 **Detalle de ventas**

Registro de los productos o servicios asociados a cada venta, incluyendo cantidades, precios e importes.

---

## 🛠️ Tecnologías y herramientas utilizadas

| Tecnología | Uso |
|---|---|
| MySQL | Sistema gestor de base de datos |
| SQL | Lenguaje para crear, modificar y consultar datos |
| MySQL Workbench | Administración y ejecución de scripts SQL |
| GitHub | Control de versiones y alojamiento del repositorio |

---

## 📚 Desarrollo del proyecto por unidades

### Unidad 1 – Diseño y creación del esquema (DDL)

- Creación de la base de datos `pet_glam`.
- Definición de nueve tablas.
- Configuración de claves primarias y foráneas.
- Definición de tipos de datos y restricciones.
- Implementación del motor de almacenamiento InnoDB.
- Modificación de estructuras mediante ALTER TABLE.

### Unidad 2 – Manipulación de datos y consultas (DML)

- Inserción de datos de prueba mediante INSERT.
- Validación de registros mediante SELECT.
- Consultas de relación entre tablas utilizando INNER JOIN.
- Uso de funciones de agregación COUNT, SUM y AVG.
- Agrupación de información mediante GROUP BY.
- Ordenamiento de resultados mediante ORDER BY.
- Filtrado de grupos mediante HAVING.
- Análisis de ventas, métodos de pago y gastos por cliente.

### Unidades posteriores

El proyecto continuará desarrollándose mediante las siguientes etapas:

- Administración de usuarios, roles y privilegios.
- Control de transacciones y niveles de aislamiento.
- Implementación de funciones, procedimientos almacenados y triggers.
- Conectividad con una aplicación huésped.

---

## 👩‍💻 Información del estudiante

**Nombre:** María Isabel Magaña Camarena

**Proyecto:** PET Glam – Sistema de Gestión para Estética Canina a Domicilio

**Carrera:** Ingeniería en Sistemas Computacionales

**Institución:** Instituto Tecnológico de Ensenada

**Lenguaje:** SQL

**Gestor de base de datos:** MySQL

**Plataforma de repositorio:** GitHub

---

## 📂 Contenido del repositorio

```text
📁 Pet-Spa
│
├── 📄 README.md
│   └── Documentación y descripción del proyecto
│
├── 📄 01_DDL_Esquema_y_Alter.sql
│   └── Creación y modificación de la estructura de la base de datos
│
├── 📄 02_DML_Datos_y_Consultas.sql
│   └── Inserción, manipulación y consultas de datos
│
└── 📄 Proyecto Final Integrador Avance 1.pdf
    └── Reporte de Avance 1 con el desarrollo y las capturas del proyecto
```
---

## 📌 Estado actual del proyecto

**Unidades 1 y 2: Desarrollo documentado.**

Se cuenta con la estructura inicial de la base de datos, la inserción de datos de prueba y consultas para verificar y analizar la información.

El desarrollo continuará con las siguientes unidades hasta completar los requerimientos del proyecto integrador.

---

*PET Glam – Sistema de gestión para estética canina a domicilio y venta de productos para mascotas.*
