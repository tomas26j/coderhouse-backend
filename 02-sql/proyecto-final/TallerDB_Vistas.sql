USE taller;

-- CANTIDAD DE TICKETS AGRUPADO SEGUN EL SERVICIO CORRESPONDIENTE ****
DROP VIEW TICKETS_AGRUPADOS_POR_SERVICIO;
CREATE VIEW TICKETS_AGRUPADOS_POR_SERVICIO AS 
SELECT s.nombre, s.descripcion, count(ticket_id) as Cantidad_De_Tickets
FROM tickets_servicios
INNER JOIN servicios s ON servicio_id = s.id_servicio
GROUP BY servicio_id
ORDER BY Cantidad_De_Tickets DESC;

SELECT * FROM TICKETS_AGRUPADOS_POR_SERVICIO;
-- --- --- --- --- --- --- --- --- --- --- --- ---



-- CANTIDAD DE TICKETS AGRUPADOS SEGUN MARCA DEL AUTO ****
CREATE VIEW TICKETS_AGRUPADOS_POR_MARCA AS 
SELECT a.marca, count(id_ticket) as CANTIDAD_TICKETS
FROM autos a, tickets t
WHERE t.auto_id = a.id_auto
GROUP BY marca
ORDER BY CANTIDAD_TICKETS DESC;

SELECT * FROM TICKETS_AGRUPADOS_POR_MARCA;
-- --- --- --- --- --- --- --- --- --- --- --- ---



-- TICKETS DE SERVICIOS DE LOS AUTOS ORDENADOS SEGUN LOS ULTIMOS 50 SERVICIOS REALIZADOS
CREATE VIEW DIAS_TRANSCURRIDOS AS 
SELECT DISTINCT a.marca, a.modelo, fecha, datediff(current_date(), fecha) as DIAS_TRANSCURRIDOS
FROM tickets t, autos a
WHERE(datediff(current_date(), fecha) > 0) and t.auto_id = a.id_auto
ORDER BY DIAS_TRANSCURRIDOS ASC LIMIT 50;

SELECT * FROM DIAS_TRANSCURRIDOS;
-- --- --- --- --- --- --- --- --- --- --- --- ---



-- CANTIDAD DE AUTOS DE UNA MISMA MARCA ORDENADOS SEGUN CANTIDAD DE VEHICULOS
CREATE VIEW AUTOS_AGRUPADOS_POR_MARCA AS
SELECT a.marca AS MARCA_VEHICULO, fn_Numero_AutosMarca(a.marca) AS CANTIDAD_VEHICULOS
FROM autos a																																													
group by a.marca
ORDER BY CANTIDAD_VEHICULOS DESC;

SELECT * FROM AUTOS_AGRUPADOS_POR_MARCA;
-- --- --- --- --- --- --- --- --- --- --- --- ---



-- SERVICIOS MAS SOLICITADOS PARA CADA MARCA DE VEHICULO
CREATE VIEW MARCAS_AGRUPADAS_POR_SERVICIOS AS
SELECT DISTINCT a.marca, servicio_id,
(SELECT count(ticket_id) FROM tickets_servicios GROUP BY servicio_id ORDER BY count(ticket_id) DESC LIMIT 1) as CANTIDAD_SERVICIOS
FROM autos a, tickets_servicios ts, tickets t
WHERE t.id_ticket = ts.ticket_id
AND t.auto_id = a.id_auto
ORDER BY servicio_id ASC;

SELECT * FROM MARCAS_AGRUPADAS_POR_SERVICIOS;
-- --- --- --- --- --- --- --- --- --- --- --- ---