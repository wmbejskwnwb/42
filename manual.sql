-- MySQL dump 10.13  Distrib 8.4.13, for Linux (x86_64)
--
-- Host: localhost    Database: pm07_v11
-- ------------------------------------------------------
-- Server version	8.4.13-0ubuntu0.26.04.2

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
-- Table structure for table `access_probe`
--

DROP TABLE IF EXISTS `access_probe`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `access_probe` (
  `id` int NOT NULL,
  `name` varchar(50) DEFAULT NULL,
  `event_at` date DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `link_id` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `expires_on` date DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `access_probe`
--

LOCK TABLES `access_probe` WRITE;
/*!40000 ALTER TABLE `access_probe` DISABLE KEYS */;
INSERT INTO `access_probe` VALUES (1,'Проверка','2026-11-04',100.00,1,1,'2026-12-04');
/*!40000 ALTER TABLE `access_probe` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dishes`
--

DROP TABLE IF EXISTS `dishes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dishes` (
  `id` int NOT NULL,
  `name` varchar(50) DEFAULT NULL,
  `event_at` date DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `link_id` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `expires_on` date DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dishes`
--

LOCK TABLES `dishes` WRITE;
/*!40000 ALTER TABLE `dishes` DISABLE KEYS */;
INSERT INTO `dishes` VALUES (1,'Блюдо 1','2026-11-01',10.00,1,1,'2026-12-01'),(2,'Блюдо 2','2026-11-02',20.00,2,1,'2026-12-02'),(3,'Блюдо 3','2026-11-03',30.00,3,1,'2026-12-03'),(4,'Блюдо 4','2026-11-04',40.00,4,1,'2026-12-04');
/*!40000 ALTER TABLE `dishes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` int NOT NULL,
  `name` varchar(50) DEFAULT NULL,
  `event_at` date DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `link_id` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `expires_on` date DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'Заказ 1','2026-11-01',10.00,1,1,'2026-12-01'),(2,'Заказ 2','2026-11-02',20.00,2,1,'2026-12-02'),(3,'Заказ 3 (старый)','2026-01-01',30.00,3,1,'2026-02-01'),(4,'Заказ 4','2026-11-04',40.00,4,1,'2026-12-04');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders_archive`
--

DROP TABLE IF EXISTS `orders_archive`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders_archive` (
  `id` int NOT NULL,
  `name` varchar(50) DEFAULT NULL,
  `event_at` date DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `link_id` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `expires_on` date DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders_archive`
--

LOCK TABLES `orders_archive` WRITE;
/*!40000 ALTER TABLE `orders_archive` DISABLE KEYS */;
/*!40000 ALTER TABLE `orders_archive` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `staff`
--

DROP TABLE IF EXISTS `staff`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `staff` (
  `id` int NOT NULL,
  `name` varchar(50) DEFAULT NULL,
  `event_at` date DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `link_id` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `expires_on` date DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staff`
--

LOCK TABLES `staff` WRITE;
/*!40000 ALTER TABLE `staff` DISABLE KEYS */;
INSERT INTO `staff` VALUES (1,'Сотрудник 1','2026-11-01',10.00,1,1,'2026-12-01'),(2,'Сотрудник 2','2026-11-02',20.00,2,1,'2026-12-02'),(3,'Сотрудник 3','2026-11-03',30.00,3,1,'2026-12-03'),(4,'Сотрудник 4','2026-11-04',40.00,4,1,'2026-12-04');
/*!40000 ALTER TABLE `staff` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-23 22:15:47
