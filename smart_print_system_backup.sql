-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: smart_print_system
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Current Database: `smart_print_system`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `smart_print_system` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `smart_print_system`;

--
-- Table structure for table `print_jobs`
--

DROP TABLE IF EXISTS `print_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `print_jobs` (
  `job_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `printer_id` int DEFAULT NULL,
  `priority` int DEFAULT '3',
  `pages` int NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'waiting',
  `submitted_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `started_at` timestamp NULL DEFAULT NULL,
  `completed_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`job_id`),
  KEY `idx_print_jobs_status` (`status`),
  KEY `idx_print_jobs_priority_submitted` (`priority` DESC,`submitted_at`,`job_id`),
  KEY `idx_print_jobs_user` (`user_id`),
  KEY `idx_print_jobs_printer` (`printer_id`),
  CONSTRAINT `fk_print_jobs_printer` FOREIGN KEY (`printer_id`) REFERENCES `printers` (`printer_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_print_jobs_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `print_jobs_chk_1` CHECK ((`priority` between 1 and 3)),
  CONSTRAINT `print_jobs_chk_2` CHECK ((`pages` > 0)),
  CONSTRAINT `print_jobs_chk_3` CHECK ((`status` in (_utf8mb4'waiting',_utf8mb4'printing',_utf8mb4'completed',_utf8mb4'failed')))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `print_jobs`
--

LOCK TABLES `print_jobs` WRITE;
/*!40000 ALTER TABLE `print_jobs` DISABLE KEYS */;
INSERT INTO `print_jobs` VALUES (1,1,NULL,3,5,'waiting','2026-11-21 15:55:03',NULL,NULL),(2,2,NULL,2,10,'waiting','2026-11-21 15:55:03',NULL,NULL),(3,3,NULL,1,3,'waiting','2026-11-21 15:55:03',NULL,NULL),(4,4,NULL,3,15,'waiting','2026-11-21 15:55:03',NULL,NULL),(5,5,NULL,2,7,'waiting','2026-11-21 15:55:03',NULL,NULL),(6,6,NULL,1,20,'waiting','2026-11-21 15:55:03',NULL,NULL),(7,7,NULL,3,2,'waiting','2026-11-21 15:55:03',NULL,NULL),(8,8,NULL,2,12,'waiting','2026-11-21 15:55:03',NULL,NULL),(9,9,NULL,1,8,'waiting','2026-11-21 15:55:03',NULL,NULL),(10,10,NULL,3,4,'waiting','2026-11-21 15:55:03',NULL,NULL);
/*!40000 ALTER TABLE `print_jobs` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_print_jobs_priority_check` BEFORE INSERT ON `print_jobs` FOR EACH ROW BEGIN
    IF NEW.priority < 1 OR NEW.priority > 3 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Priority must be between 1 and 3';
    END IF;

    IF NEW.pages <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Pages must be greater than zero';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_print_jobs_priority_check_update` BEFORE UPDATE ON `print_jobs` FOR EACH ROW BEGIN
    IF NEW.priority < 1 OR NEW.priority > 3 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Priority must be between 1 and 3';
    END IF;

    IF NEW.pages <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Pages must be greater than zero';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_print_jobs_after_delete` AFTER DELETE ON `print_jobs` FOR EACH ROW BEGIN
    
    IF OLD.status = 'printing' AND OLD.printer_id IS NOT NULL THEN
        UPDATE printers
        SET status = 'available'
        WHERE printer_id = OLD.printer_id AND status = 'busy';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `printers`
--

DROP TABLE IF EXISTS `printers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `printers` (
  `printer_id` int NOT NULL AUTO_INCREMENT,
  `printer_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `location` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'available',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`printer_id`),
  KEY `idx_printers_status` (`status`),
  CONSTRAINT `printers_chk_1` CHECK ((`status` in (_utf8mb4'available',_utf8mb4'busy',_utf8mb4'offline')))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `printers`
--

