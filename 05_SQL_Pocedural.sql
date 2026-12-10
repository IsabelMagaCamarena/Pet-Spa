USE pet_glam;

DESCRIBE productos;

SHOW TABLES;
DESCRIBE ventas;
DESCRIBE detalle_venta;
DESCRIBE bitacora_auditoria;

SHOW CREATE TABLE ventas;

USE pet_glam;

DELIMITER //

DROP FUNCTION IF EXISTS fn_calcular_importe_producto //

CREATE FUNCTION fn_calcular_importe_producto(
    p_precio DECIMAL(10,2),
    p_cantidad INT,
    p_descuento DECIMAL(5,2)
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE v_subtotal DECIMAL(10,2);

    SET v_subtotal = (p_precio * p_cantidad)
                     * (1 - (p_descuento / 100));

    RETURN ROUND(v_subtotal * 1.16, 2);
END //

DELIMITER ;

SELECT fn_calcular_importe_producto(100.00, 2, 10.00)
AS total_con_iva;

DESCRIBE productos;
DESCRIBE bitacora_auditoria;

DELIMITER //

DROP TRIGGER IF EXISTS trg_auditoria_precio_producto //

CREATE TRIGGER trg_auditoria_precio_producto
AFTER UPDATE ON productos
FOR EACH ROW
BEGIN
    IF OLD.precio_venta <> NEW.precio_venta THEN

        INSERT INTO bitacora_auditoria
        (tabla_afectada, accion, descripcion, usuario_bd)

        VALUES (
            'productos',
            'UPDATE_PRECIO',
            CONCAT(
                'Producto: ', NEW.nombre_producto,
                ' | Precio anterior: $', OLD.precio_venta,
                ' | Precio nuevo: $', NEW.precio_venta
            ),
            CURRENT_USER()
        );

    END IF;
END //

DELIMITER ;

SELECT *
FROM bitacora_auditoria
ORDER BY id_auditoria DESC;

SELECT id_producto, nombre_producto, precio_venta
FROM productos
WHERE id_producto = 1;

UPDATE productos
SET precio_venta = 181.00
WHERE id_producto = 1;

SELECT *
FROM bitacora_auditoria
ORDER BY id_auditoria DESC;

UPDATE productos
SET precio_venta = 180.00
WHERE id_producto = 1;

DESCRIBE ventas;

DESCRIBE detalle_venta;

SELECT * FROM ventas;

DESCRIBE productos;

SHOW CREATE TABLE detalle_venta;

DELIMITER //

CREATE PROCEDURE sp_registrar_venta_producto(
    IN p_id_venta INT,
    IN p_id_producto INT,
    IN p_cantidad INT,
    OUT p_mensaje VARCHAR(150)
)
BEGIN
    DECLARE v_stock INT;
    DECLARE v_precio DECIMAL(10,2);
    DECLARE v_nombre VARCHAR(120);
    DECLARE v_activo TINYINT;
    DECLARE v_encontrado INT DEFAULT 1;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_encontrado = 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SET p_mensaje =
            'ERROR: Transacción revertida por un fallo SQL.';
    END;

    IF p_cantidad <= 0 THEN
        SET p_mensaje = 'RECHAZADO: La cantidad debe ser mayor a cero.';
    ELSE
        START TRANSACTION;

        SELECT stock_actual, precio_venta,
               nombre_producto, activo
        INTO v_stock, v_precio, v_nombre, v_activo
        FROM productos
        WHERE id_producto = p_id_producto
        FOR UPDATE;

        IF v_encontrado = 0 THEN
            ROLLBACK;
            SET p_mensaje = 'RECHAZADO: El producto no existe.';
        ELSEIF v_activo = 0 THEN
            ROLLBACK;
            SET p_mensaje = 'RECHAZADO: El producto está inactivo.';
        ELSEIF v_stock < p_cantidad THEN
            ROLLBACK;
            SET p_mensaje = CONCAT(
                'RECHAZADO: Stock insuficiente. Disponible: ',
                v_stock
            );
        ELSE
            UPDATE productos
            SET stock_actual = stock_actual - p_cantidad
            WHERE id_producto = p_id_producto;

            INSERT INTO detalle_venta
            (id_venta, id_producto, id_servicio,
             descripcion, cantidad, precio_unitario, importe)
            VALUES
            (p_id_venta, p_id_producto, NULL,
             CONCAT('Producto: ', v_nombre),
             p_cantidad, v_precio, v_precio * p_cantidad);

            COMMIT;

            SET p_mensaje =
                'ÉXITO: Venta registrada e inventario actualizado.';
        END IF;
    END IF;
END //

DELIMITER ;

SET @mensaje = '';

CALL sp_registrar_venta_producto(1, 1, 0, @mensaje);

SELECT @mensaje;

SELECT id_producto, nombre_producto, stock_actual, precio_venta
FROM productos
WHERE id_producto = 1;

SELECT * 
FROM detalle_venta
WHERE id_venta = 1;

SHOW CREATE TABLE ventas;

SET @mensaje = '';

CALL sp_registrar_venta_producto(1, 1, 2, @mensaje);

SELECT @mensaje;

SELECT id_producto, nombre_producto, stock_actual
FROM productos
WHERE id_producto = 1;

SELECT *
FROM detalle_venta
WHERE id_venta = 1;