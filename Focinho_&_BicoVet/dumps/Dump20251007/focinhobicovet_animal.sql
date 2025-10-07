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
-- Table structure for table `animal`
--

DROP TABLE IF EXISTS `animal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `animal` (
  `idAnimal` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(200) NOT NULL,
  `especie` varchar(45) DEFAULT NULL,
  `raca` varchar(45) DEFAULT NULL,
  `sexo` varchar(45) DEFAULT NULL,
  `Tutor_idTutor` int DEFAULT NULL,
  `data_nascimento` date DEFAULT NULL,
  PRIMARY KEY (`idAnimal`),
  KEY `Tutor_idTutor` (`Tutor_idTutor`)
) ENGINE=MyISAM AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `animal`
--

LOCK TABLES `animal` WRITE;
/*!40000 ALTER TABLE `animal` DISABLE KEYS */;
INSERT INTO `animal` VALUES (1,'Rex','Cachorro','Labrador','Macho',1,NULL),(2,'Mimi','Gato','Siamês','Fêmea',2,NULL),(3,'Thor','Cachorro','Pastor Alemão','Macho',3,NULL),(4,'Luna','Gato','Persa','Fêmea',4,NULL),(5,'Bidu','Cachorro','Poodle','Macho',5,NULL),(6,'Nina','Cachorro','Golden Retriever','Fêmea',6,NULL),(7,'Tico','Pássaro','Calopsita','Macho',7,NULL),(8,'Mel','Cachorro','Beagle','Fêmea',8,NULL),(9,'Bob','Cachorro','Bulldog','Macho',9,NULL),(10,'Frajola','Gato','Vira-lata','Macho',10,NULL),(11,'Lili','Gato','Angorá','Fêmea',11,NULL),(12,'Tobias','Cachorro','Husky Siberiano','Macho',12,NULL),(13,'Amora','Gato','Maine Coon','Fêmea',13,NULL),(14,'Spike','Cachorro','Rottweiler','Macho',14,NULL),(15,'Dora','Cachorro','Shih Tzu','Fêmea',15,NULL);
/*!40000 ALTER TABLE `animal` ENABLE KEYS */;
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
