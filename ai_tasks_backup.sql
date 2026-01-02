-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
-- Host: localhost    Database: ai_tasks
-- ------------------------------------------------------
-- Server version	8.0.42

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
-- Table structure for table `assigned_tasks`
--

DROP TABLE IF EXISTS `assigned_tasks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assigned_tasks` (
  `id` int NOT NULL AUTO_INCREMENT,
  `assigned_by_user_id` int DEFAULT NULL,
  `assigned_to_user_id` int DEFAULT NULL,
  `assigned_to_email` varchar(100) DEFAULT NULL,
  `task_name` varchar(255) NOT NULL,
  `task_description` text,
  `due_date` date DEFAULT NULL,
  `status` enum('Pending','Ongoing','In Progress','Completed','Blocked') DEFAULT 'Pending',
  `project_id` int DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `date_assigned` date DEFAULT (curdate()),
  `time_assigned` time DEFAULT (curtime()),
  `department` enum('Digital','Graphics','Sales','Developer') DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UQ_assigned_task` (`assigned_to_user_id`,`task_name`,`due_date`),
  KEY `assigned_by_user_id` (`assigned_by_user_id`),
  KEY `project_id` (`project_id`),
  CONSTRAINT `assigned_tasks_ibfk_1` FOREIGN KEY (`assigned_by_user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `assigned_tasks_ibfk_2` FOREIGN KEY (`assigned_to_user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `assigned_tasks_ibfk_3` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assigned_tasks`
--

LOCK TABLES `assigned_tasks` WRITE;
/*!40000 ALTER TABLE `assigned_tasks` DISABLE KEYS */;
INSERT INTO `assigned_tasks` VALUES (1,3,2,'anuj@employee.com','Develop New Feature X','Implement the user authentication module for Project Aamra.','2025-07-15','Ongoing',1,'2025-07-10 11:21:51','2025-07-10','11:21:51','Developer'),(4,3,4,'jash@intern.com','UI Enhancement1 !','html,css','2025-07-17','Pending',1,'2025-07-10 12:10:13','2025-07-10','12:10:13','Graphics'),(9,3,18,'jashshah4444@gmail.com','UI Enhancement123','dbdbfbdbdfbdfbd','2025-07-18','Pending',4,'2025-07-18 11:07:52','2025-07-18','11:07:52','Developer'),(10,3,18,'jashshah4444@gmail.com','Shreya','huobyuvyov','2025-07-18','Pending',1,'2025-07-18 11:08:32','2025-07-18','11:08:32','Developer'),(12,3,17,'jashshah5121@gmail.com','Complete Project Till 24','complete project till 24 complete project till 24','2025-07-30','In Progress',5,'2025-07-20 00:09:02','2025-07-20','00:09:02','Sales'),(13,3,17,'jashshah5121@gmail.com','Project Till 24 Final12','project karna hai before 24 ','2025-07-24','Pending',5,'2025-07-20 00:16:39','2025-07-20','00:16:39','Sales'),(17,7,29,'jj@employee.com','Project Completed','project completed before 24','2025-07-23','Completed',3,'2025-07-23 15:20:59','2025-07-23','15:20:59','Developer'),(18,3,25,'imshreyasingh9@gmail.com','Complete Project Till 24','complete project till 24','2025-07-23','Completed',7,'2025-07-23 15:30:01','2025-07-23','15:30:01','Developer');
/*!40000 ALTER TABLE `assigned_tasks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `projects`
--

DROP TABLE IF EXISTS `projects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `projects` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `description` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `project_head_id` int DEFAULT NULL,
  `deadline_date` date DEFAULT NULL,
  `department` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `projects`
--

LOCK TABLES `projects` WRITE;
/*!40000 ALTER TABLE `projects` DISABLE KEYS */;
INSERT INTO `projects` VALUES (1,'Aamra Project','Website UI, contact form, and testimonials integration','2025-07-10 05:51:37',NULL,NULL,NULL),(2,'eVisitor System','Secure online visitor management platform','2025-07-10 05:51:37',NULL,NULL,NULL),(3,'task management','build its backend','2025-07-10 08:05:17',1,'2025-07-31','Developer'),(4,'Big FM','qwerty','2025-07-10 09:45:01',1,'2025-07-13','Developer'),(5,'Chat analyzer','ttt','2025-07-10 11:50:08',9,'2025-07-10','Sales'),(7,'chat summarizer','yynghjfdhyhn','2025-07-16 18:30:00',10,'2025-07-17','Graphics'),(12,'Fertilizer Prediction System','use random forest algorithm','2025-07-22 18:30:00',NULL,'2025-07-24','Developer');
/*!40000 ALTER TABLE `projects` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `submitted_tasks`
--

DROP TABLE IF EXISTS `submitted_tasks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `submitted_tasks` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `task_description` text NOT NULL,
  `status` varchar(50) DEFAULT NULL,
  `attachment` varchar(255) DEFAULT NULL,
  `ai_summary` text,
  `assigned_task_id` int DEFAULT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `assigned_task_id` (`assigned_task_id`),
  CONSTRAINT `submitted_tasks_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `submitted_tasks_ibfk_2` FOREIGN KEY (`assigned_task_id`) REFERENCES `assigned_tasks` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `submitted_tasks`
--

LOCK TABLES `submitted_tasks` WRITE;
/*!40000 ALTER TABLE `submitted_tasks` DISABLE KEYS */;
INSERT INTO `submitted_tasks` VALUES (1,17,'almost done ','Completed',NULL,'AI summary could not be generated.',13,'2025-07-20 00:18:18'),(2,17,'Of course. Here is an example of a task that requires summarization. I will provide the original text and then show you a few different ways to summarize it.\r\n\r\nExample Task: Summarize the following text.\r\nOriginal Text\r\nThe discovery of thousands of exoplanetsΓÇöplanets orbiting stars other than our SunΓÇöhas revolutionized our understanding of the cosmos. For centuries, the existence of such worlds was purely theoretical. The breakthrough came with the development of highly sensitive detection methods, the most successful of which is the \"transit method.\"\r\n\r\nThe transit method works by monitoring the brightness of a star over time. If a planet\'s orbit is aligned just right from our perspective, it will pass in front of its star, causing a tiny, periodic dip in the star\'s light. It\'s like observing a fly passing in front of a distant, bright lightbulb. The Kepler Space Telescope, launched by NASA in 2009, was a master of this technique. By staring at a single patch of sky containing over 150,000 stars for four years, Kepler single-handedly confirmed the existence of thousands of exoplanets.','In Progress',NULL,'AI summary could not be generated.',13,'2025-07-20 21:30:04'),(3,25,'hellooooo','In Progress',NULL,'AI summary could not be generated.',NULL,'2025-07-20 21:35:50'),(4,25,'hellooo','In Progress',NULL,'AI summary could not be generated.',NULL,'2025-07-20 21:45:26'),(5,25,'helloooooo','In Progress',NULL,'Hello! How can I assist you today?',NULL,'2025-07-20 21:57:59'),(6,25,'Of course. Here is an example of a task that requires summarization. I will provide the original text and then show you a few different ways to summarize it.\r\n\r\nExample Task: Summarize the following text.\r\nOriginal Text\r\nThe discovery of thousands of exoplanetsΓÇöplanets orbiting stars other than our SunΓÇöhas revolutionized our understanding of the cosmos. For centuries, the existence of such worlds was purely theoretical. The breakthrough came with the development of highly sensitive detection methods, the most successful of which is the \"transit method.\"\r\n\r\nThe transit method works by monitoring the brightness of a star over time. If a planet\'s orbit is aligned just right from our perspective, it will pass in front of its star, causing a tiny, periodic dip in the star\'s light. It\'s like observing a fly passing in front of a distant, bright lightbulb. The Kepler Space Telescope, launched by NASA in 2009, was a master of this technique. By staring at a single patch of sky containing over 150,000 stars for four years, Kepler single-handedly confirmed the existence of thousands of exoplanets.\r\n\r\nKepler\'s data revealed that planets are not rare but are, in fact, incredibly common. It showed that on average, there is at least one planet for every star in our galaxy. The mission discovered a wide variety of worlds, from \"Hot Jupiters\" orbiting perilously close to their stars to rocky \"Super-Earths\" that are larger than our own planet.\r\n\r\nBuilding on Kepler\'s legacy, the Transiting Exoplanet Survey Satellite (TESS), launched in 2018, is now conducting an all-sky survey to find exoplanets around the nearest and brightest stars. These nearby worlds are prime candidates for follow-up studies by more powerful observatories, like the James Webb Space Telescope (JWST), which can analyze their atmospheres for chemical signatures, potentially including signs of life.','In Progress',NULL,'The text discusses the impact of discoveries of exoplanets on our understanding of the universe, achieved through advanced detection methods like the transit method. It highlights the success of the Kepler Space Telescope in confirming thousands of exoplanets and the commonality of planets in the galaxy. The text also mentions the contribution of the Transiting Exoplanet Survey Satellite (TESS) and the potential for further studies using advanced observatories like the James Webb Space Telescope (JWST).',NULL,'2025-07-20 21:58:57'),(7,25,'Of course. Here is an example of a task that requires summarization. I will provide the original text and then show you a few different ways to summarize it. Example Task: Summarize the following text. Original Text The discovery of thousands of exoplanetsΓÇöplanets orbiting stars other than our SunΓÇöhas revolutionized our understanding of the cosmos. For centuries, the existence of such worlds was purely theoretical. The breakthrough came with the development of highly sensitive detection methods, the most successful of which is the \"transit method.\" The transit method works by monitoring the brightness of a star over time. If a planet\'s orbit is aligned just right from our perspective, it will pass in front of its star, causing a tiny, periodic dip in the star\'s light. It\'s like observing a fly passing in front of a distant, bright lightbulb. The Kepler Space Telescope, launched by NASA in 2009, was a master of this technique. By staring at a single patch of sky containing over 150,000 stars for four years, Kepler single-handedly confirmed the existence of thousands of exoplanets. Kepler\'s data revealed that planets are not rare but are, in fact, incredibly common. It showed that on average, there is at least one planet for every star in our galaxy. The mission discovered a wide variety of worlds, from \"Hot Jupiters\" orbiting perilously close to their stars to rocky \"Super-Earths\" that are larger than our own planet. Building on Kepler\'s legacy, the Transiting Exoplanet Survey Satellite (TESS), launched in 2018, is now conducting an all-sky survey to find exoplanets around the nearest and brightest stars. These nearby worlds are prime candidates for follow-up studies by more powerful observatories, like the James Webb Space Telescope (JWST), which can analyze their atmospheres for chemical signatures, potentially including signs of life.','In Progress',NULL,'The discovery of thousands of exoplanets has transformed our cosmic understanding through advanced detection methods like the transit technique. The Kepler Space Telescope confirmed the existence of numerous exoplanets and revealed their commonality. TESS, launched in 2018, is now searching for exoplanets around nearby stars, with potential follow-up analysis by the JWST for signs of life.',NULL,'2025-07-20 22:18:21'),(8,25,'Of course. Here is an example of a task that requires summarization. I will provide the original text and then show you a few different ways to summarize it. Example Task: Summarize the following text. Original Text The discovery of thousands of exoplanetsΓÇöplanets orbiting stars other than our SunΓÇöhas revolutionized our understanding of the cosmos. For centuries, the existence of such worlds was purely theoretical. The breakthrough came with the development of highly sensitive detection methods, the most successful of which is the \"transit method.\" The transit method works by monitoring the brightness of a star over time. If a planet\'s orbit is aligned just right from our perspective, it will pass in front of its star, causing a tiny, periodic dip in the star\'s light. It\'s like observing a fly passing in front of a distant, bright lightbulb. The Kepler Space Telescope, launched by NASA in 2009, was a master of this technique. By staring at a single patch of sky containing over 150,000 stars for four years, Kepler single-handedly confirmed the existence of thousands of exoplanets. Kepler\'s data revealed that planets are not rare but are, in fact, incredibly common. It showed that on average, there is at least one planet for every star in our galaxy. The mission discovered a wide variety of worlds, from \"Hot Jupiters\" orbiting perilously close to their stars to rocky \"Super-Earths\" that are larger than our own planet. Building on Kepler\'s legacy, the Transiting Exoplanet Survey Satellite (TESS), launched in 2018, is now conducting an all-sky survey to find exoplanets around the nearest and brightest stars. These nearby worlds are prime candidates for follow-up studies by more powerful observatories, like the James Webb Space Telescope (JWST), which can analyze their atmospheres for chemical signatures, potentially including signs of life.','In Progress',NULL,'The text discusses the discovery of exoplanets using sensitive detection methods like the transit method. It highlights the role of the Kepler Space Telescope in confirming thousands of exoplanets and the subsequent work by the Transiting Exoplanet Survey Satellite (TESS) to find exoplanets around nearby stars. The goal is to analyze these worlds for potential signs of life using observatories like the James Webb Space Telescope (JWST).',NULL,'2025-07-20 22:30:46'),(9,26,'hellooooo','In Progress',NULL,'Hello! How can I assist you today?',NULL,'2025-07-20 22:37:44'),(10,27,'hellooooo','In Progress',NULL,'Hello! How can I assist you today?',NULL,'2025-07-20 22:42:18'),(11,17,'hellooooo','In Progress',NULL,'Hello! How can I assist you today?',NULL,'2025-07-20 22:46:34'),(12,17,'helloooo','Ongoing',NULL,'Hello! How can I assist you today?',NULL,'2025-07-20 23:03:25'),(13,17,'helloo','Ongoing',NULL,'Hello! How can I assist you today?',NULL,'2025-07-21 11:04:51'),(14,28,'jash is 21 years old','Ongoing',NULL,'jash is 21 years old.',NULL,'2025-07-21 15:23:57'),(15,29,'hello','Ongoing',NULL,'Hello! How can I assist you today?',NULL,'2025-07-22 13:47:48'),(16,29,'In short, you\'ve taken a functional application and transformed it into a more secure, professional, and maintainable project. This is a fantastic set of improvements that showcases a strong understanding of web development best practices.','Completed',NULL,'The application has been enhanced to improve security, professionalism, and maintainability, demonstrating a solid understanding of web development best practices.',17,'2025-07-23 15:23:12'),(17,25,'In short, you\'ve taken a functional application and transformed it into a more secure, professional, and maintainable project. This is a fantastic set of improvements that showcases a strong understanding of web development best practices.','Completed',NULL,'The application was enhanced to be more secure, professional, and maintainable, demonstrating a deep comprehension of web development best practices.',18,'2025-07-23 15:31:45'),(18,25,'In short, you\'ve taken a functional application and transformed it into a more secure, professional, and maintainable project. This is a fantastic set of improvements that showcases a strong understanding of web development best practices.','Completed',NULL,'The application has been enhanced to be more secure, professional, and maintainable, demonstrating a deep understanding of web development best practices.',18,'2025-07-23 15:33:31');
/*!40000 ALTER TABLE `submitted_tasks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  `role` enum('superadmin','admin','employee','intern') DEFAULT NULL,
  `assigned_head` varchar(100) DEFAULT NULL,
  `department` enum('Digital','Graphics','Sales','Developer') DEFAULT 'Digital',
  `is_active` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Shreya S','shreya@admin.com','admin123','admin',NULL,'Digital',0),(2,'Anuj S','anuj@employee.com','123','employee','shreya@admin.com','Developer',0),(3,'Pratik K','pratik@superadmin.com','123321','superadmin',NULL,'Sales',1),(4,'Jash S','jash@intern.com','intern123','intern','shreya@admin.com','Graphics',0),(7,'Rohit','rohit@admin.com','admin123','admin',NULL,'Developer',1),(8,'Aditiya','aditiya@admin.com','admin456','admin',NULL,'Digital',1),(9,'Rohan','rohan@admin.com','admin789','admin',NULL,'Sales',1),(10,'Ashish','ashish@admin.com','admin101','admin',NULL,'Graphics',1),(12,'pratik nitin gandole','pratikgandole@gmail.com','Pass@123','employee','rohit@admin.com','Developer',0),(17,'Shreya Singh2','jashshah5121@gmail.com','123','employee','shreya@admin.com','Sales',0),(18,'Shreya Singh3','jashshah4444@gmail.com','123','employee','shreya@admin.com','Developer',0),(19,'vinit','j@intern.com','123456','employee','1','Developer',0),(20,'Shreya Singh','s@admin.com','shreya123','admin','7','Developer',1),(21,'pratik nitin gandole','pratik1@superadmin.com','1234561','employee','9','Developer',1),(22,'vinit','pratik@superadmin.comqwqwq','123456','admin','8','Digital',0),(23,'vinit','vinit@admin.com','1234567','admin','8','Graphics',0),(24,'Shubh','pratik@1212.com','123456','employee','10','Graphics',1),(25,'Shreya Singh','imshreyasingh9@gmail.com','jash123','employee','20','Developer',1),(26,'Mahek','M@123.com','m123','employee','20','Developer',0),(27,'vinit','v@123.com','v123','employee','25','Developer',1),(28,'Jash Shah','j@employee.com','123456','employee','7','Developer',0),(29,'Jash Shah','jj@employee.com','123456','employee','7','Developer',1),(30,'Shivani','s@123.com','456','employee','20','Developer',0),(31,'Gaurvi','g@123.com','gaurvi123','intern','20','Developer',0),(32,'Vinit','v@456.com','123456','employee',NULL,'Sales',1);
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

-- Dump completed on 2025-07-24 18:21:27
