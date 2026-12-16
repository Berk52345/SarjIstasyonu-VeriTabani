-- MySQL dump 10.13  Distrib 8.4.13, for Win64 (x86_64)
--
-- Host: localhost    Database: sarj_istasyonu
-- ------------------------------------------------------
-- Server version	8.4.13

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `sarj_istasyonu`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `sarj_istasyonu` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `sarj_istasyonu`;

--
-- Table structure for table `araclar`
--

DROP TABLE IF EXISTS `araclar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `araclar` (
  `AracID` int NOT NULL AUTO_INCREMENT,
  `Plaka` varchar(15) NOT NULL,
  `MusteriID` int NOT NULL,
  `ModelID` int NOT NULL,
  PRIMARY KEY (`AracID`),
  UNIQUE KEY `Plaka` (`Plaka`),
  KEY `MusteriID` (`MusteriID`),
  KEY `ModelID` (`ModelID`),
  CONSTRAINT `araclar_ibfk_1` FOREIGN KEY (`MusteriID`) REFERENCES `musteriler` (`MusteriID`),
  CONSTRAINT `araclar_ibfk_2` FOREIGN KEY (`ModelID`) REFERENCES `aracmodelleri` (`ModelID`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `araclar`
--

LOCK TABLES `araclar` WRITE;
/*!40000 ALTER TABLE `araclar` DISABLE KEYS */;
INSERT INTO `araclar` VALUES (1,'34 ABC 123',1,1),(2,'06 DEF 456',2,2),(3,'35 GHI 789',3,3),(4,'34 JKL 321',4,1),(5,'16 MNO 654',5,2),(6,'34 PRS 987',1,3);
/*!40000 ALTER TABLE `araclar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `aracmodelleri`
--

DROP TABLE IF EXISTS `aracmodelleri`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aracmodelleri` (
  `ModelID` int NOT NULL AUTO_INCREMENT,
  `Marka` varchar(50) NOT NULL,
  `Model` varchar(50) NOT NULL,
  `BataryaKapasitesi` decimal(5,1) NOT NULL,
  PRIMARY KEY (`ModelID`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aracmodelleri`
--

LOCK TABLES `aracmodelleri` WRITE;
/*!40000 ALTER TABLE `aracmodelleri` DISABLE KEYS */;
INSERT INTO `aracmodelleri` VALUES (1,'Togg','T10X',88.0),(2,'Tesla','Model Y',75.0),(3,'Renault','Zoe',52.0);
/*!40000 ALTER TABLE `aracmodelleri` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `istasyonlar`
--

DROP TABLE IF EXISTS `istasyonlar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `istasyonlar` (
  `IstasyonID` int NOT NULL AUTO_INCREMENT,
  `IstasyonAdi` varchar(100) NOT NULL,
  `Sehir` varchar(50) NOT NULL,
  PRIMARY KEY (`IstasyonID`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `istasyonlar`
--

LOCK TABLES `istasyonlar` WRITE;
/*!40000 ALTER TABLE `istasyonlar` DISABLE KEYS */;
INSERT INTO `istasyonlar` VALUES (1,'Kadıköy Şarj Noktası','İstanbul'),(2,'Çankaya EV Park','Ankara'),(3,'Bornova Hızlı Şarj','İzmir');
/*!40000 ALTER TABLE `istasyonlar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `musteriler`
--

DROP TABLE IF EXISTS `musteriler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `musteriler` (
  `MusteriID` int NOT NULL AUTO_INCREMENT,
  `Ad` varchar(50) NOT NULL,
  `Soyad` varchar(50) NOT NULL,
  `Telefon` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`MusteriID`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `musteriler`
--

LOCK TABLES `musteriler` WRITE;
/*!40000 ALTER TABLE `musteriler` DISABLE KEYS */;
INSERT INTO `musteriler` VALUES (1,'Ahmet','Yılmaz','05321112233'),(2,'Ayşe','Demir','05332223344'),(3,'Mehmet','Kaya','05443334455'),(4,'Zeynep','Çelik','05554445566'),(5,'Can','Arslan','05065556677');
/*!40000 ALTER TABLE `musteriler` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sarjislemleri`
--

DROP TABLE IF EXISTS `sarjislemleri`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sarjislemleri` (
  `IslemID` int NOT NULL AUTO_INCREMENT,
  `AracID` int NOT NULL,
  `IstasyonID` int NOT NULL,
  `TipID` int NOT NULL,
  `IslemTarihi` datetime NOT NULL,
  `YuklenenKwh` decimal(5,1) NOT NULL,
  `Ucret` decimal(8,2) NOT NULL,
  PRIMARY KEY (`IslemID`),
  KEY `AracID` (`AracID`),
  KEY `IstasyonID` (`IstasyonID`),
  KEY `TipID` (`TipID`),
  CONSTRAINT `sarjislemleri_ibfk_1` FOREIGN KEY (`AracID`) REFERENCES `araclar` (`AracID`),
  CONSTRAINT `sarjislemleri_ibfk_2` FOREIGN KEY (`IstasyonID`) REFERENCES `istasyonlar` (`IstasyonID`),
  CONSTRAINT `sarjislemleri_ibfk_3` FOREIGN KEY (`TipID`) REFERENCES `sarjtipleri` (`TipID`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sarjislemleri`
--

LOCK TABLES `sarjislemleri` WRITE;
/*!40000 ALTER TABLE `sarjislemleri` DISABLE KEYS */;
INSERT INTO `sarjislemleri` VALUES (1,1,1,2,'2026-11-03 09:15:00',60.0,660.00),(2,2,1,1,'2026-11-05 18:40:00',40.0,300.00),(3,3,2,1,'2026-11-10 12:05:00',45.0,337.50),(4,1,2,1,'2026-11-18 20:30:00',30.0,225.00),(5,4,3,2,'2026-11-22 15:00:00',35.0,385.00),(6,5,1,1,'2026-11-28 08:45:00',20.0,150.00),(7,1,1,2,'2026-12-02 10:20:00',55.0,605.00),(8,6,3,1,'2026-12-04 19:10:00',50.0,375.00),(9,2,2,2,'2026-12-07 13:30:00',38.5,423.50),(10,3,1,1,'2026-12-09 21:00:00',25.0,187.50),(11,1,3,2,'2026-12-12 11:45:00',62.0,682.00),(12,4,1,1,'2026-12-14 17:20:00',28.0,210.00);
/*!40000 ALTER TABLE `sarjislemleri` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sarjtipleri`
--

DROP TABLE IF EXISTS `sarjtipleri`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sarjtipleri` (
  `TipID` int NOT NULL AUTO_INCREMENT,
  `TipAdi` varchar(30) NOT NULL,
  `Guc_kW` int NOT NULL,
  `KwhFiyati` decimal(6,2) NOT NULL,
  PRIMARY KEY (`TipID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sarjtipleri`
--

LOCK TABLES `sarjtipleri` WRITE;
/*!40000 ALTER TABLE `sarjtipleri` DISABLE KEYS */;
INSERT INTO `sarjtipleri` VALUES (1,'Normal',22,7.50),(2,'Hızlı',120,11.00);
/*!40000 ALTER TABLE `sarjtipleri` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-16  3:42:29
