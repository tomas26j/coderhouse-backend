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
-- Table structure for table `auditoria_clientes`
--

DROP TABLE IF EXISTS `auditoria_clientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auditoria_clientes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `usuario` varchar(45) NOT NULL,
  `fecha` datetime NOT NULL,
  `dato_viejo` varchar(45) NOT NULL,
  `dato_nuevo` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auditoria_clientes`
--

LOCK TABLES `auditoria_clientes` WRITE;
/*!40000 ALTER TABLE `auditoria_clientes` DISABLE KEYS */;
INSERT INTO `auditoria_clientes` VALUES (1,'root@localhost','2022-10-20 03:02:53','Bevvy Coupman','Bevy Coupman'),(2,'root@localhost','2022-10-20 03:04:44','Bevy Coupman','Bevvy Coupman'),(3,'root@localhost','2022-10-20 03:05:57','Bevvy Coupman','Bevy Coupman'),(4,'root@localhost','2022-10-20 03:06:16','Bevy Coupman','Bevvy Coupman'),(7,'root@localhost','2022-10-20 03:19:47','Koralle Grigoli','ELIMINADO'),(8,'root@localhost','2022-11-05 01:53:10','Minette Tither','ELIMINADO');
/*!40000 ALTER TABLE `auditoria_clientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auditoria_tickets`
--

DROP TABLE IF EXISTS `auditoria_tickets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auditoria_tickets` (
  `id` int NOT NULL AUTO_INCREMENT,
  `usuario` varchar(45) NOT NULL,
  `fecha` date NOT NULL,
  `ticket_id` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=501 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auditoria_tickets`
--

LOCK TABLES `auditoria_tickets` WRITE;
/*!40000 ALTER TABLE `auditoria_tickets` DISABLE KEYS */;
INSERT INTO `auditoria_tickets` VALUES (1,'root@localhost','2022-10-31',1),(2,'root@localhost','2022-10-31',2),(3,'root@localhost','2022-10-31',3),(4,'root@localhost','2022-10-31',4),(5,'root@localhost','2022-10-31',5),(6,'root@localhost','2022-10-31',6),(7,'root@localhost','2022-10-31',7),(8,'root@localhost','2022-10-31',8),(9,'root@localhost','2022-10-31',9),(10,'root@localhost','2022-10-31',10),(11,'root@localhost','2022-10-31',11),(12,'root@localhost','2022-10-31',12),(13,'root@localhost','2022-10-31',13),(14,'root@localhost','2022-10-31',14),(15,'root@localhost','2022-10-31',15),(16,'root@localhost','2022-10-31',16),(17,'root@localhost','2022-10-31',17),(18,'root@localhost','2022-10-31',18),(19,'root@localhost','2022-10-31',19),(20,'root@localhost','2022-10-31',20),(21,'root@localhost','2022-10-31',21),(22,'root@localhost','2022-10-31',22),(23,'root@localhost','2022-10-31',23),(24,'root@localhost','2022-10-31',24),(25,'root@localhost','2022-10-31',25),(26,'root@localhost','2022-10-31',26),(27,'root@localhost','2022-10-31',27),(28,'root@localhost','2022-10-31',28),(29,'root@localhost','2022-10-31',29),(30,'root@localhost','2022-10-31',30),(31,'root@localhost','2022-10-31',31),(32,'root@localhost','2022-10-31',32),(33,'root@localhost','2022-10-31',33),(34,'root@localhost','2022-10-31',34),(35,'root@localhost','2022-10-31',35),(36,'root@localhost','2022-10-31',36),(37,'root@localhost','2022-10-31',37),(38,'root@localhost','2022-10-31',38),(39,'root@localhost','2022-10-31',39),(40,'root@localhost','2022-10-31',40),(41,'root@localhost','2022-10-31',41),(42,'root@localhost','2022-10-31',42),(43,'root@localhost','2022-10-31',43),(44,'root@localhost','2022-10-31',44),(45,'root@localhost','2022-10-31',45),(46,'root@localhost','2022-10-31',46),(47,'root@localhost','2022-10-31',47),(48,'root@localhost','2022-10-31',48),(49,'root@localhost','2022-10-31',49),(50,'root@localhost','2022-10-31',50),(51,'root@localhost','2022-10-31',51),(52,'root@localhost','2022-10-31',52),(53,'root@localhost','2022-10-31',53),(54,'root@localhost','2022-10-31',54),(55,'root@localhost','2022-10-31',55),(56,'root@localhost','2022-10-31',56),(57,'root@localhost','2022-10-31',57),(58,'root@localhost','2022-10-31',58),(59,'root@localhost','2022-10-31',59),(60,'root@localhost','2022-10-31',60),(61,'root@localhost','2022-10-31',61),(62,'root@localhost','2022-10-31',62),(63,'root@localhost','2022-10-31',63),(64,'root@localhost','2022-10-31',64),(65,'root@localhost','2022-10-31',65),(66,'root@localhost','2022-10-31',66),(67,'root@localhost','2022-10-31',67),(68,'root@localhost','2022-10-31',68),(69,'root@localhost','2022-10-31',69),(70,'root@localhost','2022-10-31',70),(71,'root@localhost','2022-10-31',71),(72,'root@localhost','2022-10-31',72),(73,'root@localhost','2022-10-31',73),(74,'root@localhost','2022-10-31',74),(75,'root@localhost','2022-10-31',75),(76,'root@localhost','2022-10-31',76),(77,'root@localhost','2022-10-31',77),(78,'root@localhost','2022-10-31',78),(79,'root@localhost','2022-10-31',79),(80,'root@localhost','2022-10-31',80),(81,'root@localhost','2022-10-31',81),(82,'root@localhost','2022-10-31',82),(83,'root@localhost','2022-10-31',83),(84,'root@localhost','2022-10-31',84),(85,'root@localhost','2022-10-31',85),(86,'root@localhost','2022-10-31',86),(87,'root@localhost','2022-10-31',87),(88,'root@localhost','2022-10-31',88),(89,'root@localhost','2022-10-31',89),(90,'root@localhost','2022-10-31',90),(91,'root@localhost','2022-10-31',91),(92,'root@localhost','2022-10-31',92),(93,'root@localhost','2022-10-31',93),(94,'root@localhost','2022-10-31',94),(95,'root@localhost','2022-10-31',95),(96,'root@localhost','2022-10-31',96),(97,'root@localhost','2022-10-31',97),(98,'root@localhost','2022-10-31',98),(99,'root@localhost','2022-10-31',99),(100,'root@localhost','2022-10-31',100),(101,'root@localhost','2022-10-31',101),(102,'root@localhost','2022-10-31',102),(103,'root@localhost','2022-10-31',103),(104,'root@localhost','2022-10-31',104),(105,'root@localhost','2022-10-31',105),(106,'root@localhost','2022-10-31',106),(107,'root@localhost','2022-10-31',107),(108,'root@localhost','2022-10-31',108),(109,'root@localhost','2022-10-31',109),(110,'root@localhost','2022-10-31',110),(111,'root@localhost','2022-10-31',111),(112,'root@localhost','2022-10-31',112),(113,'root@localhost','2022-10-31',113),(114,'root@localhost','2022-10-31',114),(115,'root@localhost','2022-10-31',115),(116,'root@localhost','2022-10-31',116),(117,'root@localhost','2022-10-31',117),(118,'root@localhost','2022-10-31',118),(119,'root@localhost','2022-10-31',119),(120,'root@localhost','2022-10-31',120),(121,'root@localhost','2022-10-31',121),(122,'root@localhost','2022-10-31',122),(123,'root@localhost','2022-10-31',123),(124,'root@localhost','2022-10-31',124),(125,'root@localhost','2022-10-31',125),(126,'root@localhost','2022-10-31',126),(127,'root@localhost','2022-10-31',127),(128,'root@localhost','2022-10-31',128),(129,'root@localhost','2022-10-31',129),(130,'root@localhost','2022-10-31',130),(131,'root@localhost','2022-10-31',131),(132,'root@localhost','2022-10-31',132),(133,'root@localhost','2022-10-31',133),(134,'root@localhost','2022-10-31',134),(135,'root@localhost','2022-10-31',135),(136,'root@localhost','2022-10-31',136),(137,'root@localhost','2022-10-31',137),(138,'root@localhost','2022-10-31',138),(139,'root@localhost','2022-10-31',139),(140,'root@localhost','2022-10-31',140),(141,'root@localhost','2022-10-31',141),(142,'root@localhost','2022-10-31',142),(143,'root@localhost','2022-10-31',143),(144,'root@localhost','2022-10-31',144),(145,'root@localhost','2022-10-31',145),(146,'root@localhost','2022-10-31',146),(147,'root@localhost','2022-10-31',147),(148,'root@localhost','2022-10-31',148),(149,'root@localhost','2022-10-31',149),(150,'root@localhost','2022-10-31',150),(151,'root@localhost','2022-10-31',151),(152,'root@localhost','2022-10-31',152),(153,'root@localhost','2022-10-31',153),(154,'root@localhost','2022-10-31',154),(155,'root@localhost','2022-10-31',155),(156,'root@localhost','2022-10-31',156),(157,'root@localhost','2022-10-31',157),(158,'root@localhost','2022-10-31',158),(159,'root@localhost','2022-10-31',159),(160,'root@localhost','2022-10-31',160),(161,'root@localhost','2022-10-31',161),(162,'root@localhost','2022-10-31',162),(163,'root@localhost','2022-10-31',163),(164,'root@localhost','2022-10-31',164),(165,'root@localhost','2022-10-31',165),(166,'root@localhost','2022-10-31',166),(167,'root@localhost','2022-10-31',167),(168,'root@localhost','2022-10-31',168),(169,'root@localhost','2022-10-31',169),(170,'root@localhost','2022-10-31',170),(171,'root@localhost','2022-10-31',171),(172,'root@localhost','2022-10-31',172),(173,'root@localhost','2022-10-31',173),(174,'root@localhost','2022-10-31',174),(175,'root@localhost','2022-10-31',175),(176,'root@localhost','2022-10-31',176),(177,'root@localhost','2022-10-31',177),(178,'root@localhost','2022-10-31',178),(179,'root@localhost','2022-10-31',179),(180,'root@localhost','2022-10-31',180),(181,'root@localhost','2022-10-31',181),(182,'root@localhost','2022-10-31',182),(183,'root@localhost','2022-10-31',183),(184,'root@localhost','2022-10-31',184),(185,'root@localhost','2022-10-31',185),(186,'root@localhost','2022-10-31',186),(187,'root@localhost','2022-10-31',187),(188,'root@localhost','2022-10-31',188),(189,'root@localhost','2022-10-31',189),(190,'root@localhost','2022-10-31',190),(191,'root@localhost','2022-10-31',191),(192,'root@localhost','2022-10-31',192),(193,'root@localhost','2022-10-31',193),(194,'root@localhost','2022-10-31',194),(195,'root@localhost','2022-10-31',195),(196,'root@localhost','2022-10-31',196),(197,'root@localhost','2022-10-31',197),(198,'root@localhost','2022-10-31',198),(199,'root@localhost','2022-10-31',199),(200,'root@localhost','2022-10-31',200),(201,'root@localhost','2022-10-31',201),(202,'root@localhost','2022-10-31',202),(203,'root@localhost','2022-10-31',203),(204,'root@localhost','2022-10-31',204),(205,'root@localhost','2022-10-31',205),(206,'root@localhost','2022-10-31',206),(207,'root@localhost','2022-10-31',207),(208,'root@localhost','2022-10-31',208),(209,'root@localhost','2022-10-31',209),(210,'root@localhost','2022-10-31',210),(211,'root@localhost','2022-10-31',211),(212,'root@localhost','2022-10-31',212),(213,'root@localhost','2022-10-31',213),(214,'root@localhost','2022-10-31',214),(215,'root@localhost','2022-10-31',215),(216,'root@localhost','2022-10-31',216),(217,'root@localhost','2022-10-31',217),(218,'root@localhost','2022-10-31',218),(219,'root@localhost','2022-10-31',219),(220,'root@localhost','2022-10-31',220),(221,'root@localhost','2022-10-31',221),(222,'root@localhost','2022-10-31',222),(223,'root@localhost','2022-10-31',223),(224,'root@localhost','2022-10-31',224),(225,'root@localhost','2022-10-31',225),(226,'root@localhost','2022-10-31',226),(227,'root@localhost','2022-10-31',227),(228,'root@localhost','2022-10-31',228),(229,'root@localhost','2022-10-31',229),(230,'root@localhost','2022-10-31',230),(231,'root@localhost','2022-10-31',231),(232,'root@localhost','2022-10-31',232),(233,'root@localhost','2022-10-31',233),(234,'root@localhost','2022-10-31',234),(235,'root@localhost','2022-10-31',235),(236,'root@localhost','2022-10-31',236),(237,'root@localhost','2022-10-31',237),(238,'root@localhost','2022-10-31',238),(239,'root@localhost','2022-10-31',239),(240,'root@localhost','2022-10-31',240),(241,'root@localhost','2022-10-31',241),(242,'root@localhost','2022-10-31',242),(243,'root@localhost','2022-10-31',243),(244,'root@localhost','2022-10-31',244),(245,'root@localhost','2022-10-31',245),(246,'root@localhost','2022-10-31',246),(247,'root@localhost','2022-10-31',247),(248,'root@localhost','2022-10-31',248),(249,'root@localhost','2022-10-31',249),(250,'root@localhost','2022-10-31',250),(251,'root@localhost','2022-10-31',251),(252,'root@localhost','2022-10-31',252),(253,'root@localhost','2022-10-31',253),(254,'root@localhost','2022-10-31',254),(255,'root@localhost','2022-10-31',255),(256,'root@localhost','2022-10-31',256),(257,'root@localhost','2022-10-31',257),(258,'root@localhost','2022-10-31',258),(259,'root@localhost','2022-10-31',259),(260,'root@localhost','2022-10-31',260),(261,'root@localhost','2022-10-31',261),(262,'root@localhost','2022-10-31',262),(263,'root@localhost','2022-10-31',263),(264,'root@localhost','2022-10-31',264),(265,'root@localhost','2022-10-31',265),(266,'root@localhost','2022-10-31',266),(267,'root@localhost','2022-10-31',267),(268,'root@localhost','2022-10-31',268),(269,'root@localhost','2022-10-31',269),(270,'root@localhost','2022-10-31',270),(271,'root@localhost','2022-10-31',271),(272,'root@localhost','2022-10-31',272),(273,'root@localhost','2022-10-31',273),(274,'root@localhost','2022-10-31',274),(275,'root@localhost','2022-10-31',275),(276,'root@localhost','2022-10-31',276),(277,'root@localhost','2022-10-31',277),(278,'root@localhost','2022-10-31',278),(279,'root@localhost','2022-10-31',279),(280,'root@localhost','2022-10-31',280),(281,'root@localhost','2022-10-31',281),(282,'root@localhost','2022-10-31',282),(283,'root@localhost','2022-10-31',283),(284,'root@localhost','2022-10-31',284),(285,'root@localhost','2022-10-31',285),(286,'root@localhost','2022-10-31',286),(287,'root@localhost','2022-10-31',287),(288,'root@localhost','2022-10-31',288),(289,'root@localhost','2022-10-31',289),(290,'root@localhost','2022-10-31',290),(291,'root@localhost','2022-10-31',291),(292,'root@localhost','2022-10-31',292),(293,'root@localhost','2022-10-31',293),(294,'root@localhost','2022-10-31',294),(295,'root@localhost','2022-10-31',295),(296,'root@localhost','2022-10-31',296),(297,'root@localhost','2022-10-31',297),(298,'root@localhost','2022-10-31',298),(299,'root@localhost','2022-10-31',299),(300,'root@localhost','2022-10-31',300),(301,'root@localhost','2022-10-31',301),(302,'root@localhost','2022-10-31',302),(303,'root@localhost','2022-10-31',303),(304,'root@localhost','2022-10-31',304),(305,'root@localhost','2022-10-31',305),(306,'root@localhost','2022-10-31',306),(307,'root@localhost','2022-10-31',307),(308,'root@localhost','2022-10-31',308),(309,'root@localhost','2022-10-31',309),(310,'root@localhost','2022-10-31',310),(311,'root@localhost','2022-10-31',311),(312,'root@localhost','2022-10-31',312),(313,'root@localhost','2022-10-31',313),(314,'root@localhost','2022-10-31',314),(315,'root@localhost','2022-10-31',315),(316,'root@localhost','2022-10-31',316),(317,'root@localhost','2022-10-31',317),(318,'root@localhost','2022-10-31',318),(319,'root@localhost','2022-10-31',319),(320,'root@localhost','2022-10-31',320),(321,'root@localhost','2022-10-31',321),(322,'root@localhost','2022-10-31',322),(323,'root@localhost','2022-10-31',323),(324,'root@localhost','2022-10-31',324),(325,'root@localhost','2022-10-31',325),(326,'root@localhost','2022-10-31',326),(327,'root@localhost','2022-10-31',327),(328,'root@localhost','2022-10-31',328),(329,'root@localhost','2022-10-31',329),(330,'root@localhost','2022-10-31',330),(331,'root@localhost','2022-10-31',331),(332,'root@localhost','2022-10-31',332),(333,'root@localhost','2022-10-31',333),(334,'root@localhost','2022-10-31',334),(335,'root@localhost','2022-10-31',335),(336,'root@localhost','2022-10-31',336),(337,'root@localhost','2022-10-31',337),(338,'root@localhost','2022-10-31',338),(339,'root@localhost','2022-10-31',339),(340,'root@localhost','2022-10-31',340),(341,'root@localhost','2022-10-31',341),(342,'root@localhost','2022-10-31',342),(343,'root@localhost','2022-10-31',343),(344,'root@localhost','2022-10-31',344),(345,'root@localhost','2022-10-31',345),(346,'root@localhost','2022-10-31',346),(347,'root@localhost','2022-10-31',347),(348,'root@localhost','2022-10-31',348),(349,'root@localhost','2022-10-31',349),(350,'root@localhost','2022-10-31',350),(351,'root@localhost','2022-10-31',351),(352,'root@localhost','2022-10-31',352),(353,'root@localhost','2022-10-31',353),(354,'root@localhost','2022-10-31',354),(355,'root@localhost','2022-10-31',355),(356,'root@localhost','2022-10-31',356),(357,'root@localhost','2022-10-31',357),(358,'root@localhost','2022-10-31',358),(359,'root@localhost','2022-10-31',359),(360,'root@localhost','2022-10-31',360),(361,'root@localhost','2022-10-31',361),(362,'root@localhost','2022-10-31',362),(363,'root@localhost','2022-10-31',363),(364,'root@localhost','2022-10-31',364),(365,'root@localhost','2022-10-31',365),(366,'root@localhost','2022-10-31',366),(367,'root@localhost','2022-10-31',367),(368,'root@localhost','2022-10-31',368),(369,'root@localhost','2022-10-31',369),(370,'root@localhost','2022-10-31',370),(371,'root@localhost','2022-10-31',371),(372,'root@localhost','2022-10-31',372),(373,'root@localhost','2022-10-31',373),(374,'root@localhost','2022-10-31',374),(375,'root@localhost','2022-10-31',375),(376,'root@localhost','2022-10-31',376),(377,'root@localhost','2022-10-31',377),(378,'root@localhost','2022-10-31',378),(379,'root@localhost','2022-10-31',379),(380,'root@localhost','2022-10-31',380),(381,'root@localhost','2022-10-31',381),(382,'root@localhost','2022-10-31',382),(383,'root@localhost','2022-10-31',383),(384,'root@localhost','2022-10-31',384),(385,'root@localhost','2022-10-31',385),(386,'root@localhost','2022-10-31',386),(387,'root@localhost','2022-10-31',387),(388,'root@localhost','2022-10-31',388),(389,'root@localhost','2022-10-31',389),(390,'root@localhost','2022-10-31',390),(391,'root@localhost','2022-10-31',391),(392,'root@localhost','2022-10-31',392),(393,'root@localhost','2022-10-31',393),(394,'root@localhost','2022-10-31',394),(395,'root@localhost','2022-10-31',395),(396,'root@localhost','2022-10-31',396),(397,'root@localhost','2022-10-31',397),(398,'root@localhost','2022-10-31',398),(399,'root@localhost','2022-10-31',399),(400,'root@localhost','2022-10-31',400),(401,'root@localhost','2022-10-31',401),(402,'root@localhost','2022-10-31',402),(403,'root@localhost','2022-10-31',403),(404,'root@localhost','2022-10-31',404),(405,'root@localhost','2022-10-31',405),(406,'root@localhost','2022-10-31',406),(407,'root@localhost','2022-10-31',407),(408,'root@localhost','2022-10-31',408),(409,'root@localhost','2022-10-31',409),(410,'root@localhost','2022-10-31',410),(411,'root@localhost','2022-10-31',411),(412,'root@localhost','2022-10-31',412),(413,'root@localhost','2022-10-31',413),(414,'root@localhost','2022-10-31',414),(415,'root@localhost','2022-10-31',415),(416,'root@localhost','2022-10-31',416),(417,'root@localhost','2022-10-31',417),(418,'root@localhost','2022-10-31',418),(419,'root@localhost','2022-10-31',419),(420,'root@localhost','2022-10-31',420),(421,'root@localhost','2022-10-31',421),(422,'root@localhost','2022-10-31',422),(423,'root@localhost','2022-10-31',423),(424,'root@localhost','2022-10-31',424),(425,'root@localhost','2022-10-31',425),(426,'root@localhost','2022-10-31',426),(427,'root@localhost','2022-10-31',427),(428,'root@localhost','2022-10-31',428),(429,'root@localhost','2022-10-31',429),(430,'root@localhost','2022-10-31',430),(431,'root@localhost','2022-10-31',431),(432,'root@localhost','2022-10-31',432),(433,'root@localhost','2022-10-31',433),(434,'root@localhost','2022-10-31',434),(435,'root@localhost','2022-10-31',435),(436,'root@localhost','2022-10-31',436),(437,'root@localhost','2022-10-31',437),(438,'root@localhost','2022-10-31',438),(439,'root@localhost','2022-10-31',439),(440,'root@localhost','2022-10-31',440),(441,'root@localhost','2022-10-31',441),(442,'root@localhost','2022-10-31',442),(443,'root@localhost','2022-10-31',443),(444,'root@localhost','2022-10-31',444),(445,'root@localhost','2022-10-31',445),(446,'root@localhost','2022-10-31',446),(447,'root@localhost','2022-10-31',447),(448,'root@localhost','2022-10-31',448),(449,'root@localhost','2022-10-31',449),(450,'root@localhost','2022-10-31',450),(451,'root@localhost','2022-10-31',451),(452,'root@localhost','2022-10-31',452),(453,'root@localhost','2022-10-31',453),(454,'root@localhost','2022-10-31',454),(455,'root@localhost','2022-10-31',455),(456,'root@localhost','2022-10-31',456),(457,'root@localhost','2022-10-31',457),(458,'root@localhost','2022-10-31',458),(459,'root@localhost','2022-10-31',459),(460,'root@localhost','2022-10-31',460),(461,'root@localhost','2022-10-31',461),(462,'root@localhost','2022-10-31',462),(463,'root@localhost','2022-10-31',463),(464,'root@localhost','2022-10-31',464),(465,'root@localhost','2022-10-31',465),(466,'root@localhost','2022-10-31',466),(467,'root@localhost','2022-10-31',467),(468,'root@localhost','2022-10-31',468),(469,'root@localhost','2022-10-31',469),(470,'root@localhost','2022-10-31',470),(471,'root@localhost','2022-10-31',471),(472,'root@localhost','2022-10-31',472),(473,'root@localhost','2022-10-31',473),(474,'root@localhost','2022-10-31',474),(475,'root@localhost','2022-10-31',475),(476,'root@localhost','2022-10-31',476),(477,'root@localhost','2022-10-31',477),(478,'root@localhost','2022-10-31',478),(479,'root@localhost','2022-10-31',479),(480,'root@localhost','2022-10-31',480),(481,'root@localhost','2022-10-31',481),(482,'root@localhost','2022-10-31',482),(483,'root@localhost','2022-10-31',483),(484,'root@localhost','2022-10-31',484),(485,'root@localhost','2022-10-31',485),(486,'root@localhost','2022-10-31',486),(487,'root@localhost','2022-10-31',487),(488,'root@localhost','2022-10-31',488),(489,'root@localhost','2022-10-31',489),(490,'root@localhost','2022-10-31',490),(491,'root@localhost','2022-10-31',491),(492,'root@localhost','2022-10-31',492),(493,'root@localhost','2022-10-31',493),(494,'root@localhost','2022-10-31',494),(495,'root@localhost','2022-10-31',495),(496,'root@localhost','2022-10-31',496),(497,'root@localhost','2022-10-31',497),(498,'root@localhost','2022-10-31',498),(499,'root@localhost','2022-10-31',499),(500,'root@localhost','2022-10-31',500);
/*!40000 ALTER TABLE `auditoria_tickets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `autos`
--

DROP TABLE IF EXISTS `autos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `autos` (
  `id_auto` int NOT NULL AUTO_INCREMENT,
  `marca` varchar(45) NOT NULL,
  `modelo` varchar(45) NOT NULL,
  `duenio` int NOT NULL,
  PRIMARY KEY (`id_auto`),
  KEY `duenio` (`duenio`),
  CONSTRAINT `autos_ibfk_1` FOREIGN KEY (`duenio`) REFERENCES `clientes` (`id_cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=151 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `autos`
--

LOCK TABLES `autos` WRITE;
/*!40000 ALTER TABLE `autos` DISABLE KEYS */;
INSERT INTO `autos` VALUES (1,'Volkswagen','Passat',25),(2,'BMW','Z3',49),(3,'Acura','Vigor',80),(4,'Cadillac','DeVille',49),(5,'Pontiac','Torrent',12),(6,'Dodge','Durango',4),(7,'Mitsubishi','Challenger',88),(8,'Ford','Escape',72),(9,'Chrysler','Crossfire',88),(10,'Suzuki','XL-7',5),(11,'Mitsubishi','Outlander',96),(12,'Jeep','Grand Cherokee',10),(13,'Isuzu','Amigo',28),(14,'Dodge','Grand Caravan',65),(15,'Mazda','Tribute',64),(16,'Mitsubishi','Raider',89),(18,'Volkswagen','Golf',46),(19,'Oldsmobile','Cutlass Supreme',29),(20,'Honda','S2000',98),(21,'Rolls-Royce','Phantom',68),(22,'Scion','xD',61),(23,'Suzuki','Sidekick',2),(24,'Oldsmobile','98',57),(25,'Ford','Aspire',65),(26,'Acura','SLX',65),(27,'Honda','Accord',74),(28,'Ford','Focus',54),(29,'Ford','F-Series',71),(30,'Ford','Escort ZX2',93),(31,'Dodge','Dakota',48),(32,'Jeep','Liberty',32),(33,'Suzuki','Equator',20),(34,'Geo','Tracker',78),(35,'Chevrolet','Camaro',14),(36,'Dodge','Ram 1500',6),(37,'Chevrolet','Prizm',48),(38,'Subaru','Outback Sport',28),(39,'Volkswagen','riolet',78),(40,'Oldsmobile','Cutlass Cruiser',8),(41,'Ford','Taurus',41),(42,'Maybach','57',97),(43,'Volkswagen','Touareg',48),(44,'Mazda','Navajo',35),(45,'Volkswagen','New Beetle',80),(46,'Toyota','Tercel',77),(47,'Nissan','Frontier',25),(48,'Mitsubishi','Mighty Max Macro',85),(49,'GMC','Yukon',85),(50,'Ford','F350',72),(51,'Chevrolet','Suburban 1500',58),(52,'Mitsubishi','Diamante',30),(53,'Audi','A8',14),(54,'Mercedes-Benz','600SEL',66),(55,'Ford','Windstar',24),(56,'Ford','Fusion',89),(57,'Infiniti','QX',68),(58,'Mitsubishi','Pajero',54),(59,'Mercedes-Benz','SLK-Class',72),(60,'GMC','Sierra 3500',77),(61,'Ford','F-Series',97),(62,'Mercedes-Benz','CLS-Class',41),(63,'Toyota','Land Cruiser',10),(64,'Audi','Quattro',83),(65,'Chevrolet','Camaro',60),(66,'BMW','7 Series',95),(67,'Buick','Coachbuilder',28),(68,'Porsche','Cayman',54),(69,'Volkswagen','Touareg',10),(70,'Acura','CL',62),(71,'GMC','Rally Wagon 3500',51),(72,'Dodge','Viper',91),(73,'Acura','TSX',3),(74,'Jeep','Grand Cherokee',37),(75,'Lotus','Esprit',5),(76,'Ford','Ranger',26),(77,'Oldsmobile','Alero',36),(78,'Kia','Rondo',7),(79,'Buick','Roadmaster',65),(80,'Lexus','LX',23),(81,'Chevrolet','Corvette',14),(82,'Chevrolet','Silverado 2500',80),(83,'BMW','3 Series',36),(84,'Porsche','911',28),(85,'Ferrari','430 Scuderia',57),(86,'Chrysler','Pacifica',39),(87,'Chevrolet','Cobalt',81),(88,'Chevrolet','Tracker',30),(89,'Mercedes-Benz','400SE',86),(90,'Acura','CL',50),(91,'Chevrolet','Monza',84),(92,'Porsche','968',41),(93,'Toyota','Camry',47),(94,'Mercury','Mountaineer',48),(95,'Ford','Ranger',18),(96,'Subaru','Legacy',29),(97,'Toyota','Matrix',16),(98,'GMC','Sonoma',66),(99,'Chevrolet','Corvette',14),(100,'Mazda','MX-5',68),(101,'Ford','LTD Crown Victoria',61),(102,'Cadillac','DeVille',71),(103,'Nissan','Maxima',44),(104,'GMC','Acadia',99),(105,'Hyundai','Excel',30),(106,'Dodge','Dakota Club',60),(107,'Volkswagen','Jetta',8),(108,'Bentley','Continental Super',92),(109,'Pontiac','Firebird',28),(110,'Chrysler','300',3),(111,'Toyota','Land Cruiser',80),(112,'Chevrolet','Impala SS',26),(113,'Volkswagen','Jetta',66),(114,'Nissan','Xterra',39),(115,'BMW','6 Series',10),(116,'Land Rover','Range Rover Sport',3),(117,'Ford','Thunderbird',66),(118,'Kia','Optima',45),(119,'Chevrolet','Venture',46),(120,'Volvo','XC60',77),(121,'Infiniti','QX',34),(122,'Mitsubishi','RVR',59),(123,'Pontiac','Montana',53),(124,'Dodge','Ram 2500',68),(125,'BMW','5 Series',92),(126,'Chevrolet','2500',4),(127,'Ford','F250',18),(128,'Ford','Explorer Sport Trac',37),(129,'Mercury','Villager',6),(130,'Isuzu','Oasis',15),(131,'Toyota','Highlander',65),(133,'Volvo','960',90),(134,'Ford','F450',13),(135,'Ford','F250',75),(136,'Ford','E150',63),(137,'Acura','CL',82),(138,'Audi','S4',59),(139,'Aston Martin','Virage',95),(140,'Jaguar','XK Series',74),(141,'Geo','Metro',75),(142,'Infiniti','IPL G',58),(143,'Volvo','S80',46),(144,'Ferrari','458 Italia',51),(145,'Mazda','RX-7',58),(146,'Ford','Excursion',42),(147,'Chevrolet','Express',59),(148,'Honda','Insight',72),(149,'Mazda','Protege',24),(150,'Suzuki','XL-7',6);
/*!40000 ALTER TABLE `autos` ENABLE KEYS */;
UNLOCK TABLES;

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
-- Table structure for table `servicios`
--

