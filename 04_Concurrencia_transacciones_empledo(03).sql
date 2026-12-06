USE pet_glam;

SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;

START TRANSACTION;

SELECT id_producto, nombre_producto, stock_actual
FROM productos
WHERE id_producto = 1
FOR UPDATE;


SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;

START TRANSACTION;

SELECT id_producto, nombre_producto, stock_actual
FROM productos
WHERE id_producto = 1;

SELECT @@autocommit;

START TRANSACTION;

SELECT id_producto, nombre_producto, stock_actual
FROM productos
WHERE id_producto = 1
FOR UPDATE;

COMMIT;