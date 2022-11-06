-- ----- || CREACION DE FUNCIONES || ----- --
USE taller;
SET GLOBAL log_bin_trust_function_creators = 1; -- (Agregado porque, de otra manera, no me dejaba crear las funciones)


-- FUNCION QUE DEVUELVE LA CANTIDAD TOTAL DE CLIENTES
DELIMITER $$
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_Numero_Clientes`() RETURNS int
begin
	DECLARE total_clientes int;
	SELECT count(id_cliente) INTO total_clientes FROM clientes c;
    RETURN total_clientes;
end
$$
SELECT fn_Numero_Clientes(); -- [EJEMPLO]
-- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//---


-- FUNCION QUE DEVUELVE LA CANTIDAD DE AUTOS DE	 UN CLIENTE DADO UN NOMBRE.
DELIMITER $$
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_Numero_Autos_Cliente`(p_cliente varchar(25)) RETURNS int
begin
	DECLARE total_autos int;
    SELECT count(a.modelo) INTO total_autos
    FROM autos a INNER JOIN clientes c on c.id_cliente = a.duenio;
    RETURN total_autos;
end
$$

SELECT fn_Numero_Autos_Cliente('Leonardo'); -- [EJEMPLO]
-- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//---




-- FUNCION QUE DEVUELVE LA CANTIDAD DE AUTOS DE	 UN CLIENTE DADO UN NOMBRE.
DELIMITER $$
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_Numero_Tickets_Cliente`(p_cliente varchar(25)) RETURNS int
begin
	DECLARE total_tickets int;
    DECLARE id_del_cliente int;
    
    SELECT fn_id_del_cliente(p_cliente) INTO id_del_cliente; -- SE BUSCA EL ID DEL CLIENTE A TRAVES DE OTRA FUNCION

	-- SE BUSCA LA CANTIDAD DE TICKETS UTILIZANDO LA VARIABLE PREVIA
    SELECT count(t.id_ticket) INTO total_tickets
    FROM tickets t
    WHERE t.auto_id IN 
    (SELECT id_auto FROM autos WHERE duenio = id_del_cliente);
    
    RETURN total_tickets;
end
$$

SELECT fn_Numero_Tickets_Cliente('Jinkinson'); -- [EJEMPLO]
-- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//---





-- FUNCION QUE DEVUELVE LA CANTIDAD DE AUTOS DISTINTOS DADO EL NOMBRE DE UNA MARCA.
DELIMITER $$
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_Numero_AutosMarca`(marca_buscada Varchar(25)) RETURNS int
begin
	DECLARE total_autos int;
	SELECT count(a.id_auto) INTO total_autos 
    FROM autos a
    WHERE a.marca LIKE CONCAT('%',marca_buscada,'%');
    RETURN total_autos;
end
$$

SELECT fn_Numero_AutosMarca('Honda'); -- [EJEMPLO]
-- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//---



-- FUNCION QUE DEVUELVE LA CANTIDAD DE AUTOS DE UN CLIENTE DADO UN NOMBRE.
DELIMITER $$
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_Numero_AutosMarca`(marca_buscada Varchar(25)) RETURNS int
begin
	DECLARE total_autos int;
	SELECT DISTINCT count(a.id_auto) INTO total_autos 
    FROM autos a
    WHERE a.marca LIKE marca_buscada;
    RETURN total_autos;
end
$$
-- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//---



-- FUNCION PARA BUSCAR EL ID DE UN CLIENTE
DELIMITER $$
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_id_del_cliente`(nombre_buscado Varchar(25)) RETURNS int
begin
	DECLARE id_final int;

	SELECT id_cliente INTO id_final 
    FROM clientes c
    WHERE c.nombre LIKE CONCAT('%',nombre_buscado,'%');
    RETURN id_final;
end
$$
-- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//---