-- MySQL dump 10.13  Distrib 8.0.28, for Win64 (x86_64)
--
-- Host: localhost    Database: qalqon_ai
-- ------------------------------------------------------
-- Server version	8.0.28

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
-- Table structure for table `feedbacks`
--

DROP TABLE IF EXISTS `feedbacks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `feedbacks` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `author_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `author_grade` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `rating` int DEFAULT '5',
  `status` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT 'Ko''rib chiqilmoqda',
  `ai_reply` text COLLATE utf8mb4_unicode_ci,
  `upvotes` int DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feedbacks`
--

LOCK TABLES `feedbacks` WRITE;
/*!40000 ALTER TABLE `feedbacks` DISABLE KEYS */;
INSERT INTO `feedbacks` VALUES (1,1,'Madina Karimova','10-sinf','Taklif','Fizika va Kimyo kurslarini ham qo\'shish','Matematika va Ingliz tili juda zo\'r ishlayapti. Kelajakda 8-11-sinflar uchun Fizika va Kimyo bo\'yicha ham 30 daqiqalik AI darslar qo\'shilsa ajoyib bo\'lardi!',5,'Ko\'rib chiqilmoqda','Ajoyib taklif, Madina! Fizika va Kimyo modullari Qalqon AI 2027-yilgi yo\'l xaritasiga kiritilgan. Qo\'llab-quvvatlaganingiz uchun rahmat!',42,'2026-12-22 17:16:56'),(2,2,'Javohir Tursunov','Ota-ona','Ota-onalar uchun','Ota-onalar uchun Telegram haftalik hisobot','Farzandimning haftalik dars natijalari, 10 talik test ballari va reytingdagi o\'rni Telegram bot orqali kelib tursa juda qulay bo\'lardi.',5,'Rejalashtirildi','Fikringiz uchun katta rahmat! Ota-onalar nazorati uchun haftalik Telegram hisobot xizmati ustida ish olib boryapmiz.',28,'2026-12-22 17:16:56');
/*!40000 ALTER TABLE `feedbacks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `questions`
--

