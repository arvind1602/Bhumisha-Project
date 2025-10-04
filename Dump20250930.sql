-- MySQL dump 10.13  Distrib 8.0.40, for Win64 (x86_64)
--
-- Host: localhost    Database: bhumisha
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
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `status` enum('Active','Inactive') DEFAULT 'Active',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Natural\'s','Active'),(2,'Natural Wheat\'s Flours','Active'),(3,'Natural\'s Millet\'s','Active'),(4,'Natural Rice','Active'),(5,'Natural Dal','Active'),(6,'Natural Masala','Active'),(7,'Natural\'s Millet\'s Rava','Active'),(8,'Natural\'s Jaggery','Inactive'),(9,'Millet\'s Cookies','Inactive');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `farmer_bank_details`
--

DROP TABLE IF EXISTS `farmer_bank_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `farmer_bank_details` (
  `id` int NOT NULL AUTO_INCREMENT,
  `farmer_id` int DEFAULT NULL,
  `pan_number` varchar(20) DEFAULT NULL,
  `account_holder_name` varchar(255) DEFAULT NULL,
  `bank_name` varchar(255) DEFAULT NULL,
  `account_number` varchar(30) DEFAULT NULL,
  `ifsc_code` varchar(20) DEFAULT NULL,
  `branch_name` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `farmer_id` (`farmer_id`),
  CONSTRAINT `farmer_bank_details_ibfk_1` FOREIGN KEY (`farmer_id`) REFERENCES `farmers` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `farmer_bank_details`
--

LOCK TABLES `farmer_bank_details` WRITE;
/*!40000 ALTER TABLE `farmer_bank_details` DISABLE KEYS */;
INSERT INTO `farmer_bank_details` VALUES (3,3,'','','','','','','2025-08-28 06:03:59','2025-08-28 19:33:01'),(9,9,'','','','','','','2025-08-28 15:42:56','2025-08-28 15:42:56'),(10,10,'','','','','','','2025-08-30 05:25:04','2025-08-30 05:25:04');
/*!40000 ALTER TABLE `farmer_bank_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `farmers`
--

