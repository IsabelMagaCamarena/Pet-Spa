USE pet_glam;

SHOW GRANTS FOR 'admin_pet'@'localhost' USING 'rol_admin';

SELECT id_producto, nombre_producto, stock_actual
FROM productos
WHERE id_producto = 1;

SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;

START TRANSACTION;

SELECT stock_actual
FROM productos
WHERE id_producto = 1
FOR UPDATE;

COMMIT;

START TRANSACTION;

UPDATE productos
SET stock_actual = 18
WHERE id_producto = 1;

SELECT id_producto, nombre_producto, stock_actual
FROM productos
WHERE id_producto = 1;

ROLLBACK;

SELECT id_producto, nombre_producto, stock_actual
FROM productos
WHERE id_producto = 1;

START TRANSACTION;

UPDATE productos
SET stock_actual = 19
WHERE id_producto = 1;

SAVEPOINT punto_1;

UPDATE productos
SET stock_actual = 15
WHERE id_producto = 1;

SELECT stock_actual
FROM productos
WHERE id_producto = 1;

ROLLBACK TO SAVEPOINT punto_1;

SELECT stock_actual
FROM productos
WHERE id_producto = 1;
COMMIT;

SET SESSION TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

START TRANSACTION;

UPDATE productos
SET stock_actual = 17
WHERE id_producto = 1;

ROLLBACK;

START TRANSACTION;

UPDATE productos
SET stock_actual = 16
WHERE id_producto = 1;

COMMIT;

SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ;

START TRANSACTION;

SELECT id_producto, nombre_producto, stock_actual
FROM productos
WHERE id_producto = 1;
COMMIT;

SET SESSION TRANSACTION ISOLATION LEVEL SERIALIZABLE;

START TRANSACTION;

SELECT id_producto, nombre_producto, stock_actual
FROM productos
WHERE id_producto = 1;
COMMIT;

START TRANSACTION;

UPDATE productos
SET stock_actual = 11
WHERE id_producto = 1;

COMMIT;