DROP TABLE IF EXISTS `questions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `questions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `subject` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `level` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT 'O''rta',
  `difficulty` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'Oson',
  `points` int DEFAULT '10',
  `question` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` json NOT NULL,
  `answer` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `questions`
--

LOCK TABLES `questions` WRITE;
/*!40000 ALTER TABLE `questions` DISABLE KEYS */;
INSERT INTO `questions` VALUES (1,'Matematika','O\'rta','Oson',10,'Ifodaning qiymatini hisoblang: log_4(64) + 5','[\"8\", \"6\", \"9\", \"10\"]','8'),(2,'Matematika','O\'rta','Oson',10,'f(x) = x³ funksiyaning hosilasini toping:','[\"3x²\", \"x²\", \"3x\", \"2x³\"]','3x²'),(3,'Matematika','Boshlang\'ich','Oson',10,'2x - 10 = 14 tenglamani yeching:','[\"12\", \"10\", \"8\", \"14\"]','12'),(4,'Matematika','O\'rta','O\'rta',20,'sin(30°) + cos(60°) nimaga teng?','[\"1\", \"0.5\", \"2\", \"0\"]','1'),(5,'Matematika','Yuqori','Qiyin',30,'x² - 5x + 6 = 0 tenglamaning ildizlari yig\'indisi?','[\"5\", \"6\", \"-5\", \"1\"]','5'),(6,'Matematika','Boshlang\'ich','Oson',10,'Uchburchakning ichki burchaklari yig\'indisi nechaga teng?','[\"180°\", \"90°\", \"360°\", \"270°\"]','180°'),(7,'Matematika','Yuqori','Qiyin',30,'∫ 2x dx integralni hisoblang:','[\"x² + C\", \"2x² + C\", \"x + C\", \"2 + C\"]','x² + C'),(8,'Ingliz tili','Boshlang\'ich','Oson',10,'To\'g\'ri artiklni tanlang: I have ___ apple in my bag.','[\"the\", \"an\", \"no article\", \"a\"]','an'),(9,'Ingliz tili','O\'rta','O\'rta',20,'Bo\'sh joyni to\'ldiring: They ___ studying English since 2024.','[\"has been\", \"have been\", \"was\", \"are\"]','have been'),(10,'Ingliz tili','Boshlang\'ich','Oson',10,'She ___ to school every day.','[\"go\", \"goes\", \"going\", \"went\"]','goes'),(11,'Ingliz tili','Yuqori','Qiyin',30,'If I ___ you, I would study harder.','[\"am\", \"was\", \"were\", \"be\"]','were'),(12,'Ingliz tili','O\'rta','O\'rta',20,'This book ___ written by Alisher Navoi.','[\"is\", \"was\", \"were\", \"been\"]','was'),(13,'Ingliz tili','Yuqori','Qiyin',30,'By next year, I ___ my university degree.','[\"will finish\", \"will have finished\", \"finished\", \"am finishing\"]','will have finished'),(14,'Mental Arifmetika','Boshlang\'ich','Oson',10,'15 + 27 - 12 = ?','[\"30\", \"28\", \"32\", \"26\"]','30'),(15,'Mental Arifmetika','O\'rta','O\'rta',20,'45 + 38 - 19 = ?','[\"64\", \"62\", \"66\", \"58\"]','64'),(16,'Mental Arifmetika','Yuqori','Qiyin',30,'12 × 8 - 16 = ?','[\"80\", \"76\", \"84\", \"72\"]','80'),(17,'Mental Arifmetika','O\'rta','O\'rta',20,'125 - 48 + 23 = ?','[\"100\", \"98\", \"102\", \"95\"]','100'),(18,'Matematika','Boshlang\'ich','Oson',10,'15% ning 200 dan qiymati nechaga teng?','[\"25\", \"30\", \"35\", \"20\"]','30'),(19,'Matematika','Boshlang\'ich','Oson',10,'Kvadratning tomoni 7 sm bo\'lsa, uning yuzi nechaga teng?','[\"28 sm²\", \"49 sm²\", \"14 sm²\", \"42 sm²\"]','49 sm²'),(20,'Matematika','O\'rta','O\'rta',20,'√144 + √81 ifodaning qiymatini toping:','[\"21\", \"19\", \"23\", \"25\"]','21'),(21,'Matematika','O\'rta','O\'rta',20,'2^x = 32 tenglamadan x ni toping:','[\"4\", \"5\", \"6\", \"3\"]','5'),(22,'Matematika','Yuqori','Qiyin',30,'lim (x→2) (x² - 4)/(x - 2) limitni hisoblang:','[\"2\", \"4\", \"0\", \"Cheksiz\"]','4'),(23,'Ingliz tili','Boshlang\'ich','Oson',10,'My brother ___ a doctor.','[\"am\", \"is\", \"are\", \"be\"]','is'),(24,'Ingliz tili','Boshlang\'ich','Oson',10,'We ___ football yesterday.','[\"play\", \"played\", \"playing\", \"plays\"]','played'),(25,'Ingliz tili','O\'rta','O\'rta',20,'I have lived in Tashkent ___ 5 years.','[\"since\", \"for\", \"during\", \"from\"]','for'),(26,'Ingliz tili','O\'rta','O\'rta',20,'Choose the synonym of \"Fast\":','[\"Slow\", \"Quick\", \"Heavy\", \"Quiet\"]','Quick'),(27,'Ingliz tili','Yuqori','Qiyin',30,'Had I known about the meeting, I ___ attended.','[\"will have\", \"would have\", \"would\", \"had\"]','would have'),(28,'Mental Arifmetika','Boshlang\'ich','Oson',10,'24 + 18 - 10 = ?','[\"32\", \"30\", \"34\", \"28\"]','32'),(29,'Mental Arifmetika','Boshlang\'ich','Oson',10,'9 × 7 + 7 = ?','[\"70\", \"63\", \"72\", \"68\"]','70'),(30,'Mental Arifmetika','O\'rta','O\'rta',20,'64 ÷ 8 + 37 = ?','[\"45\", \"43\", \"47\", \"41\"]','45'),(31,'Mental Arifmetika','O\'rta','O\'rta',20,'15 × 6 - 25 = ?','[\"65\", \"70\", \"60\", \"55\"]','65'),(32,'Mental Arifmetika','Yuqori','Qiyin',30,'14 × 12 - 18 = ?','[\"150\", \"148\", \"152\", \"160\"]','150'),(33,'Mental Arifmetika','Yuqori','Qiyin',30,'250 - 85 + 35 = ?','[\"200\", \"190\", \"210\", \"195\"]','200');
/*!40000 ALTER TABLE `questions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `test_results`
--

DROP TABLE IF EXISTS `test_results`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `test_results` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `subject` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `correct_count` int NOT NULL,
  `total_questions` int DEFAULT '10',
  `points_earned` int NOT NULL,
  `tab_switches` int DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `test_results_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `test_results`
--

LOCK TABLES `test_results` WRITE;
/*!40000 ALTER TABLE `test_results` DISABLE KEYS */;
INSERT INTO `test_results` VALUES (1,7,'Matematika',3,10,60,4,'2026-12-22 17:38:42'),(2,7,'Matematika',0,10,0,0,'2026-12-22 17:51:02');
/*!40000 ALTER TABLE `test_results` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password_hash` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `grade` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT 'Talaba (OTM)',
  `level` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT 'O''rta',
  `points` int DEFAULT '0',
  `streak` int DEFAULT '1',
  `is_premium` tinyint(1) DEFAULT '1',
  `parent_pin` varchar(4) COLLATE utf8mb4_unicode_ci DEFAULT '1234',
  `referral_code` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `referrals_count` int DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `referral_code` (`referral_code`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (7,'Azimbek','azimbek','8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92',NULL,'Talaba (OTM)','O\'rta',240,1,1,'1234','QALQON-YND6',2,'2026-12-22 17:16:55'),(8,'Azizbek','azizbek','481f6cc0511143ccdd7e2d1b1b94faf0a700a8b49cd13922a70b5ae28acaa8c5',NULL,'9-sinf','O\'rta',50,1,1,'1234','QALQON-B4ZF',1,'2026-12-22 18:12:53');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-22 23:54:34