DROP TABLE IF EXISTS `farmers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `farmers` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `father_name` varchar(255) DEFAULT NULL,
  `district` varchar(100) DEFAULT NULL,
  `tehsil` varchar(100) DEFAULT NULL,
  `patwari_halka` varchar(100) DEFAULT NULL,
  `village` varchar(100) DEFAULT NULL,
  `contact_number` varchar(15) DEFAULT NULL,
  `khasara_number` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `status` enum('Active','Inactive') DEFAULT 'Active',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `farmers`
--

LOCK TABLES `farmers` WRITE;
/*!40000 ALTER TABLE `farmers` DISABLE KEYS */;
INSERT INTO `farmers` VALUES (3,'Nitya mam','Suresh Kumar ','Bhopal','Bhopal','PH-16','Umred','9876543210','KH-78945','2025-08-28 06:03:59','2025-09-19 08:59:50','Active'),(9,'sakti-man','Papa','USA','USA','USA','Cheliphorniya','784613','Dhio-0fi','2025-08-28 15:42:56','2025-08-28 19:33:13','Active'),(10,'Niyati','Parihar','gxhahx','gvgxbhbxb','vggaxvsxb','xbnxsbxbsj','23456723456','234567834567','2025-08-30 05:25:04','2025-08-30 05:25:10','Active');
/*!40000 ALTER TABLE `farmers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` int NOT NULL AUTO_INCREMENT,
  `category_id` int DEFAULT NULL,
  `product_name` varchar(255) NOT NULL,
  `size` varchar(50) DEFAULT NULL,
  `purchase_rate` decimal(10,2) DEFAULT NULL,
  `transport_charge` decimal(10,2) DEFAULT NULL,
  `local_transport` decimal(10,2) DEFAULT NULL,
  `packaging_cost` decimal(10,2) DEFAULT NULL,
  `packing_weight` decimal(10,2) DEFAULT NULL,
  `hsn_code` varchar(50) DEFAULT NULL,
  `value` decimal(10,2) DEFAULT NULL,
  `discount_30` decimal(10,2) DEFAULT NULL,
  `discount_25` decimal(10,2) DEFAULT NULL,
  `discount_50` decimal(10,2) DEFAULT NULL,
  `total` decimal(10,2) DEFAULT NULL,
  `gst` varchar(10) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (21,1,'Sharbati wheat','100',38.00,10.00,5.00,1.50,NULL,'10019910',54.50,11.40,9.50,19.00,81.75,'0','2025-09-09 10:37:16','2025-09-09 10:54:13'),(22,1,'Sona moti wheat ','100',52.00,10.00,5.00,1.50,NULL,'10019910',68.50,15.60,13.00,26.00,102.75,'0','2025-09-09 10:37:16','2025-09-09 10:54:48'),(23,1,' Khapli wheat',NULL,80.00,10.00,5.00,1.50,NULL,'10019910',96.50,24.00,20.00,40.00,144.75,'0','2025-09-09 10:37:16','2025-09-09 10:56:22'),(24,1,'Black wheat','100',52.00,10.00,5.00,1.50,NULL,'10019910',68.50,15.60,13.00,26.00,102.75,'0','2025-09-09 10:37:16','2025-09-09 10:55:55'),(25,2,'Sharbati Flour',NULL,60.00,10.00,5.00,1.50,NULL,'11010000',76.50,18.00,15.00,30.00,114.75,'0','2025-09-09 10:37:16','2025-09-09 10:58:05'),(26,2,'Khapli flour',NULL,100.00,10.00,5.00,1.50,NULL,'11010000',116.50,30.00,25.00,50.00,174.75,'0','2025-09-09 10:37:16','2025-09-09 10:58:33'),(27,1,' Mill wheat',NULL,33.00,10.00,5.00,1.50,NULL,'10019910',49.50,9.90,8.25,16.50,74.25,'0','2025-09-09 10:37:16','2025-09-09 10:56:14'),(28,1,'Bansi wheat',NULL,0.00,10.00,5.00,1.50,NULL,'10019910',16.50,0.00,0.00,0.00,24.75,'0','2025-09-09 10:37:16','2025-09-09 10:56:06'),(29,2,' Bansi flour',NULL,0.00,10.00,5.00,1.50,NULL,'11010000',16.50,0.00,0.00,0.00,24.75,'0','2025-09-09 10:37:16','2025-09-09 10:59:02'),(30,2,'Sonamoti',NULL,80.00,10.00,5.00,1.50,NULL,'11010000',96.50,24.00,20.00,40.00,144.75,'0','2025-09-09 10:37:16','2025-09-09 10:59:23'),(31,2,'Multimillet\'s flour',NULL,110.00,10.00,5.00,1.50,NULL,'11029029',126.50,33.00,27.50,55.00,189.75,'0','2025-09-09 10:37:16','2025-09-09 11:00:03'),(32,2,' Multigrains flour',NULL,100.00,10.00,5.00,1.50,NULL,'11042900',116.50,30.00,25.00,50.00,174.75,'0','2025-09-09 10:37:16','2025-09-09 11:00:34'),(33,2,'Jowar flour','100',93.00,10.00,5.00,1.50,NULL,' 1E+07',109.50,27.90,23.25,NULL,164.25,'0','2025-09-09 10:37:16','2025-09-09 10:37:16'),(34,2,'Bajra flour','100',76.00,10.00,5.00,1.50,NULL,'1E+07',92.50,22.80,19.00,NULL,138.75,'0','2025-09-09 10:37:16','2025-09-09 10:37:16'),(35,2,'Ragi flour','100',76.00,10.00,5.00,1.50,NULL,'1E+07',92.50,22.80,19.00,NULL,138.75,'0','2025-09-09 10:37:16','2025-09-09 10:37:16'),(36,3,'Jowar whole','100',52.00,10.00,5.00,1.50,NULL,' 1E+07',68.50,15.60,13.00,NULL,102.75,'0','2025-09-09 10:37:16','2025-09-09 10:37:16'),(37,3,'Bajra','100',45.00,10.00,5.00,1.50,NULL,'1E+07',61.50,13.50,11.25,NULL,92.25,'0','2025-09-09 10:38:28','2025-09-09 10:38:28'),(38,3,'Ragi','100',70.00,10.00,5.00,1.50,NULL,'1E+07',86.50,21.00,17.50,NULL,129.75,'0','2025-09-09 10:40:41','2025-09-09 10:40:41'),(39,3,'Kodo','100',80.00,10.00,5.00,1.50,NULL,' 1E+07',96.50,24.00,20.00,NULL,144.75,'0','2025-09-09 10:41:02','2025-09-09 10:41:02'),(40,3,'Kutki','100',90.00,10.00,5.00,1.50,NULL,'1E+07',106.50,27.00,22.50,NULL,159.75,'0','2025-09-09 10:41:23','2025-09-09 10:41:23'),(41,3,'Barnyard','100',85.00,10.00,5.00,1.50,NULL,' 1E+07',101.50,25.50,21.25,NULL,152.25,'0','2025-09-09 10:41:56','2025-09-09 10:41:56'),(42,3,'Browntop','100',165.00,10.00,5.00,1.50,NULL,'1E+07',181.50,49.50,41.25,NULL,272.25,'0','2025-09-09 10:44:53','2025-09-09 10:44:53'),(43,3,'Foxtail','100',80.00,10.00,5.00,1.50,NULL,' 1E+07',96.50,24.00,20.00,NULL,144.75,'0','2025-09-09 10:45:30','2025-09-09 10:45:30'),(44,5,' Tuar dal','100',135.00,10.00,5.00,1.50,NULL,'1E+07',151.50,40.50,33.75,NULL,227.25,'0','2025-09-09 10:47:23','2025-09-09 10:47:23'),(46,9,'s','1',1.00,10.00,5.00,1.50,NULL,'1',17.50,0.30,0.25,NULL,26.51,'1','2025-09-15 05:11:51','2025-09-15 05:11:51');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `productssssss`
--

DROP TABLE IF EXISTS `productssssss`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `productssssss` (
  `id` int NOT NULL AUTO_INCREMENT,
  `category_id` int NOT NULL,
  `product_name` varchar(200) NOT NULL,
  `bill_rate` decimal(10,2) DEFAULT NULL,
  `transport_charge` decimal(10,2) DEFAULT NULL,
  `local_transport` decimal(10,2) DEFAULT NULL,
  `packaging_cost` decimal(10,2) DEFAULT NULL,
  `packing_weight` decimal(10,2) DEFAULT NULL,
  `hsn_code` varchar(20) DEFAULT NULL,
  `value` decimal(10,2) DEFAULT NULL,
  `discount_30` decimal(10,2) DEFAULT NULL,
  `discount_25` decimal(10,2) DEFAULT NULL,
  `discount_50` decimal(10,2) DEFAULT NULL,
  `total` decimal(10,2) DEFAULT NULL,
  `gst` varchar(20) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `productssssss_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productssssss`
--

LOCK TABLES `productssssss` WRITE;
/*!40000 ALTER TABLE `productssssss` DISABLE KEYS */;
INSERT INTO `productssssss` VALUES (1,1,'Sharbati Wheat',38.00,10.00,5.00,1.50,1.00,'10019910',54.50,0.00,0.00,0.00,66.00,'NIL','2025-09-03 10:16:24');
/*!40000 ALTER TABLE `productssssss` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vendor_bank_details`
--

