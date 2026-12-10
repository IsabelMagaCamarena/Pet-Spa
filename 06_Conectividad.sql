USE pet_glam;

SHOW FULL TABLES;
SHOW FULL TABLES WHERE Table_type = 'VIEW';

SHOW PROCEDURE STATUS
WHERE Db = 'pet_glam';


CREATE OR REPLACE VIEW vw_resumen_pet_glam_mensual AS
SELECT
    YEAR(fecha_venta) AS anio,
    MONTH(fecha_venta) AS mes,
    COUNT(*) AS total_ventas,
    SUM(subtotal) AS subtotal_mensual,
    SUM(total) AS ingresos_mensuales
FROM ventas
WHERE estado = 'Completada'
GROUP BY YEAR(fecha_venta), MONTH(fecha_venta);

SELECT * FROM vw_resumen_pet_glam_mensual;

SHOW CREATE PROCEDURE sp_registrar_venta_producto;

SELECT id_producto, nombre_producto, stock_actual
FROM productos;

USE pet_glam;

SELECT id_venta, id_cliente, estado
FROM ventas
WHERE id_venta = 1;

SELECT id_producto, nombre_producto, stock_actual, activo
FROM productos
WHERE id_producto = 1;

SELECT *
FROM detalle_venta
WHERE id_venta = 1;

SELECT id_venta, id_cliente, estado
FROM ventas
WHERE id_venta = 2;

SELECT *
FROM detalle_venta
WHERE id_venta = 2;

SELECT id_producto, nombre_producto, stock_actual, activo
FROM productos
WHERE id_producto = 1;

SET @mensaje = '';

CALL sp_registrar_venta_producto(1, 1, 1, @mensaje);

SELECT @mensaje AS resultado;

SELECT id_producto, nombre_producto, stock_actual
FROM productos
WHERE id_producto = 1;

SELECT *
FROM detalle_venta
WHERE id_venta = 1;