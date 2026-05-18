-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: mi_autoker
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `auto`
--

DROP TABLE IF EXISTS `auto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `auto` (
  `rendszam` char(7) NOT NULL,
  `marka` varchar(20) NOT NULL,
  `tipus` varchar(20) DEFAULT NULL,
  `szin` varchar(20) DEFAULT 'silver',
  `motor_telj` smallint(6) NOT NULL,
  PRIMARY KEY (`rendszam`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_hungarian_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auto`
--

LOCK TABLES `auto` WRITE;
/*!40000 ALTER TABLE `auto` DISABLE KEYS */;
/*!40000 ALTER TABLE `auto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vasarlas`
--

DROP TABLE IF EXISTS `vasarlas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `vasarlas` (
  `azon` int(11) NOT NULL AUTO_INCREMENT,
  `auto` char(7) NOT NULL,
  `vasarlo` char(11) NOT NULL,
  `datum` date DEFAULT current_timestamp(),
  PRIMARY KEY (`azon`),
  KEY `auto` (`auto`),
  KEY `vasarlo` (`vasarlo`),
  CONSTRAINT `vasarlas_ibfk_1` FOREIGN KEY (`auto`) REFERENCES `auto` (`rendszam`),
  CONSTRAINT `vasarlas_ibfk_2` FOREIGN KEY (`vasarlo`) REFERENCES `vasarlo` (`szigsz`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_hungarian_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vasarlas`
--

LOCK TABLES `vasarlas` WRITE;
/*!40000 ALTER TABLE `vasarlas` DISABLE KEYS */;
/*!40000 ALTER TABLE `vasarlas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vasarlo`
--

DROP TABLE IF EXISTS `vasarlo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `vasarlo` (
  `szigsz` char(11) NOT NULL,
  `nev` varchar(30) NOT NULL,
  `lakcim` varchar(50) DEFAULT NULL,
  `varos` varchar(20) NOT NULL,
  PRIMARY KEY (`szigsz`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_hungarian_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vasarlo`
--

LOCK TABLES `vasarlo` WRITE;
/*!40000 ALTER TABLE `vasarlo` DISABLE KEYS */;
/*!40000 ALTER TABLE `vasarlo` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-08 10:00:22
