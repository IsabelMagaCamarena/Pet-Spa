USE pet_glam;

-- ============================================
-- PROYECTO INTEGRADOR PET GLAM
-- UNIDAD 2: DML, DATOS Y CONSULTAS
-- ============================================

SELECT DATABASE();

-- ============================================
-- INSERTAR 15 CLIENTES
-- ============================================

INSERT INTO clientes
(nombre_completo, telefono, correo, direccion)
VALUES
('Laura Martinez', '6461000001', 'laura@gmail.com', 'Zona Centro'),
('Carlos Ramirez', '6461000002', 'carlos@gmail.com', 'Valle Dorado'),
('Ana Lopez', '6461000003', 'ana@gmail.com', 'Playa Ensenada'),
('Roberto Sanchez', '6461000004', 'roberto@gmail.com', 'Chapultepec'),
('Maria Gonzalez', '6461000005', 'maria@gmail.com', 'Punta Banda'),
('Daniel Torres', '6461000006', 'daniel@gmail.com', 'Maneadero'),
('Sofia Hernandez', '6461000007', 'sofia@gmail.com', 'Zona Norte'),
('Miguel Flores', '6461000008', 'miguel@gmail.com', 'Valle Dorado'),
('Fernanda Castro', '6461000009', 'fernanda@gmail.com', 'Centro'),
('Jorge Morales', '6461000010', 'jorge@gmail.com', 'Reforma'),
('Patricia Ruiz', '6461000011', 'patricia@gmail.com', 'Chapultepec'),
('Andres Vega', '6461000012', 'andres@gmail.com', 'Punta Banda'),
('Gabriela Diaz', '6461000013', 'gabriela@gmail.com', 'Maneadero'),
('Eduardo Cruz', '6461000014', 'eduardo@gmail.com', 'Zona Centro'),
('Valeria Ortiz', '6461000015', 'valeria@gmail.com', 'Valle Dorado');

-- Verificar registros
SELECT * FROM clientes;

-- ============================================
-- INSERTAR 15 MASCOTAS
-- ============================================

INSERT INTO mascotas
(id_cliente, nombre, especie, raza, tamano,
 fecha_nacimiento, peso, observaciones)
VALUES
(1, 'Max', 'Perro', 'Golden Retriever', 'Grande', '2021-03-15', 28.50, 'Pelaje largo'),
(2, 'Luna', 'Perro', 'Poodle', 'Pequeno', '2022-06-10', 5.20, 'Requiere cepillado'),
(3, 'Milo', 'Gato', 'Persa', 'Mediano', '2020-09-20', 4.80, 'Pelo abundante'),
(4, 'Rocky', 'Perro', 'Pastor Aleman', 'Grande', '2019-05-12', 32.00, 'Baño regular'),
(5, 'Coco', 'Perro', 'Chihuahua', 'Pequeno', '2023-01-08', 2.50, 'Piel sensible'),
(6, 'Bella', 'Perro', 'Labrador', 'Grande', '2021-11-18', 27.00, 'Pelaje corto'),
(7, 'Toby', 'Perro', 'Pug', 'Mediano', '2022-02-14', 8.00, 'Requiere limpieza de pliegues'),
(8, 'Nala', 'Gato', 'Siames', 'Pequeno', '2023-04-22', 3.50, 'Gata tranquila'),
(9, 'Bruno', 'Perro', 'Bulldog', 'Mediano', '2020-07-30', 18.00, 'Piel sensible'),
(10, 'Maya', 'Perro', 'Schnauzer', 'Mediano', '2021-08-11', 9.50, 'Corte frecuente'),
(11, 'Lola', 'Perro', 'Yorkshire', 'Pequeno', '2022-12-05', 3.00, 'Pelo largo'),
(12, 'Simba', 'Gato', 'Persa', 'Mediano', '2021-10-19', 5.00, 'Cepillado frecuente'),
(13, 'Duke', 'Perro', 'Husky', 'Grande', '2020-01-25', 25.00, 'Muda abundante'),
(14, 'Kira', 'Perro', 'Pomerania', 'Pequeno', '2023-05-17', 3.20, 'Pelaje abundante'),
(15, 'Thor', 'Perro', 'Rottweiler', 'Grande', '2019-12-09', 40.00, 'Baño y cepillado');

