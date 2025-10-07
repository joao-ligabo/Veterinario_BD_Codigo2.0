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
-- Table structure for table `tutor`
--

DROP TABLE IF EXISTS `tutor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tutor` (
  `idTutor` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(150) NOT NULL,
  `cpf` varchar(20) DEFAULT NULL,
  `telefone` varchar(30) DEFAULT NULL,
  `endereco` varchar(200) DEFAULT NULL,
  `email` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`idTutor`)
) ENGINE=MyISAM AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tutor`
--

LOCK TABLES `tutor` WRITE;
/*!40000 ALTER TABLE `tutor` DISABLE KEYS */;
INSERT INTO `tutor` VALUES (1,'Carlos Pereira','123.456.789-00','(12) 98888-2233','Rua das Flores, 45','carlos.p@gmail.com'),(2,'Maria Souza','987.654.321-00','(12) 98777-1122','Av. Brasil, 101','maria.souza@gmail.com'),(3,'João Almeida','111.222.333-44','(12) 98666-3344','Rua João XXIII, 99','joao.almeida@hotmail.com'),(4,'Ana Ribeiro','222.333.444-55','(12) 98555-6677','Rua Bela Vista, 123','ana.rib@gmail.com'),(5,'Luiz Martins','333.444.555-66','(12) 98444-7788','Rua Rio Negro, 58','luiz.martins@gmail.com'),(6,'Patrícia Lima','444.555.666-77','(12) 98333-8899','Av. Central, 404','pat.lima@yahoo.com'),(7,'Bruno Oliveira','555.666.777-88','(12) 98222-7788','Rua dos Ipês, 10','bruno.oli@gmail.com'),(8,'Fernanda Costa','666.777.888-99','(12) 98111-5566','Rua da Praia, 12','fer.costa@gmail.com'),(9,'Ricardo Santos','777.888.999-00','(12) 98000-3344','Av. das Nações, 200','ricardo.s@gmail.com'),(10,'Juliana Farias','888.999.000-11','(12) 97988-4455','Rua Palmeiras, 85','juliana.f@gmail.com'),(11,'Gabriel Mendes','999.000.111-22','(12) 97877-2233','Rua São Paulo, 300','gabriel.m@gmail.com'),(12,'Camila Torres','000.111.222-33','(12) 97766-7788','Rua Esperança, 17','camila.t@gmail.com'),(13,'Eduardo Rocha','111.333.555-77','(12) 97655-8899','Rua Jardim América, 90','eduardo.r@gmail.com'),(14,'Tatiane Lopes','222.444.666-88','(12) 97544-9900','Av. Getúlio Vargas, 77','tatiane.l@gmail.com'),(15,'Felipe Araújo','333.555.777-99','(12) 97433-1100','Rua Morumbi, 25','felipe.a@gmail.com');
/*!40000 ALTER TABLE `tutor` ENABLE KEYS */;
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
