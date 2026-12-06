USE pet_glam;

SHOW TABLES;

DESCRIBE productos;

SELECT * FROM productos;

SHOW TABLE STATUS
WHERE Name = 'productos';

SELECT 
    id_producto,
    nombre_producto,
    stock_actual,
    stock_minimo
FROM productos
WHERE id_producto = 1;