-- Verificar registros
SELECT * FROM mascotas;

-- ============================================
-- INSERTAR SERVICIOS DE PET GLAM
-- ============================================

INSERT INTO servicios
(nombre_servicio, descripcion, precio, duracion_minutos, activo)
VALUES
('Baño básico', 'Baño con shampoo para uso regular', 250.00, 45, 1),
('Baño medicado', 'Baño con shampoo especializado', 350.00, 60, 1),
('Baño hipoalergénico', 'Baño para piel sensible', 320.00, 60, 1),
('Corte de pelo', 'Corte de acuerdo con la raza', 300.00, 60, 1),
('Corte de uñas', 'Recorte de uñas', 100.00, 15, 1),
('Limpieza de oídos', 'Limpieza con spray ótico', 100.00, 15, 1),
('Cepillado', 'Cepillado de pelaje', 120.00, 20, 1),
('Acondicionador', 'Aplicación de acondicionador', 80.00, 10, 1),
('Tratamiento antipulgas', 'Aplicación de spray repelente', 120.00, 15, 1),
('Perfume', 'Aplicación de perfume para mascotas', 50.00, 5, 1),
('Adorno', 'Colocación de accesorio decorativo', 40.00, 5, 1),
('Deslanado', 'Retiro de pelo muerto', 250.00, 45, 1),
('Baño para piel grasa', 'Baño especializado para piel grasa', 350.00, 60, 1),
('Baño para caspa', 'Tratamiento cosmético para caspa', 350.00, 60, 1),
('Cepillado profundo', 'Desenredado y cepillado especializado', 200.00, 40, 1);

SELECT * FROM servicios;

-- ============================================
-- INSERTAR 15 CITAS DE PET GLAM
-- ============================================

INSERT INTO citas
(id_mascota, fecha_cita, direccion_servicio,
 estilista, estatus, observaciones)
VALUES
(1, '2026-12-03 09:00:00', 'Zona Centro', 'Ana', 'Confirmada', 'Baño completo'),
(2, '2026-12-03 10:30:00', 'Valle Dorado', 'Luis', 'Confirmada', 'Baño y corte'),
(3, '2026-12-03 12:00:00', 'Playa Ensenada', 'Ana', 'Pendiente', 'Cepillado'),
(4, '2026-12-04 09:00:00', 'Chapultepec', 'Luis', 'Confirmada', 'Baño medicado'),
(5, '2026-12-04 10:30:00', 'Punta Banda', 'Ana', 'Pendiente', 'Baño hipoalergénico'),
(6, '2026-12-04 12:00:00', 'Maneadero', 'Luis', 'Confirmada', 'Baño y cepillado'),
(7, '2026-12-05 09:00:00', 'Zona Norte', 'Ana', 'Confirmada', 'Baño básico'),
(8, '2026-12-05 10:30:00', 'Valle Dorado', 'Luis', 'Cancelada', 'Cliente canceló'),
(9, '2026-12-05 12:00:00', 'Zona Centro', 'Ana', 'Pendiente', 'Baño y limpieza de oídos'),
(10, '2026-12-06 09:00:00', 'Reforma', 'Luis', 'Confirmada', 'Corte de pelo'),
(11, '2026-12-06 10:30:00', 'Chapultepec', 'Ana', 'Pendiente', 'Baño y corte'),
(12, '2026-12-06 12:00:00', 'Maneadero', 'Luis', 'Confirmada', 'Cepillado profundo'),
(13, '2026-12-07 09:00:00', 'Punta Banda', 'Ana', 'Confirmada', 'Deslanado'),
(14, '2026-12-07 10:30:00', 'Zona Norte', 'Luis', 'Pendiente', 'Baño y perfume'),
(15, '2026-12-07 12:00:00', 'Zona Centro', 'Ana', 'Confirmada', 'Baño completo');

