-- ////////////////////////////////////////////// --
-- ///////////////// -USUARIOS- ///////////////// --
-- ////////////////////////////////////////////// --
USE taller;



-- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//---
-- CREACION DE UN USUARIO PARA LOS EMPLEADOS
CREATE USER 'empleado'@'localhost' IDENTIFIED BY '12345';
DROP USER 'empleado'@'localhost';
GRANT SELECT, INSERT ON taller.*  TO 'empleado'@'localhost'; -- PERMISOS DE INSERCION PARA EMPLEADO

SELECT * FROM mysql.user WHERE user LIKE 'empleado';
SHOW GRANTS FOR 'empleado'@'localhost';	 -- MOSTRAR PERMISOS



-- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//---
-- CREACION DE UN USUARIO PARA EL JEFE DEL TALLER
CREATE USER 'jefe'@'localhost' IDENTIFIED BY '54321';

SELECT * FROM mysql.user WHERE user LIKE 'jefe%';
GRANT ALL ON *.* TO 'jefe'@'localhost'; -- PERMISO DE NIVEL ROOT PARA EL JEFE
SHOW GRANTS FOR 'empleado'@'localhost';

-- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//---

																				



