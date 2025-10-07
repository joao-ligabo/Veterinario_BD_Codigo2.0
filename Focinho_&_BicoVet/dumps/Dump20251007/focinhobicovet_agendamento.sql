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
-- Table structure for table `agendamento`
--

DROP TABLE IF EXISTS `agendamento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `agendamento` (
  `idAgendamento` int NOT NULL AUTO_INCREMENT,
  `data_hora` datetime DEFAULT NULL,
  `status` enum('pendente','confirmado','cancelado') DEFAULT NULL,
  `Animal_idAnimal` int DEFAULT NULL,
  `Animal_Tutor_idTutor` int DEFAULT NULL,
  `Veterinario_idVeterinario` int DEFAULT NULL,
  PRIMARY KEY (`idAgendamento`),
  KEY `Animal_idAnimal` (`Animal_idAnimal`),
  KEY `Animal_Tutor_idTutor` (`Animal_Tutor_idTutor`),
  KEY `Veterinario_idVeterinario` (`Veterinario_idVeterinario`)
) ENGINE=MyISAM AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `agendamento`
--

LOCK TABLES `agendamento` WRITE;
/*!40000 ALTER TABLE `agendamento` DISABLE KEYS */;
INSERT INTO `agendamento` VALUES (1,'2024-09-10 09:00:00','confirmado',1,1,1),(2,'2024-09-11 10:00:00','pendente',2,2,2),(3,'2024-09-12 11:00:00','cancelado',3,3,3),(4,'2024-09-13 14:00:00','confirmado',4,4,4),(5,'2024-09-14 15:00:00','confirmado',5,5,5),(6,'2024-09-15 08:00:00','pendente',6,6,6),(7,'2024-09-16 09:30:00','confirmado',7,7,7),(8,'2024-09-17 10:30:00','confirmado',8,8,8),(9,'2024-09-18 11:30:00','pendente',9,9,9),(10,'2024-09-19 12:00:00','cancelado',10,10,10),(11,'2024-09-20 14:30:00','confirmado',11,11,11),(12,'2024-09-21 15:30:00','confirmado',12,12,12),(13,'2024-09-22 16:30:00','pendente',13,13,13),(14,'2024-09-23 17:00:00','cancelado',14,14,14),(15,'2024-09-24 18:00:00','confirmado',15,15,15);
/*!40000 ALTER TABLE `agendamento` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-07  9:55:44
