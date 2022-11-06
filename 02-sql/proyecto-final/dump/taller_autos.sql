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
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2022-11-06 17:42:27