SELECT * FROM citas;

INSERT INTO cita_servicios
(id_cita, id_servicio, precio_aplicado)
VALUES
(1, 1, 250.00),
(1, 5, 100.00),
(2, 1, 250.00),
(2, 4, 300.00),
(3, 7, 120.00),
(4, 2, 350.00),
(5, 3, 320.00),
(6, 1, 250.00),
(6, 7, 120.00),
(7, 1, 250.00),
(8, 1, 250.00),
(9, 1, 250.00),
(9, 6, 100.00),
(10, 4, 300.00),
(11, 3, 320.00);

SELECT * FROM cita_servicios;

-- ============================================
-- INSERTAR 15 PRODUCTOS DE PET GLAM
-- ============================================

INSERT INTO productos
(clave_producto, nombre_producto, categoria,
 descripcion, precio_venta, stock_actual,
 stock_minimo, activo)
VALUES
('PG001', 'Shampoo neutro', 'Higiene', 'Shampoo para baño regular', 180.00, 20, 5, 1),
('PG002', 'Shampoo medicado', 'Higiene', 'Shampoo especializado', 250.00, 15, 5, 1),
('PG003', 'Shampoo hipoalergenico', 'Higiene', 'Para piel sensible', 230.00, 12, 4, 1),
('PG004', 'Acondicionador', 'Cuidado', 'Acondicionador para pelaje', 160.00, 18, 5, 1),
('PG005', 'Perfume canino', 'Accesorios', 'Fragancia para mascotas', 120.00, 25, 5, 1),
('PG006', 'Spray antipulgas', 'Higiene', 'Repelente de pulgas', 150.00, 10, 3, 1),
('PG007', 'Cepillo', 'Accesorios', 'Cepillo para mascotas', 130.00, 14, 4, 1),
('PG008', 'Peine metalico', 'Accesorios', 'Peine para desenredar', 100.00, 12, 3, 1),
('PG009', 'Cortaunas', 'Accesorios', 'Cortaunas para perros', 140.00, 8, 3, 1),
('PG010', 'Moños decorativos', 'Accesorios', 'Paquete de moños', 60.00, 30, 8, 1),
('PG011', 'Paliacate', 'Accesorios', 'Paliacate decorativo', 80.00, 20, 5, 1),
('PG012', 'Toallitas humedas', 'Higiene', 'Limpieza de mascotas', 90.00, 15, 5, 1),
('PG013', 'Mascarilla hidratante', 'Cuidado', 'Tratamiento para pelaje', 190.00, 10, 3, 1),
('PG014', 'Desenredante', 'Cuidado', 'Spray desenredante', 170.00, 12, 4, 1),
('PG015', 'Guantes de cepillado', 'Accesorios', 'Guantes para retirar pelo', 110.00, 10, 3, 1);

SELECT * FROM productos;

INSERT INTO ventas
(id_cliente, metodo_pago, subtotal, descuento, iva, total, estado)
VALUES
(1, 'Efectivo', 500, 0, 80, 580, 'Completada'),
(2, 'Tarjeta', 350, 0, 56, 406, 'Completada'),
(3, 'Transferencia', 700, 50, 104, 754, 'Completada'),
(4, 'Efectivo', 250, 0, 40, 290, 'Completada'),
(5, 'Tarjeta', 450, 20, 68.8, 498.8, 'Completada'),
(6, 'Efectivo', 300, 0, 48, 348, 'Completada'),
(7, 'Transferencia', 600, 0, 96, 696, 'Completada'),
(8, 'Tarjeta', 800, 100, 112, 812, 'Completada'),
(9, 'Efectivo', 180, 0, 28.8, 208.8, 'Completada'),
(10, 'Transferencia', 400, 0, 64, 464, 'Completada'),
(11, 'Tarjeta', 550, 50, 80, 580, 'Completada'),
(12, 'Efectivo', 320, 0, 51.2, 371.2, 'Completada'),
(13, 'Tarjeta', 900, 100, 128, 928, 'Completada'),
(14, 'Transferencia', 280, 0, 44.8, 324.8, 'Completada'),
(15, 'Efectivo', 650, 50, 96, 696, 'Completada');

