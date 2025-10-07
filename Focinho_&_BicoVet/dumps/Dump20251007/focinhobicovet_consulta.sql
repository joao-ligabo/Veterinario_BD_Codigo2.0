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
-- Table structure for table `consulta`
--

DROP TABLE IF EXISTS `consulta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `consulta` (
  `idConsulta` int NOT NULL AUTO_INCREMENT,
  `data` datetime DEFAULT NULL,
  `diagnostico` varchar(45) DEFAULT NULL,
  `observacao` varchar(45) DEFAULT NULL,
  `Animal_idAnimal` int DEFAULT NULL,
  `Animal_Tutor_idTutor` int DEFAULT NULL,
  `Veterinario_idVeterinario` int DEFAULT NULL,
  PRIMARY KEY (`idConsulta`),
  KEY `Animal_idAnimal` (`Animal_idAnimal`),
  KEY `Animal_Tutor_idTutor` (`Animal_Tutor_idTutor`),
  KEY `Veterinario_idVeterinario` (`Veterinario_idVeterinario`)
) ENGINE=MyISAM AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `consulta`
--

LOCK TABLES `consulta` WRITE;
/*!40000 ALTER TABLE `consulta` DISABLE KEYS */;
INSERT INTO `consulta` VALUES (1,'2025-02-10 10:30:00','Otite','Receitou antibiótico',1,1,1),(2,'2024-10-02 09:30:00','Virose felina','Receitou repouso',2,2,2),(3,'2024-10-03 14:00:00','Vacinação anual','Animal saudável',3,3,3),(4,'2024-10-04 15:00:00','Diarreia','Receitou dieta leve',4,4,4),(5,'2024-10-05 08:30:00','Alergia','Aplicado antialérgico',5,5,5),(6,'2024-10-06 10:15:00','Check-up','Sem alterações',6,6,6),(7,'2024-10-07 11:00:00','Vacina raiva','Aplicado reforço',7,7,7),(8,'2024-10-08 13:00:00','Otite','Repetiu antibiótico',8,8,8),(9,'2024-10-09 09:45:00','Vômito','Mudança de ração',9,9,9),(10,'2024-10-10 16:00:00','Vermifugação','Dose reforçada',10,10,10),(11,'2024-10-11 08:00:00','Pulgas','Aplicado antipulgas',11,11,11),(12,'2024-10-12 12:00:00','Consulta de rotina','Tudo certo',12,12,12),(13,'2024-10-13 14:30:00','Gengivite','Tratamento dentário',13,13,13),(14,'2024-10-14 15:30:00','Vacina','Reforço anual',14,14,14),(15,'2024-10-15 17:00:00','Tosse','Receitou xarope',15,15,15);
/*!40000 ALTER TABLE `consulta` ENABLE KEYS */;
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
