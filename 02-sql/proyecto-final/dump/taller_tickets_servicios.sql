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
-- Table structure for table `tickets_servicios`
--

DROP TABLE IF EXISTS `tickets_servicios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tickets_servicios` (
  `ticket_id` int NOT NULL,
  `servicio_id` int NOT NULL,
  KEY `ticket_id` (`ticket_id`),
  KEY `servicio_id` (`servicio_id`),
  CONSTRAINT `tickets_servicios_ibfk_1` FOREIGN KEY (`ticket_id`) REFERENCES `tickets` (`id_ticket`),
  CONSTRAINT `tickets_servicios_ibfk_2` FOREIGN KEY (`servicio_id`) REFERENCES `servicios` (`id_servicio`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tickets_servicios`
--

LOCK TABLES `tickets_servicios` WRITE;
/*!40000 ALTER TABLE `tickets_servicios` DISABLE KEYS */;
INSERT INTO `tickets_servicios` VALUES (213,6),(125,2),(93,2),(239,3),(40,6),(167,2),(68,6),(248,1),(160,6),(22,3),(113,6),(158,4),(29,5),(127,5),(85,3),(181,3),(119,3),(163,6),(125,2),(108,2),(27,2),(43,6),(236,6),(2,5),(113,4),(43,1),(152,3),(114,3),(125,1),(50,6),(51,4),(176,5),(61,6),(31,6),(213,6),(230,2),(187,4),(144,5),(188,4),(200,1),(238,6),(144,1),(190,2),(16,5),(181,3),(39,1),(229,1),(31,3),(26,2),(201,6);
/*!40000 ALTER TABLE `tickets_servicios` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2022-11-06 17:42:27
