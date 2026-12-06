USE pet_glam;

CREATE ROLE IF NOT EXISTS
    'rol_admin',
    'rol_recepcion',
    'rol_estilista';
    
CREATE USER 'admin_pet'@'localhost'
IDENTIFIED BY 'PetGlam_Admin#26';

CREATE USER 'empleado_pet'@'localhost'
IDENTIFIED BY 'Grooming_Empleado#26';

CREATE USER 'farmacia_pet'@'localhost'
IDENTIFIED BY 'PetGlam_Farmacia#26';

DROP ROLE IF EXISTS
'rol_recepcion',
'rol_estilista';

CREATE ROLE IF NOT EXISTS
'rol_redes_sociales',
'rol_empleado';

RENAME USER 'farmacia_pet'@'localhost'
TO 'redes_pet'@'localhost';

-- 1. Privilegios del administrador
GRANT ALL PRIVILEGES ON pet_glam.*
TO 'rol_admin';

-- 2. Privilegios del encargado de redes sociales
GRANT SELECT ON pet_glam.clientes
TO 'rol_redes_sociales';

GRANT SELECT ON pet_glam.mascotas
TO 'rol_redes_sociales';

GRANT SELECT ON pet_glam.servicios
TO 'rol_redes_sociales';

GRANT SELECT, INSERT ON pet_glam.citas
TO 'rol_redes_sociales';

GRANT INSERT ON pet_glam.clientes
TO 'rol_redes_sociales';

-- 3. Privilegios del empleado
GRANT SELECT ON pet_glam.mascotas
TO 'rol_empleado';

GRANT SELECT ON pet_glam.servicios
TO 'rol_empleado';

GRANT SELECT ON pet_glam.citas
TO 'rol_empleado';

GRANT SELECT ON pet_glam.cita_servicios
TO 'rol_empleado';

GRANT INSERT ON pet_glam.cita_servicios
TO 'rol_empleado';

-- Asignar roles a los usuarios

GRANT 'rol_admin' TO 'admin_pet'@'localhost';

GRANT 'rol_redes_sociales' TO 'redes_pet'@'localhost';

GRANT 'rol_empleado' TO 'empleado_pet'@'localhost';


-- Establecer roles predeterminados

SET DEFAULT ROLE 'rol_admin'
TO 'admin_pet'@'localhost';

SET DEFAULT ROLE 'rol_redes_sociales'
TO 'redes_pet'@'localhost';

SET DEFAULT ROLE 'rol_empleado'
TO 'empleado_pet'@'localhost';

SELECT
    USER,
    HOST,
    DEFAULT_ROLE_USER,
    DEFAULT_ROLE_HOST
FROM mysql.default_roles
WHERE USER IN (
    'admin_pet',
    'redes_pet',
    'empleado_pet'
);

SHOW GRANTS FOR 'admin_pet'@'localhost';
SHOW GRANTS FOR 'redes_pet'@'localhost';
SHOW GRANTS FOR 'empleado_pet'@'localhost';
SHOW GRANTS FOR 'admin_pet'@'localhost'
USING 'rol_admin';
SHOW GRANTS FOR 'redes_pet'@'localhost'
USING 'rol_redes_sociales';
SHOW GRANTS FOR 'empleado_pet'@'localhost'
USING 'rol_empleado';

REVOKE INSERT ON pet_glam.cita_servicios
FROM 'rol_empleado';