DROP TABLE IF EXISTS `servicios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `servicios` (
  `id_servicio` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(45) NOT NULL,
  `descripcion` text,
  `precio` float NOT NULL,
  PRIMARY KEY (`id_servicio`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `servicios`
--

LOCK TABLES `servicios` WRITE;
/*!40000 ALTER TABLE `servicios` DISABLE KEYS */;
INSERT INTO `servicios` VALUES (1,'Limpieza tapizado','Limpieza en profundidad de interiores y tapizados',2500),(2,'Cambio de piezas','intercambio de piezas del chasis',1000),(3,'Pulido tres pasos','Pulido en dos pasos mas un paso con Encerado',4000),(4,'Sacabollos','Servicio de sacabollos general',1000),(5,'Pulido dos pasos','Primer paso con rotativa y un segundo paso con roto-orbital',2000),(6,'Pintado de pieza','Retoques especificos de pintura',5000);
/*!40000 ALTER TABLE `servicios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tickets`
--

DROP TABLE IF EXISTS `tickets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tickets` (
  `id_ticket` int NOT NULL,
  `fecha` date NOT NULL,
  `descripcion` text,
  `auto_id` int NOT NULL,
  PRIMARY KEY (`id_ticket`),
  KEY `auto_id` (`auto_id`),
  CONSTRAINT `tickets_ibfk_1` FOREIGN KEY (`auto_id`) REFERENCES `autos` (`id_auto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tickets`
--

LOCK TABLES `tickets` WRITE;
/*!40000 ALTER TABLE `tickets` DISABLE KEYS */;
INSERT INTO `tickets` VALUES (1,'2022-05-16','in hac habitasse platea dictumst',142),(2,'2021-12-04','mattis odio donec',24),(3,'2021-10-23','mi',56),(4,'2022-03-19','est quam pharetra',105),(5,'2022-06-06','adipiscing',68),(6,'2021-06-20','blandit mi in',88),(7,'2022-07-01','at',3),(8,'2021-06-19','in consequat ut',28),(9,'2021-08-29','donec pharetra magna',14),(10,'2020-12-12','lacus',38),(11,'2021-08-18','felis fusce',34),(12,'2021-11-13','hac habitasse platea dictumst maecenas',46),(13,'2021-04-04','libero',24),(14,'2021-06-13','maecenas leo odio',30),(15,'2022-07-02','euismod scelerisque quam',112),(16,'2021-03-28','vel lectus in',40),(17,'2022-07-13','nulla elit ac nulla sed',134),(18,'2021-01-25','felis',148),(19,'2021-02-11','aenean fermentum donec',148),(20,'2021-06-16','aliquam',57),(21,'2021-01-17','quis turpis',65),(22,'2021-07-16','donec ut dolor',57),(23,'2022-08-04','habitasse platea dictumst etiam',23),(24,'2022-11-21','diam erat fermentum',90),(25,'2021-04-07','tempor',55),(26,'2022-05-17','morbi non lectus aliquam sit',16),(27,'2022-08-13','aliquet at',146),(28,'2022-11-12','massa',128),(29,'2022-03-24','nulla',88),(30,'2021-05-25','cubilia',147),(31,'2022-08-07','nisl',149),(32,'2022-01-05','adipiscing elit proin interdum mauris',101),(33,'2022-08-19','convallis nulla',149),(34,'2022-08-08','a suscipit nulla elit',29),(35,'2021-06-27','risus praesent lectus',71),(36,'2021-03-27','eget nunc donec quis orci',124),(37,'2022-09-11','nulla integer pede justo',27),(38,'2020-12-20','erat nulla tempus vivamus',106),(39,'2022-08-24','praesent blandit',83),(40,'2022-08-06','vivamus vel nulla eget',143),(41,'2021-04-02','nullam molestie nibh in lectus',77),(42,'2021-07-12','in ante vestibulum',1),(43,'2022-08-20','sed vel enim sit',33),(44,'2021-10-12','nisi',69),(45,'2021-09-17','vestibulum aliquet',4),(46,'2022-08-22','neque sapien placerat ante',5),(47,'2021-09-11','curae donec pharetra magna',74),(48,'2020-12-11','quam nec dui luctus rutrum',121),(49,'2022-03-16','commodo placerat praesent',144),(50,'2022-02-17','velit vivamus vel nulla eget',107),(51,'2020-12-29','pellentesque at nulla suspendisse',9),(52,'2020-12-09','justo etiam',53),(53,'2021-08-10','lobortis ligula sit',15),(54,'2022-08-24','aenean',125),(55,'2021-06-26','mauris enim leo',49),(56,'2021-09-23','lobortis',148),(57,'2022-11-04','aenean lectus pellentesque',32),(58,'2022-10-14','aliquet maecenas leo',71),(59,'2022-01-14','viverra',26),(60,'2022-11-30','ac nibh fusce lacus',94),(61,'2022-08-26','nullam porttitor lacus at turpis',108),(62,'2021-02-21','elit proin interdum mauris non',125),(63,'2021-04-06','ullamcorper augue a suscipit',119),(64,'2022-08-19','ut massa',134),(65,'2021-12-13','nibh in hac habitasse',68),(66,'2022-01-13','porttitor id consequat in consequat',18),(67,'2022-02-13','dis parturient montes',11),(68,'2021-02-23','sem praesent id massa id',113),(69,'2022-05-24','ante vel ipsum praesent',58),(70,'2020-12-20','sem mauris laoreet',27),(71,'2020-12-26','eget',71),(72,'2022-10-12','semper sapien a',19),(73,'2021-03-10','metus aenean fermentum',150),(74,'2021-07-19','dictumst aliquam augue',124),(75,'2021-05-26','justo aliquam quis',52),(76,'2021-01-05','neque vestibulum eget vulputate ut',32),(77,'2022-11-22','mauris viverra diam',77),(78,'2022-05-12','etiam pretium iaculis',35),(79,'2022-07-28','amet',87),(80,'2021-08-05','aenean fermentum donec',36),(81,'2020-12-10','nunc purus phasellus',37),(82,'2022-07-13','eget tempus vel',110),(83,'2022-11-14','lacus at turpis donec',85),(84,'2022-08-03','cubilia curae',86),(85,'2022-05-14','amet diam in magna bibendum',57),(86,'2021-11-22','vestibulum ac est lacinia',95),(87,'2022-10-22','imperdiet',122),(88,'2022-11-13','consectetuer adipiscing',20),(89,'2022-07-22','id consequat',148),(90,'2021-09-25','rhoncus aliquam lacus',78),(91,'2021-08-11','tincidunt nulla',100),(92,'2022-02-23','ultricies eu nibh quisque id',124),(93,'2021-03-21','molestie',98),(94,'2021-12-28','aliquet maecenas',62),(95,'2022-07-31','venenatis turpis enim',9),(96,'2021-08-27','elit sodales scelerisque mauris sit',121),(97,'2022-09-19','commodo vulputate justo in blandit',86),(98,'2021-10-01','luctus',84),(99,'2022-11-29','pretium iaculis justo',113),(100,'2022-04-22','venenatis non sodales',16),(101,'2021-02-08','rutrum nulla tellus in',7),(102,'2021-08-27','metus sapien ut nunc vestibulum',134),(103,'2022-04-14','justo in',116),(104,'2021-12-31','morbi a ipsum',104),(105,'2022-11-17','praesent blandit',15),(106,'2022-03-02','varius nulla facilisi cras',26),(107,'2021-04-08','morbi ut odio cras mi',114),(108,'2022-06-25','pulvinar',82),(109,'2021-01-21','justo lacinia eget tincidunt eget',121),(110,'2021-04-03','sapien dignissim vestibulum vestibulum',48),(111,'2021-05-06','augue aliquam erat volutpat',45),(112,'2022-03-16','ut volutpat',93),(113,'2022-05-27','sed tristique in tempus',21),(114,'2020-12-30','scelerisque mauris sit amet',61),(115,'2021-09-08','accumsan tortor',1),(116,'2022-01-10','ornare imperdiet sapien',136),(117,'2022-05-16','magna vulputate luctus cum sociis',61),(118,'2022-03-10','platea dictumst aliquam augue quam',32),(119,'2021-08-26','interdum',10),(120,'2021-08-20','tincidunt eu felis fusce posuere',71),(121,'2021-05-04','dui vel sem',40),(122,'2022-04-02','maecenas tristique est',24),(123,'2022-06-22','in hac habitasse platea',84),(124,'2020-12-24','libero convallis',73),(125,'2022-04-14','rhoncus dui',144),(126,'2022-11-08','quam',10),(127,'2022-06-20','urna ut tellus',92),(128,'2021-01-28','augue',130),(129,'2021-02-28','orci luctus et ultrices',37),(130,'2021-04-06','aenean auctor',79),(131,'2022-10-31','in porttitor pede',11),(132,'2021-11-02','consectetuer',93),(133,'2021-05-12','et ultrices posuere',128),(134,'2021-11-06','nisi at nibh in hac',34),(135,'2022-04-21','molestie nibh in lectus',92),(136,'2022-10-23','velit eu est',130),(137,'2022-11-07','in porttitor pede justo',113),(138,'2022-04-18','in felis donec',58),(139,'2021-10-22','ut blandit non',26),(140,'2022-01-26','posuere cubilia curae nulla',138),(141,'2021-08-30','habitasse platea dictumst morbi',125),(142,'2022-05-05','libero nullam sit',117),(143,'2021-02-07','diam neque vestibulum eget',48),(144,'2021-10-23','eu orci mauris lacinia',84),(145,'2021-07-30','nam dui proin leo',108),(146,'2022-07-25','lacus morbi',86),(147,'2022-04-01','tempus',69),(148,'2021-11-24','ante',47),(149,'2022-08-06','sapien urna pretium nisl',129),(150,'2021-01-07','amet nunc viverra dapibus',92),(151,'2021-10-29','ultrices',138),(152,'2022-10-10','vehicula consequat morbi',89),(153,'2021-02-25','nunc viverra',27),(154,'2021-06-12','metus',113),(155,'2021-08-29','rutrum at',22),(156,'2021-06-22','sapien placerat ante nulla',129),(157,'2021-03-11','nulla justo aliquam quis turpis',57),(158,'2022-03-18','sed',148),(159,'2022-06-28','interdum in',21),(160,'2021-12-14','mauris lacinia sapien quis',66),(161,'2021-09-13','amet',6),(162,'2021-04-08','ac est lacinia nisi venenatis',100),(163,'2021-01-14','lectus in',113),(164,'2022-08-20','nisl nunc nisl duis bibendum',114),(165,'2021-03-21','quis orci nullam molestie',76),(166,'2021-09-25','metus aenean fermentum',141),(167,'2021-05-28','arcu sed augue aliquam erat',62),(168,'2021-03-22','lectus in',40),(169,'2022-09-08','mauris',119),(170,'2022-08-30','felis sed interdum venenatis',133),(171,'2021-08-07','vel enim sit amet nunc',83),(172,'2020-12-04','cursus vestibulum proin eu mi',49),(173,'2022-09-21','natoque penatibus et magnis',102),(174,'2022-06-13','rutrum',52),(175,'2021-06-24','quisque ut',148),(176,'2020-12-27','massa',12),(177,'2022-04-21','diam id ornare imperdiet',136),(178,'2022-02-26','pede malesuada in imperdiet',24),(179,'2022-11-25','in hac habitasse platea dictumst',8),(180,'2021-09-21','nam tristique tortor eu',116),(181,'2021-08-20','pellentesque',26),(182,'2020-12-22','at turpis',120),(183,'2021-06-05','nulla elit ac nulla',56),(184,'2021-11-05','erat quisque',71),(185,'2022-03-24','risus dapibus augue',142),(186,'2021-06-02','eget eleifend luctus',125),(187,'2022-04-23','ipsum',71),(188,'2021-09-14','metus',90),(189,'2020-12-24','vestibulum',81),(190,'2022-02-26','bibendum',54),(191,'2021-04-12','luctus',59),(192,'2022-06-22','dolor vel est donec odio',100),(193,'2021-04-20','ante ipsum primis',105),(194,'2022-10-17','id turpis integer aliquet',135),(195,'2021-04-04','a',36),(196,'2021-10-22','at feugiat non pretium quis',134),(197,'2021-06-12','vitae quam suspendisse potenti',49),(198,'2022-07-20','adipiscing elit',63),(199,'2022-04-27','nulla mollis',112),(200,'2022-02-11','leo',136),(201,'2022-08-20','sit amet',143),(202,'2020-12-06','sit',102),(203,'2021-06-26','fusce posuere felis sed lacus',43),(204,'2022-10-08','amet eros suspendisse accumsan tortor',101),(205,'2022-09-11','non lectus aliquam',86),(206,'2021-09-27','morbi',143),(207,'2021-03-09','nisl',106),(208,'2020-12-19','sed sagittis',147),(209,'2021-08-26','massa id lobortis',82),(210,'2022-09-21','phasellus id sapien in',88),(211,'2022-01-22','turpis a pede',70),(212,'2022-08-20','justo in',113),(213,'2021-01-15','nisl aenean',2),(214,'2021-01-19','donec',98),(215,'2022-08-20','ut dolor morbi vel lectus',33),(216,'2022-03-12','mauris eget massa tempor',69),(217,'2021-03-20','odio',134),(218,'2022-07-12','sollicitudin vitae',13),(219,'2021-08-30','vel ipsum praesent blandit',113),(220,'2022-08-04','dictumst aliquam',120),(221,'2021-05-04','dictumst',10),(222,'2021-08-29','aliquam convallis nunc proin',56),(223,'2021-03-27','fusce',68),(224,'2021-02-08','posuere cubilia curae nulla dapibus',38),(225,'2021-07-10','adipiscing elit',113),(226,'2022-02-22','elementum ligula vehicula',120),(227,'2021-11-13','a pede posuere nonummy',70),(228,'2021-07-27','cras pellentesque volutpat',101),(229,'2022-04-06','ullamcorper augue a',12),(230,'2022-03-12','donec posuere',58),(231,'2021-06-08','amet diam in',117),(232,'2021-04-11','lorem vitae mattis nibh ligula',79),(233,'2021-02-03','justo morbi',52),(234,'2022-09-08','posuere metus vitae ipsum aliquam',75),(235,'2022-03-17','parturient montes nascetur',109),(236,'2022-03-28','lectus vestibulum quam sapien varius',27),(237,'2021-01-19','augue vel accumsan',76),(238,'2020-12-26','quam pede lobortis ligula',75),(239,'2021-10-04','sapien sapien non mi',140),(240,'2022-08-02','in hac habitasse platea dictumst',90),(241,'2021-01-28','orci',150),(242,'2022-06-27','in eleifend quam a',46),(243,'2022-02-26','lacus',46),(244,'2022-02-16','blandit nam nulla integer',15),(245,'2021-10-05','pellentesque volutpat dui maecenas',109),(246,'2021-06-26','duis faucibus accumsan odio curabitur',68),(247,'2022-03-23','lectus suspendisse potenti in',108),(248,'2022-01-30','nulla quisque arcu',54),(249,'2021-09-23','nunc purus',101),(250,'2022-11-05','at ipsum ac tellus',42),(251,'2021-07-19','semper interdum',51),(252,'2021-07-29','rhoncus',18),(253,'2022-01-21','magna vulputate luctus',65),(254,'2021-04-07','amet nulla quisque arcu libero',144),(255,'2022-06-02','gravida',119),(256,'2021-01-30','elementum eu interdum eu tincidunt',96),(257,'2021-09-09','viverra pede ac diam cras',90),(258,'2021-01-12','mollis molestie lorem',114),(259,'2022-02-01','donec posuere',84),(260,'2022-08-13','elit sodales scelerisque',8),(261,'2021-12-20','ultrices libero non mattis pulvinar',20),(262,'2022-07-20','cras',86),(263,'2022-03-09','posuere cubilia curae',119),(264,'2021-07-27','nulla nisl',87),(265,'2022-07-09','montes nascetur ridiculus',150),(266,'2021-06-23','pede lobortis ligula sit amet',22),(267,'2022-10-07','diam nam',15),(268,'2021-06-27','metus sapien',49),(269,'2022-08-05','in libero',90),(270,'2022-08-24','leo pellentesque ultrices',76),(271,'2022-01-27','justo in',150),(272,'2022-01-23','sit',69),(273,'2022-07-21','arcu sed augue',97),(274,'2022-06-22','ridiculus',129),(275,'2022-01-06','aenean auctor gravida sem',137),(276,'2022-01-19','integer',138),(277,'2022-06-17','magna',122),(278,'2022-01-05','consequat ut',66),(279,'2021-11-03','eu magna vulputate luctus',19),(280,'2022-03-01','sapien',43),(281,'2021-04-14','nullam varius nulla facilisi cras',62),(282,'2020-12-25','tristique tortor eu',26),(283,'2021-03-27','dapibus at',55),(284,'2022-02-21','eget semper',26),(285,'2021-06-25','ipsum aliquam non mauris morbi',71),(286,'2020-12-10','quis turpis eget elit sodales',13),(287,'2021-05-27','consequat',85),(288,'2022-02-05','eget tincidunt',129),(289,'2022-07-14','magna vulputate luctus cum sociis',57),(290,'2022-07-18','volutpat in',16),(291,'2021-12-24','quis orci eget',91),(292,'2020-12-23','vel lectus in quam',99),(293,'2022-11-09','vestibulum eget vulputate ut ultrices',58),(294,'2021-01-22','in hac',139),(295,'2021-09-28','pellentesque',149),(296,'2022-08-01','ligula sit',2),(297,'2021-03-16','duis faucibus accumsan odio',136),(298,'2022-01-20','mi',133),(299,'2022-10-24','dolor',121),(300,'2022-09-23','tempor',94),(301,'2021-12-01','nulla nisl nunc',119),(302,'2022-06-12','nisl nunc nisl duis',38),(303,'2021-12-29','sapien',46),(304,'2022-06-18','nisi vulputate nonummy maecenas',29),(305,'2022-05-13','massa tempor convallis',123),(306,'2021-06-18','ultrices posuere',85),(308,'2022-09-23','pretium iaculis',125),(309,'2021-10-07','libero',129),(310,'2021-04-06','non sodales sed',145),(311,'2021-11-11','sagittis sapien cum sociis natoque',127),(312,'2021-08-29','sodales sed',116),(313,'2021-05-27','potenti',20),(314,'2022-07-11','tristique tortor',1),(315,'2022-03-21','vestibulum',13),(316,'2020-12-30','sollicitudin',102),(317,'2022-05-16','at',1),(318,'2021-03-22','a',71),(319,'2021-08-09','quis',21),(320,'2021-04-14','ut rhoncus aliquet pulvinar sed',46),(321,'2021-06-08','nulla',71),(322,'2021-04-08','ac tellus semper interdum mauris',90),(323,'2021-05-13','viverra',50),(324,'2022-11-14','morbi quis tortor id',66),(325,'2021-08-01','vehicula condimentum curabitur in',120),(326,'2022-08-13','ultrices mattis odio donec',106),(327,'2021-06-25','ligula vehicula',120),(328,'2021-04-20','libero non',42),(329,'2021-05-21','justo lacinia eget',142),(330,'2022-05-31','ultrices posuere cubilia curae',144),(331,'2021-10-31','varius nulla facilisi cras non',21),(332,'2022-04-19','leo odio porttitor',138),(333,'2022-01-27','posuere cubilia curae duis',86),(334,'2021-05-09','et magnis dis',144),(335,'2022-10-12','lorem id ligula',58),(336,'2021-09-17','nam ultrices libero',54),(337,'2022-09-25','maecenas tristique est et tempus',47),(338,'2021-05-13','in lectus pellentesque at nulla',43),(339,'2022-06-03','vivamus vel nulla eget',120),(340,'2021-04-26','blandit non interdum in ante',88),(341,'2022-05-08','quis',59),(342,'2022-08-07','augue vestibulum rutrum rutrum neque',24),(343,'2021-01-08','consequat metus sapien ut',28),(344,'2021-02-01','tortor risus dapibus',5),(345,'2021-06-08','enim in tempor',117),(346,'2022-10-18','habitasse platea dictumst aliquam augue',80),(347,'2022-07-24','rhoncus',80),(348,'2021-07-20','enim leo rhoncus',14),(349,'2021-07-28','convallis nulla neque libero convallis',113),(350,'2022-09-25','neque vestibulum eget',24),(351,'2022-08-14','quam',68),(352,'2021-05-27','nisl venenatis',23),(353,'2021-05-21','vivamus',12),(354,'2022-10-06','maecenas tincidunt lacus',65),(355,'2022-03-08','sapien quis libero nullam sit',2),(356,'2021-09-22','maecenas',89),(357,'2021-12-12','duis bibendum',141),(358,'2022-08-15','in porttitor pede justo',45),(359,'2022-03-24','duis bibendum felis sed',117),(360,'2022-02-25','mauris morbi non lectus',96),(361,'2021-06-22','massa id nisl',124),(362,'2021-05-10','in quis',143),(363,'2022-04-25','molestie',47),(364,'2022-10-27','libero convallis',8),(365,'2022-05-08','volutpat convallis morbi',23),(366,'2022-03-03','erat curabitur gravida nisi',22),(367,'2021-12-21','magna ac consequat',53),(368,'2022-07-23','cum',92),(369,'2022-01-26','eget',141),(370,'2021-05-01','felis fusce posuere felis',93),(371,'2022-08-04','nulla integer',106),(372,'2021-01-16','sit amet justo',62),(373,'2020-12-28','porttitor id',66),(374,'2021-11-02','suscipit ligula in lacus curabitur',85),(375,'2022-09-22','amet diam in magna',32),(376,'2022-08-06','tristique est',4),(377,'2022-05-14','vestibulum eget',128),(378,'2021-05-29','euismod',122),(379,'2021-06-24','augue vel accumsan tellus',32),(380,'2022-04-26','augue luctus tincidunt',92),(381,'2022-05-22','in hac',131),(382,'2022-10-12','et eros vestibulum ac est',70),(383,'2022-07-06','mattis odio donec',111),(384,'2021-01-27','sit amet justo',129),(385,'2022-09-05','velit eu est congue elementum',147),(386,'2021-11-19','diam erat',80),(387,'2021-06-01','primis in faucibus orci luctus',29),(388,'2022-08-10','magna vulputate',141),(389,'2021-12-23','gravida nisi',9),(390,'2022-04-08','potenti',41),(391,'2022-10-16','non quam nec dui luctus',134),(392,'2022-08-16','in hac habitasse platea dictumst',60),(393,'2022-02-12','bibendum morbi',119),(394,'2021-11-17','sit amet consectetuer adipiscing elit',78),(395,'2022-01-21','massa id nisl venenatis',117),(396,'2021-01-07','justo morbi ut odio',74),(397,'2021-01-22','consequat lectus in est',77),(399,'2022-10-04','justo',81),(400,'2021-05-28','morbi',119),(401,'2021-11-22','sociis',50),(402,'2022-07-03','dictumst maecenas ut massa quis',63),(403,'2022-01-09','ipsum ac tellus semper interdum',117),(404,'2021-10-09','dis parturient montes nascetur ridiculus',42),(406,'2022-09-19','morbi non quam',79),(407,'2022-07-03','molestie lorem',11),(408,'2022-05-01','pede venenatis',56),(409,'2021-02-22','in quis justo',46),(410,'2021-12-29','ornare consequat lectus in est',101),(411,'2022-06-30','ut',139),(412,'2022-09-30','maecenas tristique est',138),(413,'2022-09-10','consequat lectus in est',94),(414,'2021-02-03','lobortis',22),(415,'2022-01-31','quam turpis',4),(416,'2022-11-02','fermentum justo nec condimentum neque',126),(417,'2021-11-12','platea dictumst morbi',31),(418,'2022-06-06','donec dapibus duis',22),(419,'2021-06-02','viverra diam vitae quam suspendisse',89),(420,'2022-10-09','sit amet sem',74),(421,'2021-01-05','platea dictumst',149),(422,'2022-07-13','convallis morbi odio odio',66),(423,'2022-08-13','eleifend donec ut dolor',95),(424,'2022-02-09','in leo maecenas pulvinar',8),(425,'2022-11-13','ultrices',20),(426,'2022-03-20','in',48),(427,'2021-11-02','lectus aliquam sit amet diam',9),(428,'2021-02-25','arcu adipiscing molestie hendrerit at',16),(429,'2021-12-11','lacinia erat',23),(430,'2021-02-23','magnis dis parturient montes nascetur',31),(431,'2021-05-09','augue aliquam erat',9),(432,'2021-04-06','dui',69),(433,'2021-09-07','volutpat',76),(434,'2021-10-29','nulla nunc purus phasellus in',88),(435,'2022-07-07','lacus morbi sem mauris laoreet',101),(436,'2021-05-01','placerat ante nulla',130),(437,'2022-05-14','ligula pellentesque',108),(438,'2021-05-02','sapien iaculis congue',13),(439,'2022-04-21','ultrices erat tortor sollicitudin',69),(440,'2021-02-07','purus sit amet',84),(441,'2022-02-08','sed interdum venenatis',70),(442,'2021-04-15','ridiculus mus vivamus vestibulum',11),(443,'2021-07-23','ornare',108),(444,'2021-03-23','cubilia',28),(445,'2022-08-31','vel enim sit',85),(446,'2021-11-01','pellentesque viverra pede ac diam',8),(447,'2022-06-02','vitae consectetuer eget rutrum at',71),(448,'2022-08-23','orci luctus et',118),(449,'2021-09-05','risus',94),(450,'2022-02-17','dolor quis odio',92),(451,'2021-09-26','purus sit amet nulla',148),(452,'2021-09-01','consectetuer',131),(453,'2022-09-13','sit amet consectetuer adipiscing elit',91),(454,'2022-10-19','dictumst etiam',136),(455,'2022-11-27','lorem quisque ut erat curabitur',14),(456,'2021-07-11','sapien',104),(457,'2021-10-25','pede ullamcorper augue',94),(458,'2022-05-25','nulla',105),(459,'2022-08-15','aliquet pulvinar sed',6),(460,'2021-04-04','eu',80),(461,'2021-05-08','nulla facilisi cras',108),(462,'2021-05-08','duis',125),(463,'2021-02-12','eget tincidunt eget',52),(464,'2021-03-21','duis at velit',76),(465,'2022-07-01','viverra',32),(466,'2021-07-03','accumsan',115),(467,'2021-10-07','nunc commodo placerat',73),(468,'2021-11-13','eget',108),(469,'2022-09-21','nunc rhoncus',104),(470,'2021-10-26','est',89),(471,'2021-09-15','lacus',57),(472,'2021-11-27','commodo vulputate justo in blandit',82),(473,'2022-07-24','hac habitasse',57),(474,'2021-02-13','tempus sit amet sem fusce',81),(475,'2021-02-15','aliquet pulvinar',2),(476,'2021-06-05','maecenas',125),(477,'2021-05-07','nec',68),(478,'2021-10-15','id',36),(479,'2022-08-21','varius nulla',30),(480,'2021-02-12','orci',78),(481,'2022-05-16','dictumst etiam faucibus cursus',143),(482,'2022-10-15','turpis integer aliquet massa id',81),(483,'2022-01-03','porttitor pede',150),(484,'2021-03-09','id nisl venenatis lacinia aenean',26),(485,'2021-12-23','eleifend quam',78),(486,'2021-07-23','vestibulum quam sapien varius',74),(487,'2021-09-28','cubilia curae',11),(488,'2021-07-23','massa quis augue',66),(489,'2022-06-20','tortor quis turpis sed',139),(490,'2021-01-25','lectus aliquam sit amet diam',145),(491,'2022-09-10','suspendisse potenti cras',141),(492,'2022-11-21','dolor',126),(493,'2022-11-22','sed',45),(494,'2022-11-20','posuere',14),(495,'2021-02-01','massa volutpat convallis morbi odio',32),(496,'2021-09-14','blandit',87),(497,'2022-01-26','cras pellentesque volutpat dui maecenas',55),(498,'2022-03-06','ligula sit amet eleifend pede',129),(499,'2022-09-18','pulvinar',62),(500,'2022-07-22','fusce consequat nulla nisl nunc',26);
/*!40000 ALTER TABLE `tickets` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `tg_auditoria_tickets` AFTER INSERT ON `tickets` FOR EACH ROW INSERT INTO `auditoria_tickets`(`id`,`usuario`,`fecha`,`ticket_id`)
			VALUES(null, current_user(), now(), new.id_ticket) */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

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
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2022-11-09 19:39:44
