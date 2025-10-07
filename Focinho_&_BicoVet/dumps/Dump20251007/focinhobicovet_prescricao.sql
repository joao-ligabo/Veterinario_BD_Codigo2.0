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
-- Table structure for table `prescricao`
--

DROP TABLE IF EXISTS `prescricao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prescricao` (
  `idPrescricao` int NOT NULL AUTO_INCREMENT,
  `medicamento` varchar(45) DEFAULT NULL,
  `dosagem` varchar(45) DEFAULT NULL,
  `instrucoes` varchar(200) DEFAULT NULL,
  `Consulta_idConsulta` int DEFAULT NULL,
  `Consulta_Animal_idAnimal` int DEFAULT NULL,
  `Consulta_Animal_Tutor_idTutor` int DEFAULT NULL,
  `Consulta_Veterinario_idVeterinario` int DEFAULT NULL,
  PRIMARY KEY (`idPrescricao`),
  KEY `Consulta_idConsulta` (`Consulta_idConsulta`),
  KEY `Consulta_Animal_idAnimal` (`Consulta_Animal_idAnimal`),
  KEY `Consulta_Animal_Tutor_idTutor` (`Consulta_Animal_Tutor_idTutor`),
  KEY `Consulta_Veterinario_idVeterinario` (`Consulta_Veterinario_idVeterinario`)
) ENGINE=MyISAM AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prescricao`
--

LOCK TABLES `prescricao` WRITE;
/*!40000 ALTER TABLE `prescricao` DISABLE KEYS */;
INSERT INTO `prescricao` VALUES (1,'Amoxicilina','1 comprimido/dia','Durante 7 dias',1,1,1,1),(2,'Dipirona','5 gotas','De 8 em 8 horas',2,2,2,2),(3,'Antibiótico X','1 ml','Aplicar IM',3,3,3,3),(4,'Omeprazol Pet','1 cápsula','Antes da refeição',4,4,4,4),(5,'Prednisona','1/2 comprimido','Durante 3 dias',5,5,5,5),(6,'Ração Gastro','-','Substituir dieta',6,6,6,6),(7,'Vermífugo','-','Aplicar reforço em 15 dias',7,7,7,7),(8,'Antialérgico','-','1 dose/dia',8,8,8,8),(9,'Xarope Canino','2ml','De 12 em 12 horas',9,9,9,9),(10,'Colírio','2 gotas','De 6 em 6 horas',10,10,10,10),(11,'Pomada','-','Aplicar na lesão',11,11,11,11),(12,'Suplemento','5ml','De 12 em 12 horas',12,12,12,12),(13,'Antipulgas','-','Aplicar na pele',13,13,13,13),(14,'Vitaminas','1 cápsula','Diária',14,14,14,14),(15,'Calmante','2 gotas','Antes de dormir',15,15,15,15);
/*!40000 ALTER TABLE `prescricao` ENABLE KEYS */;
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
