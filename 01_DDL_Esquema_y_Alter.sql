CREATE DATABASE IF NOT EXISTS pet_glam
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE pet_glam;

SELECT DATABASE();

-- =====================================================
-- TABLA 1: CLIENTES
-- Almacena los datos de los propietarios
-- =====================================================

CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre_completo VARCHAR(120) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    correo VARCHAR(120),
    direccion VARCHAR(200),
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_cliente_telefono UNIQUE (telefono)
) ENGINE=InnoDB;

-- =====================================================
-- TABLA 2: MASCOTAS
-- Cada mascota pertenece a un cliente
-- =====================================================

CREATE TABLE mascotas (
    id_mascota INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    nombre VARCHAR(80) NOT NULL,
    especie VARCHAR(40) NOT NULL DEFAULT 'Perro',
    raza VARCHAR(80) NOT NULL,
    tamano VARCHAR(20) NOT NULL,
    fecha_nacimiento DATE,
    peso DECIMAL(6,2),
    observaciones VARCHAR(250),
    CONSTRAINT fk_mascotas_clientes
        FOREIGN KEY (id_cliente)
        REFERENCES clientes(id_cliente)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT chk_mascota_tamano
        CHECK (tamano IN ('Pequeno','Mediano','Grande')),
    CONSTRAINT chk_mascota_peso
        CHECK (peso IS NULL OR peso > 0)
) ENGINE=InnoDB;

-- =====================================================
-- TABLA 3: SERVICIOS
-- Catalogo de servicios de estetica canina
-- =====================================================

CREATE TABLE servicios (
    id_servicio INT AUTO_INCREMENT PRIMARY KEY,
    nombre_servicio VARCHAR(100) NOT NULL,
    descripcion VARCHAR(250),
    precio DECIMAL(10,2) NOT NULL,
    duracion_minutos INT NOT NULL,
    activo TINYINT(1) NOT NULL DEFAULT 1,
    CONSTRAINT uq_nombre_servicio UNIQUE (nombre_servicio),
    CONSTRAINT chk_precio_servicio CHECK (precio > 0),
    CONSTRAINT chk_duracion CHECK (duracion_minutos > 0)
) ENGINE=InnoDB;

-- =====================================================
-- TABLA 4: CITAS
-- Registra las citas de estetica a domicilio
-- =====================================================

CREATE TABLE citas (
    id_cita INT AUTO_INCREMENT PRIMARY KEY,
    id_mascota INT NOT NULL,
    fecha_cita DATETIME NOT NULL,
    direccion_servicio VARCHAR(200) NOT NULL,
    estilista VARCHAR(100) NOT NULL,
    estatus VARCHAR(20) NOT NULL DEFAULT 'Pendiente',
    observaciones VARCHAR(250),
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_citas_mascotas
        FOREIGN KEY (id_mascota)
        REFERENCES mascotas(id_mascota)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT chk_estatus_cita
        CHECK (estatus IN ('Pendiente','Confirmada','En proceso',
                           'Completada','Cancelada'))
) ENGINE=InnoDB;

-- =====================================================
-- TABLA 5: CITA_SERVICIOS
-- Permite agregar varios servicios a una misma cita
-- =====================================================

CREATE TABLE cita_servicios (
    id_cita_servicio INT AUTO_INCREMENT PRIMARY KEY,
    id_cita INT NOT NULL,
    id_servicio INT NOT NULL,
    precio_aplicado DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_cs_citas
        FOREIGN KEY (id_cita)
        REFERENCES citas(id_cita)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_cs_servicios
        FOREIGN KEY (id_servicio)
        REFERENCES servicios(id_servicio)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT uq_cita_servicio UNIQUE (id_cita, id_servicio),
    CONSTRAINT chk_precio_aplicado CHECK (precio_aplicado > 0)
) ENGINE=InnoDB;

SHOW TABLES;

