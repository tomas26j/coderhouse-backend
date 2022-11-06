CREATE DATABASE  IF NOT EXISTS `taller` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `taller`;
-- MySQL dump 10.13  Distrib 8.0.30, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: taller
-- ------------------------------------------------------
-- Server version	8.0.30

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Temporary view structure for view `tickets_agrupados_por_marca`
--

DROP TABLE IF EXISTS `tickets_agrupados_por_marca`;
/*!50001 DROP VIEW IF EXISTS `tickets_agrupados_por_marca`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `tickets_agrupados_por_marca` AS SELECT 
 1 AS `marca`,
 1 AS `CANTIDAD_TICKETS`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `marcas_agrupadas_por_servicios`
--

DROP TABLE IF EXISTS `marcas_agrupadas_por_servicios`;
/*!50001 DROP VIEW IF EXISTS `marcas_agrupadas_por_servicios`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `marcas_agrupadas_por_servicios` AS SELECT 
 1 AS `marca`,
 1 AS `servicio_id`,
 1 AS `CANTIDAD_SERVICIOS`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `dias_transcurridos`
--

DROP TABLE IF EXISTS `dias_transcurridos`;
/*!50001 DROP VIEW IF EXISTS `dias_transcurridos`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `dias_transcurridos` AS SELECT 
 1 AS `marca`,
 1 AS `modelo`,
 1 AS `fecha`,
 1 AS `DIAS_TRANSCURRIDOS`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `tickets_agrupados_por_servicio`
--

DROP TABLE IF EXISTS `tickets_agrupados_por_servicio`;
/*!50001 DROP VIEW IF EXISTS `tickets_agrupados_por_servicio`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `tickets_agrupados_por_servicio` AS SELECT 
 1 AS `nombre`,
 1 AS `descripcion`,
 1 AS `Cantidad_De_Tickets`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `autos_agrupados_por_marca`
--

DROP TABLE IF EXISTS `autos_agrupados_por_marca`;
/*!50001 DROP VIEW IF EXISTS `autos_agrupados_por_marca`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `autos_agrupados_por_marca` AS SELECT 
 1 AS `MARCA_VEHICULO`,
 1 AS `CANTIDAD_VEHICULOS`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `tickets_agrupados_por_marca`
--

/*!50001 DROP VIEW IF EXISTS `tickets_agrupados_por_marca`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `tickets_agrupados_por_marca` AS select `a`.`marca` AS `marca`,count(`t`.`id_ticket`) AS `CANTIDAD_TICKETS` from (`autos` `a` join `tickets` `t`) where (`t`.`auto_id` = `a`.`id_auto`) group by `a`.`marca` order by `CANTIDAD_TICKETS` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `marcas_agrupadas_por_servicios`
--

/*!50001 DROP VIEW IF EXISTS `marcas_agrupadas_por_servicios`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `marcas_agrupadas_por_servicios` AS select distinct `a`.`marca` AS `marca`,`ts`.`servicio_id` AS `servicio_id`,(select count(`tickets_servicios`.`ticket_id`) from `tickets_servicios` group by `tickets_servicios`.`servicio_id` order by count(`tickets_servicios`.`ticket_id`) desc limit 1) AS `CANTIDAD_SERVICIOS` from ((`autos` `a` join `tickets_servicios` `ts`) join `tickets` `t`) where ((`t`.`id_ticket` = `ts`.`ticket_id`) and (`t`.`auto_id` = `a`.`id_auto`)) order by `ts`.`servicio_id` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `dias_transcurridos`
--

/*!50001 DROP VIEW IF EXISTS `dias_transcurridos`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `dias_transcurridos` AS select distinct `a`.`marca` AS `marca`,`a`.`modelo` AS `modelo`,`t`.`fecha` AS `fecha`,(to_days(curdate()) - to_days(`t`.`fecha`)) AS `DIAS_TRANSCURRIDOS` from (`tickets` `t` join `autos` `a`) where (((to_days(curdate()) - to_days(`t`.`fecha`)) > 0) and (`t`.`auto_id` = `a`.`id_auto`)) order by `DIAS_TRANSCURRIDOS` limit 50 */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `tickets_agrupados_por_servicio`
--

