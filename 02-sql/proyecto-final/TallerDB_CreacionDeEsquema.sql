CREATE DATABASE IF NOT EXISTS taller;
USE taller;

-- Creacion de la tabla para los clientes del taller
CREATE TABLE IF NOT EXISTS `taller`.`clientes` (
  `id_cliente` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(45) NOT NULL,
  `telefono` BIGINT NOT NULL,
  PRIMARY KEY (`id_cliente`)
);
INSERT INTO `clientes`(`id_cliente`,`nombre`,`telefono`) VALUES('100', 'Koralle Grigoli', '1106323369');

-- Creacion de la tabla para los Autos de los Clientes
CREATE TABLE IF NOT EXISTS `taller`.`autos` (
  `id_auto` INT NOT NULL AUTO_INCREMENT,
  `marca` VARCHAR(45) NOT NULL,
  `modelo` VARCHAR(45) NOT NULL,
  `duenio` int NOT NULL,
  PRIMARY KEY (`id_auto`),
  FOREIGN KEY (`duenio`)
  REFERENCES `clientes` (`id_cliente`)
  );
  
-- Creacion de tabla para los tickets de servicio que pueden tener los Autos
CREATE TABLE IF NOT EXISTS `taller`.`tickets` (
  `id_ticket` INT NOT NULL,
  `fecha` DATE NOT NULL,
  `descripcion` TEXT(100) NULL,
  `auto_id` INT NOT NULL,
  PRIMARY KEY (`id_ticket`),
  FOREIGN KEY (`auto_id`)
  REFERENCES `autos` (`id_auto`)
);

-- Creacion de la tabla de Servicios que pueden ser solicitados en un Ticket
CREATE TABLE IF NOT EXISTS `taller`.`servicios` (
  `id_servicio` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(45) NOT NULL,
  `descripcion` TEXT(100) NULL,
  `precio` FLOAT NOT NULL,
	PRIMARY KEY (`id_servicio`)
);

CREATE TABLE IF NOT EXISTS `taller`.`tickets_servicios` (
  `ticket_id` INT NOT NULL,
  `servicio_id` INT NOT NULL,
    FOREIGN KEY (`ticket_id`)
    REFERENCES `taller`.`tickets` (`id_ticket`),
    FOREIGN KEY (`servicio_id`)
    REFERENCES `taller`.`servicios` (`id_servicio`)
);