CREATE TABLE productos (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    clave_producto VARCHAR(25) NOT NULL,
    nombre_producto VARCHAR(120) NOT NULL,
    categoria VARCHAR(60) NOT NULL,
    descripcion VARCHAR(250),
    precio_venta DECIMAL(10,2) NOT NULL,
    stock_actual INT NOT NULL DEFAULT 0,
    stock_minimo INT NOT NULL DEFAULT 1,
    activo TINYINT NOT NULL DEFAULT 1,

    CONSTRAINT uq_clave_producto UNIQUE (clave_producto),
    CONSTRAINT chk_precio_producto CHECK (precio_venta > 0),
    CONSTRAINT chk_stock_producto CHECK (stock_actual >= 0),
    CONSTRAINT chk_stock_minimo CHECK (stock_minimo >= 0),
    CONSTRAINT chk_activo_producto CHECK (activo IN (0,1))
) ENGINE=InnoDB;

-- =====================================================
-- TABLA 7: VENTAS
-- Registra las ventas realizadas
-- =====================================================

CREATE TABLE ventas (
    id_venta INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    fecha_venta TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    metodo_pago VARCHAR(30) NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL DEFAULT 0,
    descuento DECIMAL(10,2) NOT NULL DEFAULT 0,
    iva DECIMAL(10,2) NOT NULL DEFAULT 0,
    total DECIMAL(10,2) NOT NULL DEFAULT 0,
    estado VARCHAR(20) NOT NULL DEFAULT 'Completada',

    CONSTRAINT fk_ventas_clientes
        FOREIGN KEY (id_cliente)
        REFERENCES clientes(id_cliente)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT chk_metodo_pago
        CHECK (metodo_pago IN
        ('Efectivo','Transferencia','Tarjeta')),

    CONSTRAINT chk_estado_venta
        CHECK (estado IN
        ('Completada','Cancelada')),

    CONSTRAINT chk_importes_venta
        CHECK (
            subtotal >= 0 AND
            descuento >= 0 AND
            iva >= 0 AND
            total >= 0
        )
) ENGINE=InnoDB;

-- =====================================================
-- TABLA 8: DETALLE_VENTA
-- Permite vender productos y cobrar servicios
-- =====================================================


USE pet_glam;

CREATE TABLE detalle_venta (
    id_detalle INT AUTO_INCREMENT PRIMARY KEY,
    id_venta INT NOT NULL,
    id_producto INT NULL,
    id_servicio INT NULL,
    descripcion VARCHAR(150) NOT NULL,
    cantidad INT NOT NULL DEFAULT 1,
    precio_unitario DECIMAL(10,2) NOT NULL,
    importe DECIMAL(10,2) NOT NULL,

    CONSTRAINT fk_detalle_ventas
        FOREIGN KEY (id_venta)
        REFERENCES ventas(id_venta)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_detalle_productos
        FOREIGN KEY (id_producto)
        REFERENCES productos(id_producto)
        ON DELETE RESTRICT
        ON UPDATE RESTRICT,

    CONSTRAINT fk_detalle_servicios
        FOREIGN KEY (id_servicio)
        REFERENCES servicios(id_servicio)
        ON DELETE RESTRICT
        ON UPDATE RESTRICT,

    CONSTRAINT chk_cantidad_detalle
        CHECK (cantidad > 0),

    CONSTRAINT chk_precio_detalle
        CHECK (precio_unitario > 0),

    CONSTRAINT chk_importe_detalle
        CHECK (importe > 0),

    CONSTRAINT chk_tipo_detalle
        CHECK (
            (id_producto IS NOT NULL AND id_servicio IS NULL)
            OR
            (id_producto IS NULL AND id_servicio IS NOT NULL)
        )
) ENGINE=InnoDB;


-- =====================================================
-- TABLA 9: BITACORA_AUDITORIA
-- Registra cambios y operaciones importantes
-- =====================================================

CREATE TABLE bitacora_auditoria (
    id_auditoria INT AUTO_INCREMENT PRIMARY KEY,
    tabla_afectada VARCHAR(60) NOT NULL,
    accion VARCHAR(60) NOT NULL,
    descripcion VARCHAR(500) NOT NULL,
    usuario_bd VARCHAR(150) NOT NULL,
    fecha_evento TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;


SHOW TABLES;
