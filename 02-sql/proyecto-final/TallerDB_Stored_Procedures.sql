-- ----- || CREACION DE STORED PROCEDURES || ----- --
USE taller;
SET GLOBAL log_bin_trust_function_creators = 1; 


-- ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- --
-- || Stored procedure para solicitar los datos de un cliente introduciendo un nombre || --
-- ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- --
DELIMITER $$
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_datos_de_cliente`(p_cliente VarChar(10))
begin
	DECLARE v_existe_cliente bool;  -- Existencia del cliente
    DECLARE v_id_del_cliente int;	-- id final del clientes pasado por parametro
	DECLARE v_cant_autos int; 		-- Cantidad de autos
    DECLARE v_cant_servicios int; 	-- Cantidad de servicios solicitados
    
    -- Confirma la existencia del cliente
    SELECT 1, id_cliente INTO v_existe_cliente, v_id_del_cliente
    FROM clientes
    WHERE nombre LIKE CONCAT('%', p_cliente,'%');
    
    
    IF v_existe_cliente THEN
		
        -- Contabiliza la cantidad de vehiculos del cliente --
        SELECT fn_Numero_Autos_Cliente(v_id_del_cliente) 
        INTO v_cant_autos;
        
		-- Contabiliza la cantidad de servicios solicitados por el cliente --
		SELECT count(*) INTO v_cant_servicios
		FROM tickets t
        WHERE t.auto_id IN 
        (SELECT id_auto FROM autos WHERE duenio = v_id_del_cliente);
        
        -- PRINT POR PANTALLA CON LOS DATOS FINALES DEL CLIENTE --
		SELECT nombre 	 AS 'NOMBRE',
        telefono 	  	 AS 'TELEFONO', 
        v_cant_autos   	 AS 'AUTOS(CANT)',
        v_cant_servicios AS 'SERVICIOS SOLICITADOS'
        FROM clientes WHERE id_cliente = v_id_del_cliente; 
	ELSE
		-- EN CASO DEL QUE NOMBRE INGRESADO NO EXISTA EN EL ESQUEMA --
		SELECT concat("El cliente",p_cliente," no existe dentro de la base.") as msg_error;
    END IF;
end$$

call sp_datos_de_cliente('Jinkinson'); -- EJEMPLO
-- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//---




-- ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- --
-- || Stored procedure para solicitar los datos de un mes determinado como parametro|| --
-- ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- --

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_datos_del_mes`(IN p_fecha date)
BEGIN
	-- DECLARACION DE VARIABLES
    DECLARE v_existe_mes BOOL;
    DECLARE v_cantidad_de_autos int;
    DECLARE v_cantidad_de_clientes int;
    DECLARE v_cantidad_de_servicios int;

    SET v_existe_mes = 0;

    -- ASIGNACION DEL DATO
    SELECT 1, count(id_ticket) INTO v_existe_mes, v_cantidad_de_servicios
    FROM tickets
    WHERE month(tickets.fecha) = month(p_fecha)
    AND year(tickets.fecha) =  year(p_fecha);
    
    -- INICIO DEL PROCESO --
    IF v_existe_mes THEN
    
		-- CONTABILIZA LA CANTIDAD DE AUTOS --
		SELECT count(id_auto) INTO v_cantidad_de_autos
		FROM autos INNER JOIN tickets t ON id_auto = auto_id
		WHERE month(t.fecha) = month(p_fecha)
        AND year(t.fecha) =  year(p_fecha);
		
        -- CONTABILIZA LA CANTIDAD DE CLIENTES --
		SELECT count(id_cliente) INTO v_cantidad_de_clientes
		FROM autos INNER JOIN clientes ON duenio = id_cliente INNER JOIN tickets on tickets.auto_id = id_auto
		WHERE month(tickets.fecha) = month(p_fecha)
        AND year(tickets.fecha) =  year(p_fecha);
		
        -- IMPRIME POR PANTALLA LOS DATOS CON RELACION AL MES DE LA FECHA INTRODUCIDA --
		SELECT MonthName(p_fecha) AS MES, 
		v_cantidad_de_clientes AS CANTIDAD_DE_CLIENTES,  
		v_cantidad_de_autos AS AUTOS_DISTINTOS,
		v_cantidad_de_servicios AS SERVICIOS_REALIZADOS;
    ELSE
		-- EN CASO DEL QUE MES INGRESADO NO TENGA ENTRADAS EN EL ESQUEMA --
		SELECT concat("El mes", p_fecha ," no existe en la tabla tickets") as msg_error;
	END IF;
END

call sp_datos_del_mes('2021-06-00'); -- EJEMPLO
-- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//---




-- ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- --
-- ||       Stored procedure para eliminar la totalidad de datos de un cliente		|| --
-- ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- ----- --
DELIMITER $$
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_eliminar_datos_cliente`(nombre_buscado Varchar(25))
begin

	DECLARE v_existe_cliente bool;
	DECLARE id_final int;

 -- SE CHEQUEA LA EXISTENCIA DEL ID DEL CLIENTE SEGUN EL NOMBRE PASADO POR PARAMETRO
    SELECT 1, id_cliente INTO v_existe_cliente, id_final
	FROM clientes c
    WHERE c.nombre LIKE CONCAT('%',nombre_buscado,'%');


	IF v_existe_cliente THEN
		-- SE ELIMINAN TODOS LOS TICKETS DE SUS AUTOS
		DELETE FROM tickets_servicios
		WHERE ticket_id IN (SELECT id_ticket FROM tickets
		WHERE auto_id IN (SELECT id_auto FROM autos 
		WHERE duenio = id_final));
		
		DELETE FROM tickets
		WHERE auto_id IN (SELECT id_auto FROM autos WHERE duenio = id_final);
		
		DELETE FROM autos
		WHERE duenio = id_final;

		DELETE FROM clientes
		WHERE id_cliente = id_final;
	ELSE 
    -- EN CASO DEL QUE NOMBRE INGRESADO NO TENGA EXISTENCIA EN EL ESQUEMA --
		SELECT concat("El cliente con nombre ", nombre_buscado ," no existe en la tabla clientes") as msg_error;
	END IF;
end
$$


call sp_eliminar_datos_cliente('Atalanta Chaffer'); -- PRUEBA DE EJEMPLO
SELECT * FROM auditoria_clientes;					-- CHEQUEO
-- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//--- ---//---