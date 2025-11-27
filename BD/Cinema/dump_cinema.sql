-- MySQL dump 10.13  Distrib 8.0.38, for Win64 (x86_64)
--
-- Host: localhost    Database: cinema
-- ------------------------------------------------------
-- Server version	8.0.39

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
-- Table structure for table `elenco`
--

DROP TABLE IF EXISTS `elenco`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `elenco` (
  `cod_atua` int NOT NULL AUTO_INCREMENT,
  `fk_ator` int NOT NULL,
  `fk_filme` int NOT NULL,
  `pagamento` decimal(10,2) DEFAULT NULL,
  `personagem` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`cod_atua`),
  KEY `fk_ator` (`fk_ator`),
  KEY `fk_filme` (`fk_filme`),
  CONSTRAINT `fk_ator` FOREIGN KEY (`fk_ator`) REFERENCES `tb_ator` (`cod_ator`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_filme` FOREIGN KEY (`fk_filme`) REFERENCES `tb_filme` (`cod_filme`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `elenco`
--

LOCK TABLES `elenco` WRITE;
/*!40000 ALTER TABLE `elenco` DISABLE KEYS */;
/*!40000 ALTER TABLE `elenco` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_ator`
--

DROP TABLE IF EXISTS `tb_ator`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_ator` (
  `cod_ator` int NOT NULL AUTO_INCREMENT,
  `nome_ator` varchar(45) NOT NULL,
  `fk_nacionalidade` int NOT NULL,
  `data_nasc` int NOT NULL,
  `sexo` varchar(45) NOT NULL,
  PRIMARY KEY (`cod_ator`),
  KEY `fk_nacionalidade` (`fk_nacionalidade`),
  CONSTRAINT `fk_nacionalidade` FOREIGN KEY (`fk_nacionalidade`) REFERENCES `tb_nacionalidade` (`cod_nacionalidade`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_ator`
--

LOCK TABLES `tb_ator` WRITE;
/*!40000 ALTER TABLE `tb_ator` DISABLE KEYS */;
/*!40000 ALTER TABLE `tb_ator` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_estudio`
--

DROP TABLE IF EXISTS `tb_estudio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_estudio` (
  `cod_estudio` int NOT NULL AUTO_INCREMENT,
  `nome_estudio` varchar(45) NOT NULL,
  `proprietario` varchar(45) NOT NULL,
  `faturamentoANOANTERIOR` decimal(10,2) DEFAULT NULL,
  `datafundação` date NOT NULL,
  PRIMARY KEY (`cod_estudio`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_estudio`
--

LOCK TABLES `tb_estudio` WRITE;
/*!40000 ALTER TABLE `tb_estudio` DISABLE KEYS */;
/*!40000 ALTER TABLE `tb_estudio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_filme`
--

DROP TABLE IF EXISTS `tb_filme`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_filme` (
  `cod_filme` int NOT NULL AUTO_INCREMENT,
  `meses` int NOT NULL,
  `nome_filme` varchar(45) NOT NULL,
  `ano_lancamento` year NOT NULL,
  `custo_total` decimal(10,2) DEFAULT NULL,
  `fk_estudio` int NOT NULL,
  PRIMARY KEY (`cod_filme`),
  KEY `fk_estudio` (`fk_estudio`),
  CONSTRAINT `fk_estudio` FOREIGN KEY (`fk_estudio`) REFERENCES `tb_estudio` (`cod_estudio`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_filme`
--

LOCK TABLES `tb_filme` WRITE;
/*!40000 ALTER TABLE `tb_filme` DISABLE KEYS */;
/*!40000 ALTER TABLE `tb_filme` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_nacionalidade`
--

DROP TABLE IF EXISTS `tb_nacionalidade`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_nacionalidade` (
  `cod_nacionalidade` int NOT NULL AUTO_INCREMENT,
  `nacionalidade` varchar(45) NOT NULL,
  PRIMARY KEY (`cod_nacionalidade`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_nacionalidade`
--

LOCK TABLES `tb_nacionalidade` WRITE;
/*!40000 ALTER TABLE `tb_nacionalidade` DISABLE KEYS */;
/*!40000 ALTER TABLE `tb_nacionalidade` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-11-27 11:19:34
