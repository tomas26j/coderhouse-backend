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
-- Table structure for table `clientes`
--

DROP TABLE IF EXISTS `clientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clientes` (
  `id_cliente` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(45) NOT NULL,
  `telefono` bigint NOT NULL,
  PRIMARY KEY (`id_cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientes`
--

LOCK TABLES `clientes` WRITE;
/*!40000 ALTER TABLE `clientes` DISABLE KEYS */;
INSERT INTO `clientes` VALUES (1,'Rikki Staden',3165826422),(2,'Sophi Espin',6279799948),(3,'Maurise Carsberg',2365029930),(4,'Livia Bedboro',7867144094),(5,'Bondy Shrieve',6318355637),(6,'Stacee Jinkinson',6217731869),(7,'Baron Heaphy',4114292536),(8,'Nara Ram',5227643753),(9,'Vinnie Sapauton',4755042075),(10,'Atlanta Vinten',7393789463),(11,'Milissent Westhead',5501425732),(12,'Avrom Brisseau',6052341012),(13,'Rana Paolini',7313236462),(14,'Antoine Spratling',5123069866),(15,'Humfried Sherel',6771046347),(16,'Ellen Valdes',8717092084),(17,'Lane Fouracre',3552877980),(18,'Brade Leasor',6484321944),(19,'Staford Fossitt',1567590659),(20,'Glory Howel',7039679897),(21,'Graeme Ryrie',1732751031),(22,'Beitris Huff',7056913610),(23,'Randie Fanthome',1994679904),(24,'Leeland Dellenty',2564473288),(25,'Ivory Juschka',7402380793),(26,'Zitella Wisden',1691391392),(27,'Jareb Longbottom',3922785423),(28,'Angelika Rosenvasser',8052667300),(29,'Zelig Sturley',6209140402),(30,'Benji Crayton',8269867421),(31,'Doralynn Duer',5012313653),(32,'Nata Troppmann',2773701656),(33,'Brendis Creser',1953134021),(34,'Price Kydde',8246963344),(35,'Hedwiga Royste',8992112772),(36,'Sonya Slayton',1621435898),(37,'Caterina Alliban',6537694451),(38,'Jeniece Wollard',1393350841),(39,'Aleta Matsell',5235104103),(40,'Lennard Piercey',5055035200),(41,'Olenka Nudde',3645189568),(42,'Gustave Walch',2536418676),(43,'Maximilien Rogerot',7813697391),(44,'Elsi Arnson',4303604979),(45,'Oberon Bengtsen',1247983868),(46,'Abigail Sprouls',2145336893),(47,'Terza Jzhakov',8529349373),(48,'Denys Schruur',7509463535),(49,'Raye Lowther',6875873261),(50,'Abel Talby',1808552907),(51,'Billie Tetla',6402678160),(52,'Saleem Stack',8139764141),(53,'Joyce Hext',4442598020),(54,'Clarita Wasmer',9421932564),(55,'Mervin Bigglestone',1907929090),(56,'Barrie Housiaux',9866902875),(57,'Darby Osgorby',4464492206),(58,'Sonnie Edler',9512169333),(59,'Cynde Emeline',6962352533),(60,'Hashim Pittel',8568633611),(61,'Ax Rodolico',9445569573),(62,'Amandy Kingett',4891944149),(63,'Nevile Aukland',9312065408),(64,'Darius Hannis',9522857494),(65,'Mufi Cheese',7521481489),(66,'Gladi Hunn',3993781718),(67,'Bud Elington',5155414050),(68,'Lelia Flexman',5865114226),(69,'Opaline Smallacombe',4308759096),(70,'Harriett Fant',7068755228),(71,'Esma Cressor',7802918855),(72,'Ursula Colgan',2686847713),(73,'Olly Wegener',7727830865),(74,'Alfie Lagde',3164476684),(75,'Livy Phillps',1079846233),(76,'Lenka Lamputt',2636331952),(77,'Phaidra Persian',1289545800),(78,'Samaria Heffernon',4525962333),(79,'Akim Katzmann',7795897244),(80,'Ariel Poat',1492622900),(81,'Elston Engelbrecht',6354337339),(82,'Aileen Abbotson',6378808719),(83,'Reena Ashwood',8848593724),(84,'Wilmar Draye',4093138483),(85,'Towny Mayhead',4243902168),(86,'Stearne Gliddon',9327756434),(87,'Katerine Atyea',7272132773),(88,'Meredithe Thoms',3157190104),(89,'Catherin Malkie',2989666980),(90,'Lizzy Mifflin',9934727956),(91,'Jon Thebes',2694924919),(92,'Tedie Melross',4424179191),(93,'Melodie Furlonge',9479836236),(94,'Loren Duchatel',3534260118),(95,'Reamonn Strowthers',8985207480),(96,'Olin Kinchley',9616417119),(97,'Olivero Papa',7994799690),(98,'Maible Craighead',5403739088),(99,'Atalanta Chaffer',7004405097);
/*!40000 ALTER TABLE `clientes` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `tg_auditoria_clientes` AFTER UPDATE ON `clientes` FOR EACH ROW INSERT INTO `auditoria_clientes`(`id`,`usuario`,`fecha`,`dato_viejo`,`dato_nuevo`)
			VALUES(null, current_user(), now(), old.nombre, new.nombre) */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `tg_auditoria_clientes_eliminados` BEFORE DELETE ON `clientes` FOR EACH ROW INSERT INTO `auditoria_clientes`(`id`,`usuario`,`fecha`,`dato_viejo`,`dato_nuevo`)
			VALUES(null, current_user(), now(), old.nombre, 'ELIMINADO') */;;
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