/*!50001 DROP VIEW IF EXISTS `tickets_agrupados_por_servicio`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `tickets_agrupados_por_servicio` AS select `s`.`nombre` AS `nombre`,`s`.`descripcion` AS `descripcion`,count(`tickets_servicios`.`ticket_id`) AS `Cantidad_De_Tickets` from (`tickets_servicios` join `servicios` `s` on((`tickets_servicios`.`servicio_id` = `s`.`id_servicio`))) group by `tickets_servicios`.`servicio_id` order by `Cantidad_De_Tickets` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `autos_agrupados_por_marca`
--

/*!50001 DROP VIEW IF EXISTS `autos_agrupados_por_marca`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `autos_agrupados_por_marca` AS select `a`.`marca` AS `MARCA_VEHICULO`,`fn_Numero_AutosMarca`(`a`.`marca`) AS `CANTIDAD_VEHICULOS` from `autos` `a` group by `a`.`marca` order by `CANTIDAD_VEHICULOS` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Dumping events for database 'taller'
--

--
-- Dumping routines for database 'taller'
--
/*!50003 DROP FUNCTION IF EXISTS `fn_eliminar_datos_cliente` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_eliminar_datos_cliente`(nombre_buscado Varchar(25)) RETURNS varchar(10) CHARSET utf8mb4
begin
	DECLARE id_final int;
	SELECT id_cliente INTO id_final 
    FROM clientes c
    WHERE c.nombre LIKE nombre_buscado;

    DELETE FROM tickets_servicios
	WHERE ticket_id IN (SELECT id_ticket FROM tickets
	WHERE auto_id	IN (SELECT id_auto FROM autos 
	WHERE duenio = id_final));
    
    DELETE FROM tickets
	WHERE auto_id IN (SELECT id_auto FROM autos WHERE duenio = id_final);
    
    DELETE FROM autos
	WHERE duenio = id_final;

	DELETE FROM clientes
	WHERE id_cliente = id_final;
    
    RETURN 'Eliminado';
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_id_del_cliente` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_id_del_cliente`(nombre_buscado Varchar(25)) RETURNS int
begin
	DECLARE id_final int;

	SELECT id_cliente INTO id_final 
    FROM clientes c
    WHERE c.nombre LIKE CONCAT('%',nombre_buscado,'%');
    RETURN id_final;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_Numero_AutosMarca` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_Numero_AutosMarca`(marca_buscada Varchar(25)) RETURNS int
begin
	DECLARE total_autos int;
	SELECT count(a.id_auto) INTO total_autos 
    FROM autos a
    WHERE a.marca LIKE CONCAT('%',marca_buscada,'%');
    RETURN total_autos;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_Numero_Autos_Cliente` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_Numero_Autos_Cliente`(p_cliente varchar(25)) RETURNS int
begin
	DECLARE total_autos int;
    SELECT DISTINCT count(modelo) INTO total_autos
    FROM autos a
    WHERE duenio = p_cliente;
    RETURN total_autos;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_Numero_Clientes` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_Numero_Clientes`() RETURNS int
begin
	DECLARE total_clientes int;
	SELECT count(id_cliente) INTO total_clientes FROM clientes c;
    RETURN total_clientes;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_Numero_Tickets_Cliente` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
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
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_datos_del_mes` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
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
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_datos_de_cliente` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_datos_de_cliente`(p_cliente VarChar(10))
begin
	DECLARE v_existe_cliente bool;  -- Existencia del cliente
    DECLARE v_id_del_cliente int;
	DECLARE v_cant_autos int; 		-- Cantidad de autos
    DECLARE v_cant_servicios int; 	-- Cantidad de servicios solicitados
    
    -- Confirma la existencia del cliente
    SELECT 1, id_cliente INTO v_existe_cliente, v_id_del_cliente
    FROM clientes
    WHERE nombre LIKE concat('%', p_cliente,'%');
    
    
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
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_eliminar_datos_cliente` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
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
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2022-11-06 17:42:28
