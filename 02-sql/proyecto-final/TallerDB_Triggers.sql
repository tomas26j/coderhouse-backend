-- ////////////////////////////////////////////// --
-- ///////////////// -TRIGGERS- ///////////////// --
-- ////////////////////////////////////////////// --


-- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//---
-- Creacion de tabla que actue como bitacora de los tickets, registrando los nuevos datos segun el empleado (usuario)
CREATE TABLE IF NOT EXISTS `taller`.`auditoria_tickets` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `usuario` VARCHAR(45) NOT NULL,
  `fecha` DATE NOT NULL,
  `ticket_id` INT NOT NULL,
  PRIMARY KEY (`id`)
);
-- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//---

-- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//---
-- Creacion de tabla que actue como bitacora de los clientes, registrando los cambios de datos segun el empleado (usuario)
CREATE TABLE IF NOT EXISTS `taller`.`auditoria_clientes`(
  `id` INT NOT NULL AUTO_INCREMENT,
  `usuario` VARCHAR(45) NOT NULL,
  `fecha` DATETIME NOT NULL,
  `dato_viejo` VARCHAR(45) NOT NULL,
  `dato_nuevo` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`id`)
);
-- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//---




-- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//---
-- Creacion de un trigger que genere Logs sobre los tickets nuevos y que empleado realizo el check-in

CREATE TRIGGER `tg_auditoria_tickets` AFTER INSERT ON `tickets`
FOR EACH ROW 																		
INSERT INTO `auditoria_tickets`(`id`,`usuario`,`fecha`,`ticket_id`)
			VALUES(null, current_user(), now(), new.id_ticket); 
            
-- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//---
            
            
            
-- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//---
-- Creacion de un trigger que genere Logs sobre los cambios en los datos de un cliente y que empleado realizo el check-in
DROP TRIGGER `tg_auditoria_clientes`;
CREATE TRIGGER `tg_auditoria_clientes` AFTER UPDATE ON `clientes`
FOR EACH ROW 
INSERT INTO `auditoria_clientes`(`id`,`usuario`,`fecha`,`dato_viejo`,`dato_nuevo`)
			VALUES(null, current_user(), now(), old.nombre, new.nombre); 


-- EJEMPLO DE UPDATE
UPDATE clientes
SET nombre = 'Bevvy Coupman'
WHERE nombre = 'Bevy Coupman';

SELECT * FROM auditoria_clientes; -- CHEQUEO DE LA TABLA
-- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//---



-- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//---
-- Creacion de un trigger que genere Logs sobre los tickets nuevos y que empleado realizo el check-in
CREATE TRIGGER `tg_auditoria_clientes_eliminados` BEFORE DELETE ON `clientes`
FOR EACH ROW 
INSERT INTO `auditoria_clientes`(`id`,`usuario`,`fecha`,`dato_viejo`,`dato_nuevo`)
			VALUES(null, current_user(), now(), old.nombre, 'ELIMINADO'); 
-- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//---
