-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: focinhobicovet
-- ------------------------------------------------------
-- Server version	9.1.0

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
-- Table structure for table `aplicacaovacina`
--

DROP TABLE IF EXISTS `aplicacaovacina`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aplicacaovacina` (
  `idAplicacaoVacina` int NOT NULL AUTO_INCREMENT,
  `data_aplicacao` datetime DEFAULT NULL,
  `dose_1_reforco` varchar(45) DEFAULT NULL,
  `proxima_dose` datetime DEFAULT NULL,
  `Animal_idAnimal` int DEFAULT NULL,
  `Animal_Tutor_idTutor` int DEFAULT NULL,
  `Veterinario_idVeterinario` int DEFAULT NULL,
  `Vacina_idVacina` int DEFAULT NULL,
  PRIMARY KEY (`idAplicacaoVacina`),
  KEY `Animal_idAnimal` (`Animal_idAnimal`),
  KEY `Animal_Tutor_idTutor` (`Animal_Tutor_idTutor`),
  KEY `Veterinario_idVeterinario` (`Veterinario_idVeterinario`)
) ENGINE=MyISAM AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aplicacaovacina`
--

LOCK TABLES `aplicacaovacina` WRITE;
/*!40000 ALTER TABLE `aplicacaovacina` DISABLE KEYS */;
INSERT INTO `aplicacaovacina` VALUES (1,'2024-08-01 09:00:00','1ª Dose','2024-09-01 09:00:00',1,1,1,1),(2,'2024-08-02 10:00:00','1ª Dose','2024-09-02 10:00:00',2,2,2,2),(3,'2024-08-03 11:00:00','Reforço','2024-09-03 11:00:00',3,3,3,3),(4,'2024-08-04 12:00:00','1ª Dose','2024-09-04 12:00:00',4,4,4,4),(5,'2024-08-05 13:00:00','Reforço','2024-09-05 13:00:00',5,5,5,5),(6,'2024-08-06 14:00:00','1ª Dose','2024-09-06 14:00:00',6,6,6,6),(7,'2024-08-07 15:00:00','1ª Dose','2024-09-07 15:00:00',7,7,7,7),(8,'2024-08-08 16:00:00','Reforço','2024-09-08 16:00:00',8,8,8,8),(9,'2024-08-09 17:00:00','1ª Dose','2024-09-09 17:00:00',9,9,9,9),(10,'2024-08-10 18:00:00','Reforço','2024-09-10 18:00:00',10,10,10,10),(11,'2024-08-11 09:00:00','1ª Dose','2024-09-11 09:00:00',11,11,11,11),(12,'2024-08-12 10:00:00','Reforço','2024-09-12 10:00:00',12,12,12,12),(13,'2024-08-13 11:00:00','1ª Dose','2024-09-13 11:00:00',13,13,13,13),(14,'2024-08-14 12:00:00','1ª Dose','2024-09-14 12:00:00',14,14,14,14),(15,'2024-08-15 13:00:00','Reforço','2024-09-15 13:00:00',15,15,15,15);
/*!40000 ALTER TABLE `aplicacaovacina` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-07  9:55:43
