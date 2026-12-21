-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: 127.0.0.1    Database: hms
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
-- Table structure for table `app_notifications`
--

DROP TABLE IF EXISTS `app_notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `app_notifications` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `type` varchar(40) NOT NULL DEFAULT 'info',
  `title` varchar(150) NOT NULL,
  `body` text DEFAULT NULL,
  `data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`data`)),
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `app_notifications_user_id_read_at_index` (`user_id`,`read_at`),
  CONSTRAINT `app_notifications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_notifications`
--

LOCK TABLES `app_notifications` WRITE;
/*!40000 ALTER TABLE `app_notifications` DISABLE KEYS */;
INSERT INTO `app_notifications` VALUES (1,3,'info','Welcome to HMS','Your hostel account is ready.','[]',NULL,'2026-12-21 12:19:50','2026-12-21 12:19:50'),(2,3,'fee','Fee reminder','Your hostel fee for this month is due in 10 days.','[]',NULL,'2026-12-21 12:19:50','2026-12-21 12:19:50'),(3,1,'complaint','Urgent complaint pending','A plumbing complaint is marked urgent.','[]',NULL,'2026-12-21 12:19:50','2026-12-21 12:19:50');
/*!40000 ALTER TABLE `app_notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bookings`
--

DROP TABLE IF EXISTS `bookings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `bookings` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `student_id` bigint(20) unsigned NOT NULL,
  `room_id` bigint(20) unsigned NOT NULL,
  `reviewed_by` bigint(20) unsigned DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'pending',
  `requested_from` date DEFAULT NULL,
  `note` text DEFAULT NULL,
  `review_note` text DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `bookings_room_id_foreign` (`room_id`),
  KEY `bookings_reviewed_by_foreign` (`reviewed_by`),
  KEY `bookings_student_id_status_index` (`student_id`,`status`),
  KEY `bookings_status_index` (`status`),
  CONSTRAINT `bookings_reviewed_by_foreign` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `bookings_room_id_foreign` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON DELETE CASCADE,
  CONSTRAINT `bookings_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bookings`
--

LOCK TABLES `bookings` WRITE;
/*!40000 ALTER TABLE `bookings` DISABLE KEYS */;
INSERT INTO `bookings` VALUES (1,3,25,1,'approved','2026-10-21',NULL,'Allocated at the start of the semester.','2026-10-21 12:19:50','2026-12-21 12:19:50','2026-12-21 12:19:50'),(2,4,26,1,'approved','2026-10-21',NULL,'Allocated at the start of the semester.','2026-10-21 12:19:50','2026-12-21 12:19:50','2026-12-21 12:19:50'),(3,5,1,1,'approved','2026-10-21',NULL,'Allocated at the start of the semester.','2026-10-21 12:19:50','2026-12-21 12:19:50','2026-12-21 12:19:50'),(4,6,27,1,'approved','2026-10-21',NULL,'Allocated at the start of the semester.','2026-10-21 12:19:50','2026-12-21 12:19:50','2026-12-21 12:19:50'),(5,7,2,1,'approved','2026-10-21',NULL,'Allocated at the start of the semester.','2026-10-21 12:19:50','2026-12-21 12:19:50','2026-12-21 12:19:50'),(6,8,28,1,'approved','2026-10-21',NULL,'Allocated at the start of the semester.','2026-10-21 12:19:50','2026-12-21 12:19:50','2026-12-21 12:19:50'),(7,9,5,NULL,'pending','2026-12-21','Prefer a room close to the mess.',NULL,NULL,'2026-12-21 12:19:50','2026-12-21 12:19:50'),(8,10,33,NULL,'pending','2026-12-21',NULL,NULL,NULL,'2026-12-21 12:19:50','2026-12-21 12:19:50');
/*!40000 ALTER TABLE `bookings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` bigint(20) NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
INSERT INTO `cache` VALUES ('hostel-management-system-cache-5c785c036466adea360111aa28563bfd556b5fba','i:2;',1797873758),('hostel-management-system-cache-5c785c036466adea360111aa28563bfd556b5fba:timer','i:1797873758;',1797873758);
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` bigint(20) NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `complaints`
--

DROP TABLE IF EXISTS `complaints`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `complaints` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `ticket_no` varchar(30) NOT NULL,
  `student_id` bigint(20) unsigned NOT NULL,
  `room_id` bigint(20) unsigned DEFAULT NULL,
  `category` varchar(30) NOT NULL,
  `priority` varchar(20) NOT NULL DEFAULT 'normal',
  `description` text NOT NULL,
  `photo_path` varchar(255) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'open',
  `assigned_to` bigint(20) unsigned DEFAULT NULL,
  `resolution_note` text DEFAULT NULL,
  `resolved_at` timestamp NULL DEFAULT NULL,
  `closed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `complaints_ticket_no_unique` (`ticket_no`),
  KEY `complaints_room_id_foreign` (`room_id`),
  KEY `complaints_assigned_to_foreign` (`assigned_to`),
  KEY `complaints_student_id_status_index` (`student_id`,`status`),
  KEY `complaints_priority_index` (`priority`),
  KEY `complaints_status_index` (`status`),
  CONSTRAINT `complaints_assigned_to_foreign` FOREIGN KEY (`assigned_to`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `complaints_room_id_foreign` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON DELETE SET NULL,
  CONSTRAINT `complaints_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `complaints`
--

LOCK TABLES `complaints` WRITE;
/*!40000 ALTER TABLE `complaints` DISABLE KEYS */;
INSERT INTO `complaints` VALUES (1,'HMS-261221-YT8JL',3,25,'wifi','high','Wi-Fi keeps disconnecting on the second floor since yesterday.',NULL,'open',NULL,NULL,NULL,NULL,'2026-12-21 12:19:50','2026-12-21 12:19:50'),(2,'HMS-261221-P3OG1',4,26,'plumbing','urgent','Water is leaking from the bathroom tap and flooding the floor.',NULL,'in_progress',2,NULL,NULL,NULL,'2026-12-21 12:19:50','2026-12-21 12:19:50'),(3,'HMS-261221-LIYTE',5,1,'electrical','normal','The ceiling fan in my room makes a loud noise at high speed.',NULL,'resolved',2,'Fan bearings replaced.','2026-12-20 12:19:50',NULL,'2026-12-21 12:19:50','2026-12-21 12:19:50'),(4,'HMS-261221-RNHU8',6,27,'cleanliness','low','The corridor bins have not been emptied for two days.',NULL,'open',NULL,NULL,NULL,NULL,'2026-12-21 12:19:50','2026-12-21 12:19:50');
/*!40000 ALTER TABLE `complaints` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `facilities`
--

DROP TABLE IF EXISTS `facilities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `facilities` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) NOT NULL,
  `type` varchar(30) NOT NULL,
  `description` text DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `opens_at` time DEFAULT NULL,
  `closes_at` time DEFAULT NULL,
  `capacity` int(10) unsigned DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'operational',
  `is_visible` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `facilities_name_unique` (`name`),
  KEY `facilities_status_index` (`status`),
  KEY `facilities_is_visible_index` (`is_visible`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `facilities`
--

LOCK TABLES `facilities` WRITE;
/*!40000 ALTER TABLE `facilities` DISABLE KEYS */;
INSERT INTO `facilities` VALUES (1,'Mess Hall','mess','Daily breakfast, lunch and dinner service.','Block A, Ground Floor','images/facilities/mess.jpg','07:00:00','21:00:00',200,'operational',1,'2026-12-21 12:19:50','2026-12-21 12:19:50'),(2,'Gym','gym','Cardio and weights area for residents.','Block A, Basement','images/facilities/gym.jpg','06:00:00','22:00:00',30,'operational',1,'2026-12-21 12:19:50','2026-12-21 12:19:50'),(3,'Laundry Room','laundry','Washing machines and ironing stations.','Block B, Ground Floor','images/facilities/laundry.jpg','08:00:00','20:00:00',12,'maintenance',1,'2026-12-21 12:19:50','2026-12-21 12:19:50'),(4,'Study Hall','study','Quiet study space with Wi-Fi.','Block B, First Floor','images/facilities/study.jpg',NULL,NULL,60,'operational',1,'2026-12-21 12:19:50','2026-12-21 12:19:50'),(5,'Common Room','common','TV, indoor games and seating.','Block A, First Floor','images/facilities/common.jpg','09:00:00','23:00:00',40,'operational',1,'2026-12-21 12:19:50','2026-12-21 12:19:50');
/*!40000 ALTER TABLE `facilities` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `failed_jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) NOT NULL,
  `connection` varchar(255) NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fees`
--

DROP TABLE IF EXISTS `fees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fees` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `reference` varchar(40) NOT NULL,
  `student_id` bigint(20) unsigned NOT NULL,
  `booking_id` bigint(20) unsigned DEFAULT NULL,
  `type` varchar(30) NOT NULL DEFAULT 'hostel_fee',
  `period` varchar(20) DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `fine` decimal(10,2) NOT NULL DEFAULT 0.00,
  `status` varchar(20) NOT NULL DEFAULT 'unpaid',
  `due_date` date NOT NULL,
  `paid_at` timestamp NULL DEFAULT NULL,
  `payment_method` varchar(30) DEFAULT NULL,
  `receipt_path` varchar(255) DEFAULT NULL,
  `verified_by` bigint(20) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `fees_reference_unique` (`reference`),
  KEY `fees_booking_id_foreign` (`booking_id`),
  KEY `fees_verified_by_foreign` (`verified_by`),
  KEY `fees_student_id_status_index` (`student_id`,`status`),
  KEY `fees_status_index` (`status`),
  CONSTRAINT `fees_booking_id_foreign` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fees_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fees_verified_by_foreign` FOREIGN KEY (`verified_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fees`
--

LOCK TABLES `fees` WRITE;
/*!40000 ALTER TABLE `fees` DISABLE KEYS */;
INSERT INTO `fees` VALUES (1,'FEE-202612-0001',3,1,'hostel_fee','2026-12',6500.00,0.00,'paid','2026-12-31','2026-12-18 12:19:50','bank_transfer',NULL,2,'2026-12-21 12:19:50','2026-12-21 12:19:50'),(2,'FEE-202612-0002',4,2,'hostel_fee','2026-12',6500.00,0.00,'unpaid','2026-12-31',NULL,'bank_transfer',NULL,NULL,'2026-12-21 12:19:50','2026-12-21 12:19:50'),(3,'FEE-202612-0003',5,3,'hostel_fee','2026-12',6500.00,500.00,'overdue','2026-12-31',NULL,'bank_transfer',NULL,NULL,'2026-12-21 12:19:50','2026-12-21 12:19:50'),(4,'FEE-202612-0004',6,4,'hostel_fee','2026-12',6500.00,0.00,'pending_verification','2026-12-31',NULL,'bank_transfer',NULL,NULL,'2026-12-21 12:19:50','2026-12-21 12:19:50'),(5,'FEE-202612-0005',7,5,'hostel_fee','2026-12',6500.00,0.00,'paid','2026-12-31','2026-12-18 12:19:50','bank_transfer',NULL,2,'2026-12-21 12:19:50','2026-12-21 12:19:50'),(6,'FEE-202612-0006',8,6,'hostel_fee','2026-12',6500.00,0.00,'unpaid','2026-12-31',NULL,'bank_transfer',NULL,NULL,'2026-12-21 12:19:50','2026-12-21 12:19:50');
/*!40000 ALTER TABLE `fees` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hostels`
--

DROP TABLE IF EXISTS `hostels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `hostels` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) NOT NULL,
  `type` varchar(20) NOT NULL DEFAULT 'boys',
  `location` varchar(255) DEFAULT NULL,
  `total_rooms` int(10) unsigned NOT NULL DEFAULT 0,
  `description` text DEFAULT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`images`)),
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `hostels_name_unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hostels`
--

LOCK TABLES `hostels` WRITE;
/*!40000 ALTER TABLE `hostels` DISABLE KEYS */;
INSERT INTO `hostels` VALUES (1,'Iqbal Hostel (Boys)','boys','FUUAST Islamabad, Block A',24,'Main boys hostel with mess and gym access.','images/hostels/iqbal.jpg','[\"images\\/rooms\\/standard.jpg\",\"images\\/facilities\\/gym.jpg\"]',1,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(2,'Fatima Hostel (Girls)','girls','FUUAST Islamabad, Block B',18,'Girls hostel with laundry and study hall.','images/hostels/fatima.jpg','[\"images\\/rooms\\/deluxe.jpg\",\"images\\/facilities\\/study.jpg\"]',1,'2026-12-21 12:19:48','2026-12-21 12:19:48');
/*!40000 ALTER TABLE `hostels` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventory_items`
--

DROP TABLE IF EXISTS `inventory_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `inventory_items` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `hostel_id` bigint(20) unsigned DEFAULT NULL,
  `name` varchar(120) NOT NULL,
  `category` varchar(40) NOT NULL DEFAULT 'furniture',
  `quantity` int(10) unsigned NOT NULL DEFAULT 0,
  `unit` varchar(20) NOT NULL DEFAULT 'pcs',
  `threshold` int(10) unsigned NOT NULL DEFAULT 5,
  `condition` varchar(20) NOT NULL DEFAULT 'good',
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `inventory_items_hostel_id_category_index` (`hostel_id`,`category`),
  KEY `inventory_items_condition_index` (`condition`),
  CONSTRAINT `inventory_items_hostel_id_foreign` FOREIGN KEY (`hostel_id`) REFERENCES `hostels` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventory_items`
--

LOCK TABLES `inventory_items` WRITE;
/*!40000 ALTER TABLE `inventory_items` DISABLE KEYS */;
INSERT INTO `inventory_items` VALUES (1,1,'Steel Beds','furniture',48,'pcs',10,'good',NULL,'2026-12-21 12:19:50','2026-12-21 12:19:50'),(2,1,'Study Tables','furniture',40,'pcs',8,'good',NULL,'2026-12-21 12:19:50','2026-12-21 12:19:50'),(3,1,'Ceiling Fans','appliance',35,'pcs',5,'good',NULL,'2026-12-21 12:19:50','2026-12-21 12:19:50'),(4,1,'Water Coolers','appliance',4,'pcs',5,'damaged',NULL,'2026-12-21 12:19:50','2026-12-21 12:19:50'),(5,1,'Mattresses','furniture',9,'pcs',12,'good',NULL,'2026-12-21 12:19:50','2026-12-21 12:19:50'),(6,1,'Mess Chairs','mess',60,'pcs',15,'good',NULL,'2026-12-21 12:19:50','2026-12-21 12:19:50'),(7,1,'Cooking Gas Cylinders','mess',2,'cylinders',4,'damaged',NULL,'2026-12-21 12:19:50','2026-12-21 12:19:50'),(8,1,'First Aid Kits','safety',3,'kits',6,'good',NULL,'2026-12-21 12:19:50','2026-12-21 12:19:50');
/*!40000 ALTER TABLE `inventory_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` smallint(5) unsigned NOT NULL,
  `reserved_at` int(10) unsigned DEFAULT NULL,
  `available_at` int(10) unsigned NOT NULL,
  `created_at` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2026_11_09_165325_create_personal_access_tokens_table',1),(5,'2026_11_09_170000_add_profile_fields_to_users_table',1),(6,'2026_11_09_170100_create_student_profiles_table',1),(7,'2026_11_09_170200_create_hostels_table',1),(8,'2026_11_09_170300_create_rooms_table',1),(9,'2026_11_09_170400_create_bookings_table',1),(10,'2026_11_09_170500_create_room_swap_requests_table',1),(11,'2026_11_09_170600_create_fees_table',1),(12,'2026_11_09_170700_create_complaints_table',1),(13,'2026_11_09_170800_create_facilities_table',1),(14,'2026_11_09_170900_create_inventory_items_table',1),(15,'2026_11_09_171000_create_student_requests_table',1),(16,'2026_11_09_171100_create_app_notifications_table',1),(17,'2026_11_09_171200_add_image_paths_to_content_tables',1),(18,'2026_11_09_171300_add_galleries_to_hostels_and_rooms',1),(19,'2026_11_10_000000_retire_admin_role',1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) unsigned NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  KEY `personal_access_tokens_expires_at_index` (`expires_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personal_access_tokens`
--

LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `room_swap_requests`
--

DROP TABLE IF EXISTS `room_swap_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `room_swap_requests` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `student_id` bigint(20) unsigned NOT NULL,
  `current_room_id` bigint(20) unsigned DEFAULT NULL,
  `requested_room_id` bigint(20) unsigned DEFAULT NULL,
  `reason` text NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'pending',
  `reviewed_by` bigint(20) unsigned DEFAULT NULL,
  `review_note` text DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `room_swap_requests_student_id_foreign` (`student_id`),
  KEY `room_swap_requests_current_room_id_foreign` (`current_room_id`),
  KEY `room_swap_requests_requested_room_id_foreign` (`requested_room_id`),
  KEY `room_swap_requests_reviewed_by_foreign` (`reviewed_by`),
  KEY `room_swap_requests_status_index` (`status`),
  CONSTRAINT `room_swap_requests_current_room_id_foreign` FOREIGN KEY (`current_room_id`) REFERENCES `rooms` (`id`) ON DELETE SET NULL,
  CONSTRAINT `room_swap_requests_requested_room_id_foreign` FOREIGN KEY (`requested_room_id`) REFERENCES `rooms` (`id`) ON DELETE SET NULL,
  CONSTRAINT `room_swap_requests_reviewed_by_foreign` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `room_swap_requests_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `room_swap_requests`
--

LOCK TABLES `room_swap_requests` WRITE;
/*!40000 ALTER TABLE `room_swap_requests` DISABLE KEYS */;
INSERT INTO `room_swap_requests` VALUES (1,8,28,34,'My current room is on the top floor and I have a knee injury.','pending',NULL,NULL,NULL,'2026-12-21 12:19:50','2026-12-21 12:19:50');
/*!40000 ALTER TABLE `room_swap_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rooms`
--

DROP TABLE IF EXISTS `rooms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rooms` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `hostel_id` bigint(20) unsigned NOT NULL,
  `room_number` varchar(20) NOT NULL,
  `room_type` varchar(30) NOT NULL DEFAULT 'standard',
  `image_path` varchar(255) DEFAULT NULL,
  `images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`images`)),
  `capacity` tinyint(3) unsigned NOT NULL DEFAULT 2,
  `occupied_beds` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `status` varchar(20) NOT NULL DEFAULT 'available',
  `floor` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `monthly_rent` decimal(10,2) NOT NULL DEFAULT 0.00,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `rooms_hostel_id_room_number_unique` (`hostel_id`,`room_number`),
  KEY `rooms_status_index` (`status`),
  CONSTRAINT `rooms_hostel_id_foreign` FOREIGN KEY (`hostel_id`) REFERENCES `hostels` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rooms`
--

LOCK TABLES `rooms` WRITE;
/*!40000 ALTER TABLE `rooms` DISABLE KEYS */;
INSERT INTO `rooms` VALUES (1,1,'101','standard','images/rooms/unique/room-01.jpg','[\"images\\/rooms\\/unique\\/room-03.jpg\",\"images\\/rooms\\/unique\\/room-04.jpg\"]',2,1,'available',1,6500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:50'),(2,1,'102','standard','images/rooms/unique/room-07.jpg','[\"images\\/rooms\\/unique\\/room-06.jpg\",\"images\\/rooms\\/unique\\/room-09.jpg\"]',2,1,'available',1,6500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:50'),(3,1,'103','deluxe','images/rooms/unique/room-02.jpg','[\"images\\/rooms\\/unique\\/room-05.jpg\",\"images\\/rooms\\/unique\\/room-08.jpg\"]',3,0,'available',1,8500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(4,1,'104','standard','images/rooms/unique/room-10.jpg','[\"images\\/rooms\\/unique\\/room-11.jpg\",\"images\\/rooms\\/unique\\/room-12.jpg\"]',2,0,'available',1,6500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(5,1,'105','standard','images/rooms/unique/room-03.jpg','[\"images\\/rooms\\/unique\\/room-04.jpg\",\"images\\/rooms\\/unique\\/room-01.jpg\"]',2,0,'available',1,6500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(6,1,'106','deluxe','images/rooms/unique/room-06.jpg','[\"images\\/rooms\\/unique\\/room-09.jpg\",\"images\\/rooms\\/unique\\/room-07.jpg\"]',3,0,'available',1,8500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(7,1,'201','standard','images/rooms/unique/room-05.jpg','[\"images\\/rooms\\/unique\\/room-08.jpg\",\"images\\/rooms\\/unique\\/room-02.jpg\"]',2,0,'available',2,6500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(8,1,'202','standard','images/rooms/unique/room-11.jpg','[\"images\\/rooms\\/unique\\/room-12.jpg\",\"images\\/rooms\\/unique\\/room-10.jpg\"]',2,0,'available',2,6500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(9,1,'203','deluxe','images/rooms/unique/room-04.jpg','[\"images\\/rooms\\/unique\\/room-01.jpg\",\"images\\/rooms\\/unique\\/room-03.jpg\"]',3,0,'available',2,8500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(10,1,'204','standard','images/rooms/unique/room-09.jpg','[\"images\\/rooms\\/unique\\/room-07.jpg\",\"images\\/rooms\\/unique\\/room-06.jpg\"]',2,0,'available',2,6500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(11,1,'205','standard','images/rooms/unique/room-08.jpg','[\"images\\/rooms\\/unique\\/room-02.jpg\",\"images\\/rooms\\/unique\\/room-05.jpg\"]',2,0,'available',2,6500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(12,1,'206','deluxe','images/rooms/unique/room-12.jpg','[\"images\\/rooms\\/unique\\/room-10.jpg\",\"images\\/rooms\\/unique\\/room-11.jpg\"]',3,0,'available',2,8500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(13,1,'301','standard','images/rooms/unique/room-01.jpg','[\"images\\/rooms\\/unique\\/room-03.jpg\",\"images\\/rooms\\/unique\\/room-04.jpg\"]',2,0,'available',3,6500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(14,1,'302','standard','images/rooms/unique/room-07.jpg','[\"images\\/rooms\\/unique\\/room-06.jpg\",\"images\\/rooms\\/unique\\/room-09.jpg\"]',2,0,'available',3,6500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(15,1,'303','deluxe','images/rooms/unique/room-02.jpg','[\"images\\/rooms\\/unique\\/room-05.jpg\",\"images\\/rooms\\/unique\\/room-08.jpg\"]',3,0,'available',3,8500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(16,1,'304','standard','images/rooms/unique/room-10.jpg','[\"images\\/rooms\\/unique\\/room-11.jpg\",\"images\\/rooms\\/unique\\/room-12.jpg\"]',2,0,'available',3,6500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(17,1,'305','standard','images/rooms/unique/room-03.jpg','[\"images\\/rooms\\/unique\\/room-04.jpg\",\"images\\/rooms\\/unique\\/room-01.jpg\"]',2,0,'available',3,6500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(18,1,'306','deluxe','images/rooms/unique/room-06.jpg','[\"images\\/rooms\\/unique\\/room-09.jpg\",\"images\\/rooms\\/unique\\/room-07.jpg\"]',3,0,'available',3,8500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(19,1,'401','standard','images/rooms/unique/room-05.jpg','[\"images\\/rooms\\/unique\\/room-08.jpg\",\"images\\/rooms\\/unique\\/room-02.jpg\"]',2,0,'available',4,6500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(20,1,'402','standard','images/rooms/unique/room-11.jpg','[\"images\\/rooms\\/unique\\/room-12.jpg\",\"images\\/rooms\\/unique\\/room-10.jpg\"]',2,0,'available',4,6500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(21,1,'403','deluxe','images/rooms/unique/room-04.jpg','[\"images\\/rooms\\/unique\\/room-01.jpg\",\"images\\/rooms\\/unique\\/room-03.jpg\"]',3,0,'available',4,8500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(22,1,'404','standard','images/rooms/unique/room-09.jpg','[\"images\\/rooms\\/unique\\/room-07.jpg\",\"images\\/rooms\\/unique\\/room-06.jpg\"]',2,0,'available',4,6500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(23,1,'405','standard','images/rooms/unique/room-08.jpg','[\"images\\/rooms\\/unique\\/room-02.jpg\",\"images\\/rooms\\/unique\\/room-05.jpg\"]',2,0,'available',4,6500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(24,1,'406','deluxe','images/rooms/unique/room-12.jpg','[\"images\\/rooms\\/unique\\/room-10.jpg\",\"images\\/rooms\\/unique\\/room-11.jpg\"]',3,0,'available',4,8500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(25,2,'101','standard','images/rooms/unique/room-01.jpg','[\"images\\/rooms\\/unique\\/room-03.jpg\",\"images\\/rooms\\/unique\\/room-04.jpg\"]',2,1,'available',1,6500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:50'),(26,2,'102','standard','images/rooms/unique/room-07.jpg','[\"images\\/rooms\\/unique\\/room-06.jpg\",\"images\\/rooms\\/unique\\/room-09.jpg\"]',2,1,'available',1,6500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:50'),(27,2,'103','deluxe','images/rooms/unique/room-02.jpg','[\"images\\/rooms\\/unique\\/room-05.jpg\",\"images\\/rooms\\/unique\\/room-08.jpg\"]',3,1,'available',1,8500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:50'),(28,2,'104','standard','images/rooms/unique/room-10.jpg','[\"images\\/rooms\\/unique\\/room-11.jpg\",\"images\\/rooms\\/unique\\/room-12.jpg\"]',2,1,'available',1,6500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:50'),(29,2,'105','standard','images/rooms/unique/room-03.jpg','[\"images\\/rooms\\/unique\\/room-04.jpg\",\"images\\/rooms\\/unique\\/room-01.jpg\"]',2,0,'available',1,6500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(30,2,'106','deluxe','images/rooms/unique/room-06.jpg','[\"images\\/rooms\\/unique\\/room-09.jpg\",\"images\\/rooms\\/unique\\/room-07.jpg\"]',3,0,'available',1,8500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(31,2,'201','standard','images/rooms/unique/room-05.jpg','[\"images\\/rooms\\/unique\\/room-08.jpg\",\"images\\/rooms\\/unique\\/room-02.jpg\"]',2,0,'available',2,6500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(32,2,'202','standard','images/rooms/unique/room-11.jpg','[\"images\\/rooms\\/unique\\/room-12.jpg\",\"images\\/rooms\\/unique\\/room-10.jpg\"]',2,0,'available',2,6500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(33,2,'203','deluxe','images/rooms/unique/room-04.jpg','[\"images\\/rooms\\/unique\\/room-01.jpg\",\"images\\/rooms\\/unique\\/room-03.jpg\"]',3,0,'available',2,8500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(34,2,'204','standard','images/rooms/unique/room-09.jpg','[\"images\\/rooms\\/unique\\/room-07.jpg\",\"images\\/rooms\\/unique\\/room-06.jpg\"]',2,0,'available',2,6500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(35,2,'205','standard','images/rooms/unique/room-08.jpg','[\"images\\/rooms\\/unique\\/room-02.jpg\",\"images\\/rooms\\/unique\\/room-05.jpg\"]',2,0,'available',2,6500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(36,2,'206','deluxe','images/rooms/unique/room-12.jpg','[\"images\\/rooms\\/unique\\/room-10.jpg\",\"images\\/rooms\\/unique\\/room-11.jpg\"]',3,0,'available',2,8500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(37,2,'301','standard','images/rooms/unique/room-01.jpg','[\"images\\/rooms\\/unique\\/room-03.jpg\",\"images\\/rooms\\/unique\\/room-04.jpg\"]',2,0,'available',3,6500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(38,2,'302','standard','images/rooms/unique/room-07.jpg','[\"images\\/rooms\\/unique\\/room-06.jpg\",\"images\\/rooms\\/unique\\/room-09.jpg\"]',2,0,'available',3,6500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(39,2,'303','deluxe','images/rooms/unique/room-02.jpg','[\"images\\/rooms\\/unique\\/room-05.jpg\",\"images\\/rooms\\/unique\\/room-08.jpg\"]',3,0,'available',3,8500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(40,2,'304','standard','images/rooms/unique/room-10.jpg','[\"images\\/rooms\\/unique\\/room-11.jpg\",\"images\\/rooms\\/unique\\/room-12.jpg\"]',2,0,'available',3,6500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(41,2,'305','standard','images/rooms/unique/room-03.jpg','[\"images\\/rooms\\/unique\\/room-04.jpg\",\"images\\/rooms\\/unique\\/room-01.jpg\"]',2,0,'available',3,6500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(42,2,'306','deluxe','images/rooms/unique/room-06.jpg','[\"images\\/rooms\\/unique\\/room-09.jpg\",\"images\\/rooms\\/unique\\/room-07.jpg\"]',3,0,'available',3,8500.00,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48');
/*!40000 ALTER TABLE `rooms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES ('TwmN0cKWu5Py5deXIaPKbFySvbQcojRBAFEg48dj',3,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJNcmo3TVM2OHpQOVdLenFHTnZycFBOZUlvOTNvZWI4SFlOaXZmNzVsIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDgwXC9kYXNoYm9hcmQiLCJyb3V0ZSI6ImRhc2hib2FyZCJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX0sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjozLCJwYXNzd29yZF9oYXNoX3dlYiI6IjdhNWI3OTk3ZGZjYmQ5YzNkNzNiMzY1ZTM2ZjRlOGZlNGE0YjMzY2Q2ODY4M2FlZTMyNDhhNDIzN2E1YTA0OTgifQ==',1797873754),('uskC8sShtlvRMoDI2j3yloZz5d2sFHpzxUG8L8nA',3,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248','eyJfdG9rZW4iOiJqYzRhcGdyM05CdnhyNkR5cndZMzhRcld2dHdXMXVVeHY2alhiS04wIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDgwXC9kYXNoYm9hcmQiLCJyb3V0ZSI6ImRhc2hib2FyZCJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX0sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjozLCJwYXNzd29yZF9oYXNoX3dlYiI6IjdhNWI3OTk3ZGZjYmQ5YzNkNzNiMzY1ZTM2ZjRlOGZlNGE0YjMzY2Q2ODY4M2FlZTMyNDhhNDIzN2E1YTA0OTgifQ==',1797873701),('vWnbhg9BvNCG2aiI9HpYwyWhsFxspSZB9doehUfm',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10248','eyJfdG9rZW4iOiJkbDQ3aHcxS2tUTmZuZHVxMDc3aHVQaDdwZWN0S3hBOGhhN2dkT0prIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDgwXC9sb2dpbiIsInJvdXRlIjoibG9naW4ifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==',1797873682);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_profiles`
--

DROP TABLE IF EXISTS `student_profiles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `student_profiles` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `registration_number` varchar(40) NOT NULL,
  `department` varchar(100) NOT NULL,
  `semester` tinyint(3) unsigned NOT NULL DEFAULT 1,
  `address` text DEFAULT NULL,
  `guardian_name` varchar(120) DEFAULT NULL,
  `guardian_phone` varchar(30) DEFAULT NULL,
  `medical_notes` text DEFAULT NULL,
  `check_in_status` varchar(20) NOT NULL DEFAULT 'pending',
  `discipline_status` varchar(20) NOT NULL DEFAULT 'clear',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `student_profiles_user_id_unique` (`user_id`),
  UNIQUE KEY `student_profiles_registration_number_unique` (`registration_number`),
  CONSTRAINT `student_profiles_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_profiles`
--

LOCK TABLES `student_profiles` WRITE;
/*!40000 ALTER TABLE `student_profiles` DISABLE KEYS */;
INSERT INTO `student_profiles` VALUES (1,3,'BS CS SP-2023-Eve-0212','Computer Science',3,'Rawalpindi, Punjab','Guardian of Insha Murtaza','0333-0000001',NULL,'checked_in','clear','2026-12-21 12:19:48','2026-12-21 12:19:48'),(2,4,'BS CS SP-2023-Eve-0213','Computer Science',4,'Rawalpindi, Punjab','Guardian of Ayesha Khan','0333-0000002',NULL,'checked_in','clear','2026-12-21 12:19:48','2026-12-21 12:19:48'),(3,5,'BS CS SP-2023-Eve-0214','Computer Science',5,'Rawalpindi, Punjab','Guardian of Hamza Ali','0333-0000003',NULL,'checked_in','clear','2026-12-21 12:19:48','2026-12-21 12:19:48'),(4,6,'BS CS SP-2023-Eve-0215','Computer Science',6,'Rawalpindi, Punjab','Guardian of Fatima Noor','0333-0000004',NULL,'checked_in','clear','2026-12-21 12:19:49','2026-12-21 12:19:49'),(5,7,'BS CS SP-2023-Eve-0216','Computer Science',3,'Rawalpindi, Punjab','Guardian of Bilal Ahmed','0333-0000005',NULL,'checked_in','clear','2026-12-21 12:19:49','2026-12-21 12:19:49'),(6,8,'BS CS SP-2023-Eve-0217','Computer Science',4,'Rawalpindi, Punjab','Guardian of Zainab Raza','0333-0000006',NULL,'checked_in','clear','2026-12-21 12:19:49','2026-12-21 12:19:49'),(7,9,'BS CS SP-2023-Eve-0218','Computer Science',5,'Rawalpindi, Punjab','Guardian of Usman Tariq','0333-0000007',NULL,'pending','clear','2026-12-21 12:19:49','2026-12-21 12:19:49'),(8,10,'BS CS SP-2023-Eve-0219','Computer Science',6,'Rawalpindi, Punjab','Guardian of Maryam Shah','0333-0000008',NULL,'pending','clear','2026-12-21 12:19:49','2026-12-21 12:19:49'),(9,11,'BS CS SP-2023-Eve-0220','Computer Science',3,'Rawalpindi, Punjab','Guardian of Ali Hassan','0333-0000009',NULL,'pending','clear','2026-12-21 12:19:50','2026-12-21 12:19:50'),(10,12,'BS CS SP-2023-Eve-0221','Computer Science',4,'Rawalpindi, Punjab','Guardian of Sana Iqbal','0333-0000010',NULL,'pending','clear','2026-12-21 12:19:50','2026-12-21 12:19:50');
/*!40000 ALTER TABLE `student_profiles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_requests`
--

DROP TABLE IF EXISTS `student_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `student_requests` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `student_id` bigint(20) unsigned NOT NULL,
  `type` varchar(30) NOT NULL DEFAULT 'leave',
  `subject` varchar(150) NOT NULL,
  `details` text DEFAULT NULL,
  `from_date` date DEFAULT NULL,
  `to_date` date DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'pending',
  `reviewed_by` bigint(20) unsigned DEFAULT NULL,
  `review_note` text DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `student_requests_reviewed_by_foreign` (`reviewed_by`),
  KEY `student_requests_student_id_status_index` (`student_id`,`status`),
  KEY `student_requests_status_index` (`status`),
  CONSTRAINT `student_requests_reviewed_by_foreign` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `student_requests_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_requests`
--

LOCK TABLES `student_requests` WRITE;
/*!40000 ALTER TABLE `student_requests` DISABLE KEYS */;
INSERT INTO `student_requests` VALUES (1,10,'leave','Weekend leave to visit family','Leaving Friday evening and returning Sunday night.','2026-12-25','2026-12-27','pending',NULL,NULL,NULL,'2026-12-21 12:19:50','2026-12-21 12:19:50'),(2,11,'leave','Medical appointment','Follow-up appointment at the hospital.','2026-12-24','2026-12-24','approved',1,'Approved, please return by 9 PM.','2026-12-20 12:19:50','2026-12-21 12:19:50','2026-12-21 12:19:50');
/*!40000 ALTER TABLE `student_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(20) NOT NULL DEFAULT 'student',
  `phone` varchar(30) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `last_login_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  KEY `users_role_index` (`role`),
  KEY `users_status_index` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Shamsa Bano','warden@hms.test',NULL,'$2y$12$ZC6ioxqNJWFUCiqTKKQJ.OOvrqZ1LXd7r9bqVtftGObSNw.MnxEdy','employee','0300-0000002','active',NULL,NULL,'2026-12-21 12:19:47','2026-12-21 12:19:47'),(2,'Hostel Clerk','clerk@hms.test',NULL,'$2y$12$noJYFKPL2PlnqT7EFdmdP.6XqqNAsbbnQH19X2Ic1koNJanIoyzA6','employee','0300-0000003','active',NULL,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(3,'Insha Murtaza','student1@hms.test',NULL,'$2y$12$N4xtkec4IuEoaNYleA8l3OWUC1cGaVi6lkiS23wnjEci/TU6fZ.yC','student','0311-0000001','active','2026-12-21 12:22:33',NULL,'2026-12-21 12:19:48','2026-12-21 12:22:33'),(4,'Ayesha Khan','student2@hms.test',NULL,'$2y$12$pw4igncTvU4gr6ymU4vfX.Lybx9lQ9v2ecxS8FrYS61iKgG84q1VS','student','0311-0000002','active',NULL,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(5,'Hamza Ali','student3@hms.test',NULL,'$2y$12$me.wJueMLiVS3bcQ83DEF.ERVf2m/0b6DvqkNpzJCmHni.o88Gp1S','student','0311-0000003','active',NULL,NULL,'2026-12-21 12:19:48','2026-12-21 12:19:48'),(6,'Fatima Noor','student4@hms.test',NULL,'$2y$12$aKjCz5NEfX9oRW1LSu/qQe7ibZB7RHzo60/MJYwgHgisVZSW0YmXm','student','0311-0000004','active',NULL,NULL,'2026-12-21 12:19:49','2026-12-21 12:19:49'),(7,'Bilal Ahmed','student5@hms.test',NULL,'$2y$12$.7QhWrKn7a3M2VF3.MIDkeCatuYah5xW5CFfzq4eJBKISTOse2FGu','student','0311-0000005','active',NULL,NULL,'2026-12-21 12:19:49','2026-12-21 12:19:49'),(8,'Zainab Raza','student6@hms.test',NULL,'$2y$12$jDVhE0vMrAICospEnEZmVOC9KUcx.z8ErqoUqH4.Qr9LKxK97bvPy','student','0311-0000006','active',NULL,NULL,'2026-12-21 12:19:49','2026-12-21 12:19:49'),(9,'Usman Tariq','student7@hms.test',NULL,'$2y$12$9wGmFEDXvvJaT0BqbGQzZOcE0d8hDvE/IM.lzxr48YxPzlisfytZu','student','0311-0000007','active',NULL,NULL,'2026-12-21 12:19:49','2026-12-21 12:19:49'),(10,'Maryam Shah','student8@hms.test',NULL,'$2y$12$pZmYh93JKqHxfSA/66oDkudzgiRTg4ek66b.aOxI1DQ8CcLQ4EzdS','student','0311-0000008','active',NULL,NULL,'2026-12-21 12:19:49','2026-12-21 12:19:49'),(11,'Ali Hassan','student9@hms.test',NULL,'$2y$12$C/R2C7k1Cq8iYXBg7y.nx.AQXE/jEUlCR3kxdFKk9zsRJYcVfTWRG','student','0311-0000009','active',NULL,NULL,'2026-12-21 12:19:50','2026-12-21 12:19:50'),(12,'Sana Iqbal','student10@hms.test',NULL,'$2y$12$0nupDlm4zZjfZ1htlIF/3OkJotWW/PyQSCC.T3KBje4W9DDTexupm','student','0311-0000010','active',NULL,NULL,'2026-12-21 12:19:50','2026-12-21 12:19:50');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'hms'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-21 22:25:38