SELECT * FROM ventas;

INSERT INTO detalle_venta
(id_venta, id_producto, id_servicio, descripcion,
cantidad, precio_unitario, importe)
VALUES
(1, 1, NULL, 'Shampoo neutro', 1, 180.00, 180.00),
(2, NULL, 1, 'Baño básico', 1, 250.00, 250.00),
(3, NULL, 3, 'Baño hipoalergénico', 1, 320.00, 320.00),
(4, 5, NULL, 'Perfume canino', 1, 120.00, 120.00),
(5, NULL, 4, 'Corte de pelo', 1, 300.00, 300.00),
(6, 6, NULL, 'Spray antipulgas', 1, 150.00, 150.00),
(7, NULL, 2, 'Baño medicado', 1, 350.00, 350.00),
(8, 3, NULL, 'Shampoo hipoalergénico', 1, 230.00, 230.00),
(9, NULL, 5, 'Corte de uñas', 1, 100.00, 100.00),
(10, 7, NULL, 'Cepillo para mascotas', 1, 130.00, 130.00),
(11, NULL, 7, 'Cepillado', 1, 120.00, 120.00),
(12, 8, NULL, 'Peine metálico', 1, 100.00, 100.00),
(13, NULL, 6, 'Limpieza de oídos', 1, 100.00, 100.00),
(14, 9, NULL, 'Cortaúñas', 1, 140.00, 140.00),
(15, NULL, 8, 'Acondicionador', 1, 80.00, 80.00);

SELECT * FROM detalle_venta;

SELECT
    v.id_venta,
    c.nombre_completo AS cliente,
    dv.descripcion,
    dv.cantidad,
    dv.precio_unitario,
    dv.importe,
    v.total AS total_venta
FROM ventas v
INNER JOIN clientes c
    ON v.id_cliente = c.id_cliente
INNER JOIN detalle_venta dv
    ON v.id_venta = dv.id_venta
ORDER BY v.id_venta;

SELECT
    COUNT(*) AS total_ventas,
    SUM(subtotal) AS subtotal_general,
    SUM(descuento) AS descuentos,
    SUM(iva) AS iva_total,
    SUM(total) AS ingresos_totales,
    AVG(total) AS promedio_venta
FROM ventas;

SELECT
    metodo_pago,
    COUNT(*) AS cantidad_ventas,
    SUM(total) AS total_recaudado
FROM ventas
GROUP BY metodo_pago
ORDER BY total_recaudado DESC;

SELECT
    c.id_cliente,
    c.nombre_completo,
    COUNT(v.id_venta) AS numero_compras,
    SUM(v.total) AS total_gastado
FROM clientes c
INNER JOIN ventas v
    ON c.id_cliente = v.id_cliente
GROUP BY c.id_cliente, c.nombre_completo
ORDER BY total_gastado DESC;

SELECT
    v.id_venta,
    v.subtotal,
    SUM(dv.importe) AS importe_detalle,
    v.subtotal - SUM(dv.importe) AS diferencia
FROM ventas v
INNER JOIN detalle_venta dv
    ON v.id_venta = dv.id_venta
GROUP BY v.id_venta, v.subtotal
HAVING v.subtotal <> SUM(dv.importe);

SELECT
    dv.id_venta,
    dv.descripcion,
    dv.cantidad,
    dv.precio_unitario,
    dv.importe,
    v.subtotal
FROM detalle_venta dv
INNER JOIN ventas v
    ON dv.id_venta = v.id_venta
ORDER BY dv.id_venta;