LOCK TABLES `printers` WRITE;
/*!40000 ALTER TABLE `printers` DISABLE KEYS */;
INSERT INTO `printers` VALUES (1,'HP LaserJet Pro 400','Library - Floor 1','available','2026-11-21 15:55:03','2026-11-21 15:55:03'),(2,'Canon imageRUNNER 2525','Computer Lab - Room 101','available','2026-11-21 15:55:03','2026-11-21 15:55:03'),(3,'Brother HL-L8360CDW','Engineering Building - Room 205','available','2026-11-21 15:55:03','2026-11-21 15:55:03'),(4,'Epson WorkForce Pro WF-C5790','Admin Building - Room 10','available','2026-11-21 15:55:03','2026-11-21 15:55:03'),(5,'Xerox VersaLink B600','Library - Floor 2','offline','2026-11-21 15:55:03','2026-11-21 15:55:03');
/*!40000 ALTER TABLE `printers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`),
  KEY `idx_users_email` (`email`),
  KEY `idx_users_role` (`role`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Alice Johnson','alice.johnson@university.edu','student','2026-11-21 15:55:03','2026-11-21 15:55:03'),(2,'Bob Smith','bob.smith@university.edu','student','2026-11-21 15:55:03','2026-11-21 15:55:03'),(3,'Carol Williams','carol.williams@university.edu','faculty','2026-11-21 15:55:03','2026-11-21 15:55:03'),(4,'David Brown','david.brown@university.edu','staff','2026-11-21 15:55:03','2026-11-21 15:55:03'),(5,'Eve Davis','eve.davis@university.edu','student','2026-11-21 15:55:03','2026-11-21 15:55:03'),(6,'Frank Miller','frank.miller@university.edu','faculty','2026-11-21 15:55:03','2026-11-21 15:55:03'),(7,'Grace Wilson','grace.wilson@university.edu','student','2026-11-21 15:55:03','2026-11-21 15:55:03'),(8,'Henry Moore','henry.moore@university.edu','staff','2026-11-21 15:55:03','2026-11-21 15:55:03'),(9,'Ivy Taylor','ivy.taylor@university.edu','student','2026-11-21 15:55:03','2026-11-21 15:55:03'),(10,'Jack Anderson','jack.anderson@university.edu','faculty','2026-11-21 15:55:03','2026-11-21 15:55:03');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_active_printing`
--

DROP TABLE IF EXISTS `v_active_printing`;
/*!50001 DROP VIEW IF EXISTS `v_active_printing`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_active_printing` AS SELECT 
 1 AS `job_id`,
 1 AS `user_id`,
 1 AS `user_name`,
 1 AS `printer_id`,
 1 AS `printer_name`,
 1 AS `location`,
 1 AS `priority`,
 1 AS `pages`,
 1 AS `started_at`,
 1 AS `elapsed_seconds`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_waiting_queue`
--

DROP TABLE IF EXISTS `v_waiting_queue`;
/*!50001 DROP VIEW IF EXISTS `v_waiting_queue`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_waiting_queue` AS SELECT 
 1 AS `job_id`,
 1 AS `user_id`,
 1 AS `user_name`,
 1 AS `user_email`,
 1 AS `user_role`,
 1 AS `priority`,
 1 AS `pages`,
 1 AS `status`,
 1 AS `submitted_at`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping events for database 'smart_print_system'
--

--
-- Dumping routines for database 'smart_print_system'
--
/*!50003 DROP PROCEDURE IF EXISTS `AssignJobToPrinter` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `AssignJobToPrinter`(
    IN p_job_id INT,
    IN p_printer_id INT,
    OUT p_success BOOLEAN
)
BEGIN
    DECLARE v_job_status VARCHAR(20);
    DECLARE v_printer_status VARCHAR(20);

    
    SELECT status INTO v_job_status FROM print_jobs WHERE job_id = p_job_id FOR UPDATE;

    
    SELECT status INTO v_printer_status FROM printers WHERE printer_id = p_printer_id FOR UPDATE;

    IF v_job_status = 'waiting' AND v_printer_status = 'available' THEN
        UPDATE print_jobs
        SET printer_id = p_printer_id, status = 'printing', started_at = CURRENT_TIMESTAMP
        WHERE job_id = p_job_id;

        UPDATE printers
        SET status = 'busy'
        WHERE printer_id = p_printer_id;

        SET p_success = TRUE;
    ELSE
        SET p_success = FALSE;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `CompleteJob` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `CompleteJob`(
    IN p_job_id INT,
    IN p_printer_id INT,
    IN p_status VARCHAR(20) 
)
BEGIN
    UPDATE print_jobs
    SET status = p_status, completed_at = CURRENT_TIMESTAMP
    WHERE job_id = p_job_id AND status = 'printing';

    UPDATE printers
    SET status = 'available'
    WHERE printer_id = p_printer_id AND status = 'busy';
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GetNextJobForPrinter` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `GetNextJobForPrinter`(
    OUT p_job_id INT,
    OUT p_user_id INT,
    OUT p_priority INT,
    OUT p_pages INT
)
BEGIN
    DECLARE v_printer_id INT;

    
    
    SELECT job_id, user_id, priority, pages
    INTO p_job_id, p_user_id, p_priority, p_pages
    FROM print_jobs
    WHERE status = 'waiting'
    ORDER BY priority DESC, submitted_at ASC, job_id ASC
    LIMIT 1
    FOR UPDATE;

    
    IF p_job_id IS NULL THEN
        SELECT NULL, NULL, NULL, NULL;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Current Database: `smart_print_system`
--

USE `smart_print_system`;

--
-- Final view structure for view `v_active_printing`
--

/*!50001 DROP VIEW IF EXISTS `v_active_printing`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = cp850 */;
/*!50001 SET character_set_results     = cp850 */;
/*!50001 SET collation_connection      = cp850_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_active_printing` AS select `pj`.`job_id` AS `job_id`,`pj`.`user_id` AS `user_id`,`u`.`name` AS `user_name`,`pj`.`printer_id` AS `printer_id`,`pr`.`printer_name` AS `printer_name`,`pr`.`location` AS `location`,`pj`.`priority` AS `priority`,`pj`.`pages` AS `pages`,`pj`.`started_at` AS `started_at`,timestampdiff(SECOND,`pj`.`started_at`,now()) AS `elapsed_seconds` from ((`print_jobs` `pj` join `users` `u` on((`pj`.`user_id` = `u`.`user_id`))) join `printers` `pr` on((`pj`.`printer_id` = `pr`.`printer_id`))) where (`pj`.`status` = 'printing') */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_waiting_queue`
--

/*!50001 DROP VIEW IF EXISTS `v_waiting_queue`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = cp850 */;
/*!50001 SET character_set_results     = cp850 */;
/*!50001 SET collation_connection      = cp850_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_waiting_queue` AS select `pj`.`job_id` AS `job_id`,`pj`.`user_id` AS `user_id`,`u`.`name` AS `user_name`,`u`.`email` AS `user_email`,`u`.`role` AS `user_role`,`pj`.`priority` AS `priority`,`pj`.`pages` AS `pages`,`pj`.`status` AS `status`,`pj`.`submitted_at` AS `submitted_at` from (`print_jobs` `pj` join `users` `u` on((`pj`.`user_id` = `u`.`user_id`))) where (`pj`.`status` = 'waiting') order by `pj`.`priority` desc,`pj`.`submitted_at`,`pj`.`job_id` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-18 14:53:43