DROP TABLE IF EXISTS `vendor_bank_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendor_bank_details` (
  `id` int NOT NULL AUTO_INCREMENT,
  `vendor_id` int DEFAULT NULL,
  `pan_number` varchar(20) DEFAULT NULL,
  `account_holder_name` varchar(255) DEFAULT NULL,
  `bank_name` varchar(255) DEFAULT NULL,
  `account_number` varchar(30) DEFAULT NULL,
  `ifsc_code` varchar(20) DEFAULT NULL,
  `branch_name` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `vendor_id` (`vendor_id`),
  CONSTRAINT `vendor_bank_details_ibfk_1` FOREIGN KEY (`vendor_id`) REFERENCES `vendors` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendor_bank_details`
--

LOCK TABLES `vendor_bank_details` WRITE;
/*!40000 ALTER TABLE `vendor_bank_details` DISABLE KEYS */;
INSERT INTO `vendor_bank_details` VALUES (5,6,'jhhtrsdzxvvhjkm','Test','test','234','Test','Test','2025-08-27 11:29:04','2025-09-15 09:19:40'),(7,11,'JUCPK0669J ','Dhiraj Khobragade','Bank of India','1800300015','BOI015234BOI','Seoni,Suktara ','2025-08-28 02:52:25','2025-08-28 17:59:49'),(8,12,'JIHIR548494N','Aman Daheriya','State Bank of India','7777777777777','SBIN0002020','Chourai','2025-08-28 02:54:30','2025-08-28 02:54:30'),(9,13,'JHIHIEB629','Shiddhand Shahu','BOI','741852963','SBIN0002829','Bhopal','2025-08-28 04:41:01','2025-08-28 04:41:01'),(40,64,'KHIHJBD6u','Shivam Jha','BOI','1234567890','SBIN0002020','Bhopal','2025-09-14 08:41:20','2025-09-14 08:41:20');
/*!40000 ALTER TABLE `vendor_bank_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vendors`
--

DROP TABLE IF EXISTS `vendors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendors` (
  `id` int NOT NULL AUTO_INCREMENT,
  `vendor_name` varchar(100) DEFAULT NULL,
  `firm_name` varchar(255) NOT NULL,
  `gst_no` varchar(50) NOT NULL,
  `address` text,
  `contact_number` varchar(15) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `status` varchar(50) DEFAULT 'active',
  PRIMARY KEY (`id`),
  UNIQUE KEY `gst_no` (`gst_no`)
) ENGINE=InnoDB AUTO_INCREMENT=65 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendors`
--

LOCK TABLES `vendors` WRITE;
/*!40000 ALTER TABLE `vendors` DISABLE KEYS */;
INSERT INTO `vendors` VALUES (6,'NItya','Nitya mam ','22222222222','Bhopal, MP Nagar','222222222','2025-08-27 11:29:04','2025-09-19 09:52:35','active'),(11,NULL,'Dhiraj','TDTCVHUG55569494','Seoni,Madhaya Pradesh','6262090975','2025-08-28 02:52:24','2025-09-19 09:52:34','active'),(12,NULL,'Aman','KHDIHIT5854848','Chhindwara, Madhaya Pradesh','896374563','2025-08-28 02:54:30','2025-09-19 09:52:36','inactive'),(13,NULL,'Shiddhant ','HINVIBHOI4848','Bhopal , mp','1234567890','2025-08-28 04:41:01','2025-09-19 09:52:38','inactive'),(64,NULL,'Shivam','HITBDKD','Bhopal','1234567890','2025-09-14 08:41:20','2025-09-19 08:59:44','active');
/*!40000 ALTER TABLE `vendors` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-30 18:13:40
