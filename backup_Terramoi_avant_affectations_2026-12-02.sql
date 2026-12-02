/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.8.6-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: Terramoi
-- ------------------------------------------------------
-- Server version	11.8.6-MariaDB-0+deb13u1 from Debian

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `annees`
--

DROP TABLE IF EXISTS `annees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `annees` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `annee` int(10) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `annees_annee_unique` (`annee`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `annees`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `annees` WRITE;
/*!40000 ALTER TABLE `annees` DISABLE KEYS */;
INSERT INTO `annees` VALUES
(1,2026,'2026-09-23 13:03:23','2026-09-23 13:03:23');
/*!40000 ALTER TABLE `annees` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `clients`
--

DROP TABLE IF EXISTS `clients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `clients` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `nom` varchar(255) DEFAULT NULL,
  `prenom` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `telephone` varchar(255) DEFAULT NULL,
  `adresse` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `clients_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clients`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `clients` WRITE;
/*!40000 ALTER TABLE `clients` DISABLE KEYS */;
INSERT INTO `clients` VALUES
(1,'2026-09-23 13:03:42','2026-12-02 12:40:11','Martin','Alex','alex.martin.demo@terramoi.test','0600000001','1 rue des Jardins, 94000 Créteil'),
(2,'2026-12-02 12:40:11','2026-12-02 12:40:11','Bernard','Camille','client02.demo@terramoi.test','0600000002','2 rue des Jardins, 94000 Créteil'),
(3,'2026-12-02 12:40:11','2026-12-02 12:40:11','Dubois','Thomas','client03.demo@terramoi.test','0600000003','3 rue des Jardins, 94000 Créteil'),
(4,'2026-12-02 12:40:11','2026-12-02 12:40:11','Thomas','Léa','client04.demo@terramoi.test','0600000004','4 rue des Jardins, 94000 Créteil'),
(5,'2026-12-02 12:40:11','2026-12-02 12:40:11','Robert','Hugo','client05.demo@terramoi.test','0600000005','5 rue des Jardins, 94000 Créteil'),
(6,'2026-12-02 12:40:11','2026-12-02 12:40:11','Richard','Emma','client06.demo@terramoi.test','0600000006','6 rue des Jardins, 94000 Créteil'),
(7,'2026-12-02 12:40:11','2026-12-02 12:40:11','Petit','Louis','client07.demo@terramoi.test','0600000007','7 rue des Jardins, 94000 Créteil'),
(8,'2026-12-02 12:40:11','2026-12-02 12:40:11','Durand','Chloé','client08.demo@terramoi.test','0600000008','8 rue des Jardins, 94000 Créteil'),
(9,'2026-12-02 12:40:11','2026-12-02 12:40:11','Leroy','Nathan','client09.demo@terramoi.test','0600000009','9 rue des Jardins, 94000 Créteil'),
(10,'2026-12-02 12:40:11','2026-12-02 12:40:11','Moreau','Inès','client10.demo@terramoi.test','0600000010','10 rue des Jardins, 94000 Créteil'),
(11,'2026-12-02 12:40:11','2026-12-02 12:40:11','Simon','Jules','client11.demo@terramoi.test','0600000011','11 rue des Jardins, 94000 Créteil'),
(12,'2026-12-02 12:40:11','2026-12-02 12:40:11','Laurent','Manon','client12.demo@terramoi.test','0600000012','12 rue des Jardins, 94000 Créteil'),
(13,'2026-12-02 12:40:11','2026-12-02 12:40:11','Lefebvre','Gabriel','client13.demo@terramoi.test','0600000013','13 rue des Jardins, 94000 Créteil'),
(14,'2026-12-02 12:40:11','2026-12-02 12:40:11','Michel','Sarah','client14.demo@terramoi.test','0600000014','14 rue des Jardins, 94000 Créteil'),
(15,'2026-12-02 12:40:11','2026-12-02 12:40:11','Garcia','Adam','client15.demo@terramoi.test','0600000015','15 rue des Jardins, 94000 Créteil'),
(16,'2026-12-02 12:40:11','2026-12-02 12:40:11','David','Jade','client16.demo@terramoi.test','0600000016','16 rue des Jardins, 94000 Créteil'),
(17,'2026-12-02 12:40:11','2026-12-02 12:40:11','Bertrand','Noah','client17.demo@terramoi.test','0600000017','17 rue des Jardins, 94000 Créteil'),
(18,'2026-12-02 12:40:11','2026-12-02 12:40:11','Roux','Zoé','client18.demo@terramoi.test','0600000018','18 rue des Jardins, 94000 Créteil'),
(19,'2026-12-02 12:40:11','2026-12-02 12:40:11','Vincent','Paul','client19.demo@terramoi.test','0600000019','19 rue des Jardins, 94000 Créteil'),
(20,'2026-12-02 12:40:11','2026-12-02 12:40:11','Fournier','Alice','client20.demo@terramoi.test','0600000020','20 rue des Jardins, 94000 Créteil'),
(21,'2026-12-02 12:40:11','2026-12-02 12:40:11','Morel','Ethan','client21.demo@terramoi.test','0600000021','21 rue des Jardins, 94000 Créteil'),
(22,'2026-12-02 12:40:11','2026-12-02 12:40:11','Girard','Lina','client22.demo@terramoi.test','0600000022','22 rue des Jardins, 94000 Créteil'),
(23,'2026-12-02 12:40:11','2026-12-02 12:40:11','André','Raphaël','client23.demo@terramoi.test','0600000023','23 rue des Jardins, 94000 Créteil'),
(24,'2026-12-02 12:40:11','2026-12-02 12:40:11','Lefèvre','Nina','client24.demo@terramoi.test','0600000024','24 rue des Jardins, 94000 Créteil'),
(25,'2026-12-02 12:40:11','2026-12-02 12:40:11','Mercier','Malo','client25.demo@terramoi.test','0600000025','25 rue des Jardins, 94000 Créteil'),
(26,'2026-12-02 12:40:11','2026-12-02 12:40:11','Dupont','Louise','client26.demo@terramoi.test','0600000026','26 rue des Jardins, 94000 Créteil'),
(27,'2026-12-02 12:40:11','2026-12-02 12:40:11','Lambert','Sacha','client27.demo@terramoi.test','0600000027','27 rue des Jardins, 94000 Créteil'),
(28,'2026-12-02 12:40:11','2026-12-02 12:40:11','Bonnet','Mila','client28.demo@terramoi.test','0600000028','28 rue des Jardins, 94000 Créteil'),
(29,'2026-12-02 12:40:11','2026-12-02 12:40:11','François','Léo','client29.demo@terramoi.test','0600000029','29 rue des Jardins, 94000 Créteil'),
(30,'2026-12-02 12:40:11','2026-12-02 12:40:11','Martinez','Eva','client30.demo@terramoi.test','0600000030','30 rue des Jardins, 94000 Créteil'),
(31,'2026-12-02 12:40:11','2026-12-02 12:40:11','Legrand','Noé','client31.demo@terramoi.test','0600000031','31 rue des Jardins, 94000 Créteil'),
(32,'2026-12-02 12:40:11','2026-12-02 12:40:11','Garnier','Anna','client32.demo@terramoi.test','0600000032','32 rue des Jardins, 94000 Créteil'),
(33,'2026-12-02 12:40:11','2026-12-02 12:40:11','Faure','Mathis','client33.demo@terramoi.test','0600000033','33 rue des Jardins, 94000 Créteil'),
(34,'2026-12-02 12:40:11','2026-12-02 12:40:11','Rousseau','Rose','client34.demo@terramoi.test','0600000034','34 rue des Jardins, 94000 Créteil'),
(35,'2026-12-02 12:40:11','2026-12-02 12:40:11','Blanc','Yanis','client35.demo@terramoi.test','0600000035','35 rue des Jardins, 94000 Créteil'),
(36,'2026-12-02 12:40:11','2026-12-02 12:40:11','Guérin','Lola','client36.demo@terramoi.test','0600000036','36 rue des Jardins, 94000 Créteil'),
(37,'2026-12-02 12:40:11','2026-12-02 12:40:11','Muller','Enzo','client37.demo@terramoi.test','0600000037','37 rue des Jardins, 94000 Créteil'),
(38,'2026-12-02 12:40:11','2026-12-02 12:40:11','Henry','Aya','client38.demo@terramoi.test','0600000038','38 rue des Jardins, 94000 Créteil'),
(39,'2026-12-02 12:40:11','2026-12-02 12:40:11','Roussel','Ilyes','client39.demo@terramoi.test','0600000039','39 rue des Jardins, 94000 Créteil'),
(40,'2026-12-02 12:40:11','2026-12-02 12:40:11','Nicolas','Clara','client40.demo@terramoi.test','0600000040','40 rue des Jardins, 94000 Créteil');
/*!40000 ALTER TABLE `clients` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `demandes`
--

DROP TABLE IF EXISTS `demandes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `demandes` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `client_id` bigint(20) unsigned NOT NULL,
  `consultation` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `statut` varchar(255) NOT NULL DEFAULT 'Nouvelle demande',
  PRIMARY KEY (`id`),
  KEY `demandes_client_id_foreign` (`client_id`),
  CONSTRAINT `demandes_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `demandes`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `demandes` WRITE;
/*!40000 ALTER TABLE `demandes` DISABLE KEYS */;
INSERT INTO `demandes` VALUES
(1,1,'Demande de renseignements','2026-09-23 13:06:55','2026-09-23 13:06:55','Nouvelle demande'),
(2,1,'Demande de renseignements','2026-09-23 13:07:21','2026-09-23 13:07:21','Nouvelle demande'),
(3,1,'Prestation demandée : Débroussaillage','2026-12-02 12:40:11','2026-12-02 12:40:11','Nouvelle demande'),
(4,1,'Prestation demandée : Arrosage de la parcelle','2026-12-02 12:40:11','2026-12-02 12:40:11','Nouvelle demande'),
(5,1,'Prestation demandée : Bêchage','2026-12-02 12:40:11','2026-12-02 12:40:11','Nouvelle demande'),
(6,1,'Prestation demandée : Retrait des mauvaises herbes','2026-12-02 12:40:11','2026-12-02 12:40:11','Nouvelle demande');
/*!40000 ALTER TABLE `demandes` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `equipement_sites`
--

DROP TABLE IF EXISTS `equipement_sites`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipement_sites` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint(20) unsigned NOT NULL,
  `libelle` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `equipement_sites_site_id_foreign` (`site_id`),
  CONSTRAINT `equipement_sites_site_id_foreign` FOREIGN KEY (`site_id`) REFERENCES `sites` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipement_sites`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `equipement_sites` WRITE;
/*!40000 ALTER TABLE `equipement_sites` DISABLE KEYS */;
INSERT INTO `equipement_sites` VALUES
(1,1,'Point d’eau 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(2,1,'Point d’eau 2','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(3,1,'Point d’eau 3','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(4,1,'Point d’eau 4','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(5,1,'Local à outils 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(6,1,'Local à outils 2','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(7,1,'Composteur collectif 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(8,1,'Composteur collectif 2','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(9,1,'Composteur collectif 3','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(10,1,'Parking voiture 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(11,2,'Point d’eau 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(12,2,'Point d’eau 2','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(13,2,'Point d’eau 3','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(14,2,'Point d’eau 4','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(15,2,'Local à outils 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(16,2,'Local à outils 2','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(17,2,'Composteur collectif 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(18,2,'Composteur collectif 2','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(19,2,'Composteur collectif 3','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(20,2,'Parking voiture 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(21,3,'Point d’eau 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(22,3,'Point d’eau 2','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(23,3,'Point d’eau 3','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(24,3,'Point d’eau 4','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(25,3,'Local à outils 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(26,3,'Local à outils 2','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(27,3,'Composteur collectif 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(28,3,'Composteur collectif 2','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(29,3,'Composteur collectif 3','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(30,3,'Parking voiture 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(31,4,'Point d’eau 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(32,4,'Point d’eau 2','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(33,4,'Point d’eau 3','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(34,4,'Point d’eau 4','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(35,4,'Local à outils 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(36,4,'Local à outils 2','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(37,4,'Composteur collectif 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(38,4,'Composteur collectif 2','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(39,4,'Composteur collectif 3','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(40,4,'Parking voiture 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(41,5,'Point d’eau 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(42,5,'Point d’eau 2','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(43,5,'Point d’eau 3','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(44,5,'Point d’eau 4','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(45,5,'Local à outils 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(46,5,'Local à outils 2','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(47,5,'Composteur collectif 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(48,5,'Composteur collectif 2','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(49,5,'Composteur collectif 3','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(50,5,'Parking voiture 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(51,6,'Point d’eau 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(52,6,'Point d’eau 2','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(53,6,'Point d’eau 3','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(54,6,'Point d’eau 4','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(55,6,'Local à outils 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(56,6,'Local à outils 2','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(57,6,'Composteur collectif 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(58,6,'Composteur collectif 2','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(59,6,'Composteur collectif 3','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(60,6,'Parking voiture 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(61,7,'Point d’eau 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(62,7,'Point d’eau 2','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(63,7,'Point d’eau 3','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(64,7,'Point d’eau 4','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(65,7,'Local à outils 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(66,7,'Local à outils 2','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(67,7,'Composteur collectif 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(68,7,'Composteur collectif 2','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(69,7,'Composteur collectif 3','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(70,7,'Parking voiture 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(71,8,'Point d’eau 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(72,8,'Point d’eau 2','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(73,8,'Point d’eau 3','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(74,8,'Point d’eau 4','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(75,8,'Local à outils 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(76,8,'Local à outils 2','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(77,8,'Composteur collectif 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(78,8,'Composteur collectif 2','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(79,8,'Composteur collectif 3','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(80,8,'Parking voiture 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(81,9,'Point d’eau 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(82,9,'Point d’eau 2','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(83,9,'Point d’eau 3','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(84,9,'Point d’eau 4','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(85,9,'Local à outils 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(86,9,'Local à outils 2','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(87,9,'Composteur collectif 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(88,9,'Composteur collectif 2','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(89,9,'Composteur collectif 3','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(90,9,'Parking voiture 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(91,10,'Point d’eau 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(92,10,'Point d’eau 2','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(93,10,'Point d’eau 3','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(94,10,'Point d’eau 4','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(95,10,'Local à outils 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(96,10,'Local à outils 2','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(97,10,'Composteur collectif 1','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(98,10,'Composteur collectif 2','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(99,10,'Composteur collectif 3','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(100,10,'Parking voiture 1','2026-12-02 12:40:11','2026-12-02 12:40:11');
/*!40000 ALTER TABLE `equipement_sites` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `equipements`
--

DROP TABLE IF EXISTS `equipements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipements` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `libelle` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `tarif_mensuel` decimal(8,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipements`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `equipements` WRITE;
/*!40000 ALTER TABLE `equipements` DISABLE KEYS */;
INSERT INTO `equipements` VALUES
(1,'Tracteur','2026-09-23 13:03:48','2026-09-23 13:03:48',0.00),
(2,'Serre','2026-12-02 12:40:11','2026-12-02 12:40:11',15.00),
(3,'Kit outils','2026-12-02 12:40:11','2026-12-02 12:40:11',5.00),
(4,'Récupérateur d\'eau','2026-12-02 12:40:11','2026-12-02 12:40:11',5.00),
(5,'Composteur','2026-12-02 12:40:11','2026-12-02 12:40:11',3.00);
/*!40000 ALTER TABLE `equipements` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `location_equipement`
--

DROP TABLE IF EXISTS `location_equipement`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `location_equipement` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `location_id` bigint(20) unsigned NOT NULL,
  `equipement_id` bigint(20) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `location_equipement_location_id_equipement_id_unique` (`location_id`,`equipement_id`),
  KEY `location_equipement_equipement_id_foreign` (`equipement_id`),
  CONSTRAINT `location_equipement_equipement_id_foreign` FOREIGN KEY (`equipement_id`) REFERENCES `equipements` (`id`),
  CONSTRAINT `location_equipement_location_id_foreign` FOREIGN KEY (`location_id`) REFERENCES `locations` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=181 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `location_equipement`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `location_equipement` WRITE;
/*!40000 ALTER TABLE `location_equipement` DISABLE KEYS */;
INSERT INTO `location_equipement` VALUES
(1,1,1,'2026-10-14 13:10:48','2026-10-14 13:10:48'),
(2,2,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(3,2,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(4,2,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(5,2,5,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(6,3,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(7,3,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(8,4,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(9,4,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(10,4,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(11,5,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(12,5,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(13,5,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(14,5,5,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(15,6,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(16,6,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(17,7,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(18,7,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(19,7,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(20,7,5,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(21,8,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(22,8,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(23,9,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(24,9,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(25,9,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(26,9,5,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(27,10,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(28,10,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(29,11,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(30,11,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(31,11,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(32,12,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(33,12,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(34,12,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(35,12,5,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(36,13,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(37,13,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(38,14,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(39,14,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(40,14,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(41,15,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(42,15,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(43,15,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(44,15,5,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(45,16,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(46,16,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(47,17,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(48,17,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(49,17,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(50,18,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(51,18,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(52,18,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(53,18,5,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(54,19,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(55,19,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(56,20,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(57,20,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(58,20,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(59,21,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(60,21,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(61,21,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(62,21,5,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(63,22,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(64,22,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(65,23,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(66,23,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(67,23,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(68,24,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(69,24,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(70,24,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(71,24,5,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(72,25,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(73,25,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(74,26,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(75,26,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(76,26,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(77,27,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(78,27,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(79,27,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(80,27,5,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(81,28,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(82,28,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(83,29,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(84,29,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(85,29,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(86,30,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(87,30,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(88,30,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(89,30,5,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(90,31,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(91,31,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(92,32,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(93,32,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(94,32,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(95,33,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(96,33,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(97,33,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(98,33,5,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(99,34,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(100,34,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(101,35,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(102,35,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(103,35,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(104,36,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(105,36,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(106,36,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(107,36,5,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(108,37,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(109,37,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(110,38,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(111,38,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(112,38,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(113,39,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(114,39,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(115,39,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(116,39,5,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(117,40,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(118,40,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(119,41,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(120,41,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(121,41,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(122,42,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(123,42,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(124,42,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(125,42,5,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(126,43,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(127,43,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(128,44,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(129,44,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(130,44,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(131,45,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(132,45,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(133,45,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(134,45,5,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(135,46,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(136,46,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(137,47,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(138,47,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(139,47,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(140,48,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(141,48,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(142,48,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(143,48,5,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(144,49,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(145,49,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(146,50,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(147,50,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(148,50,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(149,51,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(150,51,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(151,51,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(152,51,5,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(153,52,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(154,52,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(155,53,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(156,53,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(157,53,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(158,53,5,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(159,54,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(160,54,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(161,55,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(162,55,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(163,55,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(164,56,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(165,56,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(166,56,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(167,56,5,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(168,57,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(169,57,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(170,58,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(171,58,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(172,58,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(173,58,5,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(174,59,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(175,59,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(176,59,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(177,60,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(178,60,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(179,1,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(180,1,3,'2026-12-02 12:40:11','2026-12-02 12:40:11');
/*!40000 ALTER TABLE `location_equipement` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `locations`
--

DROP TABLE IF EXISTS `locations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `locations` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `date` date NOT NULL,
  `date_paiement` date DEFAULT NULL,
  `date_location` date DEFAULT NULL,
  `client_id` bigint(20) unsigned NOT NULL,
  `parcelle_id` bigint(20) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `locations_client_id_foreign` (`client_id`),
  KEY `locations_parcelle_id_foreign` (`parcelle_id`),
  CONSTRAINT `locations_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `locations_parcelle_id_foreign` FOREIGN KEY (`parcelle_id`) REFERENCES `parcelles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `locations`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `locations` WRITE;
/*!40000 ALTER TABLE `locations` DISABLE KEYS */;
INSERT INTO `locations` VALUES
(1,'2026-09-23',NULL,'2026-09-23',1,1,'2026-09-23 13:03:55','2026-09-23 13:03:55'),
(2,'2026-12-02',NULL,'2026-12-02',2,2,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(3,'2026-12-02',NULL,'2026-12-02',3,3,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(4,'2026-12-02',NULL,'2026-12-02',4,4,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(5,'2026-12-02',NULL,'2026-12-02',5,5,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(6,'2026-12-02',NULL,'2026-12-02',6,6,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(7,'2026-12-02',NULL,'2026-12-02',11,11,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(8,'2026-12-02',NULL,'2026-12-02',12,12,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(9,'2026-12-02',NULL,'2026-12-02',38,38,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(10,'2026-12-02',NULL,'2026-12-02',39,39,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(11,'2026-12-02',NULL,'2026-12-02',40,40,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(12,'2026-12-02',NULL,'2026-12-02',1,41,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(13,'2026-12-02',NULL,'2026-12-02',2,42,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(14,'2026-12-02',NULL,'2026-12-02',3,43,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(15,'2026-12-02',NULL,'2026-12-02',4,44,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(16,'2026-12-02',NULL,'2026-12-02',5,45,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(17,'2026-12-02',NULL,'2026-12-02',6,46,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(18,'2026-12-02',NULL,'2026-12-02',3,83,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(19,'2026-12-02',NULL,'2026-12-02',4,84,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(20,'2026-12-02',NULL,'2026-12-02',5,85,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(21,'2026-12-02',NULL,'2026-12-02',6,86,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(22,'2026-12-02',NULL,'2026-12-02',7,87,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(23,'2026-12-02',NULL,'2026-12-02',8,88,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(24,'2026-12-02',NULL,'2026-12-02',9,89,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(25,'2026-12-02',NULL,'2026-12-02',10,90,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(26,'2026-12-02',NULL,'2026-12-02',11,91,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(27,'2026-12-02',NULL,'2026-12-02',8,128,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(28,'2026-12-02',NULL,'2026-12-02',9,129,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(29,'2026-12-02',NULL,'2026-12-02',10,130,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(30,'2026-12-02',NULL,'2026-12-02',11,131,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(31,'2026-12-02',NULL,'2026-12-02',12,132,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(32,'2026-12-02',NULL,'2026-12-02',13,133,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(33,'2026-12-02',NULL,'2026-12-02',14,134,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(34,'2026-12-02',NULL,'2026-12-02',15,135,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(35,'2026-12-02',NULL,'2026-12-02',16,136,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(36,'2026-12-02',NULL,'2026-12-02',13,173,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(37,'2026-12-02',NULL,'2026-12-02',14,174,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(38,'2026-12-02',NULL,'2026-12-02',15,175,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(39,'2026-12-02',NULL,'2026-12-02',16,176,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(40,'2026-12-02',NULL,'2026-12-02',17,177,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(41,'2026-12-02',NULL,'2026-12-02',18,178,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(42,'2026-12-02',NULL,'2026-12-02',19,179,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(43,'2026-12-02',NULL,'2026-12-02',20,180,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(44,'2026-12-02',NULL,'2026-12-02',21,181,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(45,'2026-12-02',NULL,'2026-12-02',18,218,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(46,'2026-12-02',NULL,'2026-12-02',19,219,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(47,'2026-12-02',NULL,'2026-12-02',20,220,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(48,'2026-12-02',NULL,'2026-12-02',21,221,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(49,'2026-12-02',NULL,'2026-12-02',22,222,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(50,'2026-12-02',NULL,'2026-12-02',23,223,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(51,'2026-12-02',NULL,'2026-12-02',24,224,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(52,'2026-12-02',NULL,'2026-12-02',25,225,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(53,'2026-12-02',NULL,'2026-12-02',17,257,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(54,'2026-12-02',NULL,'2026-12-02',18,258,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(55,'2026-12-02',NULL,'2026-12-02',19,259,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(56,'2026-12-02',NULL,'2026-12-02',20,260,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(57,'2026-12-02',NULL,'2026-12-02',21,261,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(58,'2026-12-02',NULL,'2026-12-02',26,266,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(59,'2026-12-02',NULL,'2026-12-02',31,271,'2026-12-02 12:40:11','2026-12-02 12:40:11'),
(60,'2026-12-02',NULL,'2026-12-02',36,276,'2026-12-02 12:40:11','2026-12-02 12:40:11');
/*!40000 ALTER TABLE `locations` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES
(1,'0001_01_01_000000_create_users_table',1),
(2,'0001_01_01_000001_create_cache_table',1),
(3,'0001_01_01_000002_create_jobs_table',1),
(4,'2026_09_23_143912_create_clients_table',2),
(5,'2026_09_23_143913_create_equipements_table',2),
(6,'2026_09_23_143914_create_sites_table',2),
(7,'2026_09_23_143915_create_type_parcelles_table',2),
(8,'2026_09_23_143916_create_annees_table',2),
(9,'2026_09_23_143917_create_parcelles_table',2),
(10,'2026_09_23_143918_create_locations_table',2),
(11,'2026_09_23_143919_create_equipement_sites_table',2),
(12,'2026_09_23_143920_create_type_parcelle_annees_table',2),
(13,'2026_09_23_143921_create_demandes_table',2),
(14,'2026_09_23_143922_create_prestations_table',2),
(15,'2026_09_23_150506_add_client_and_consultation_to_demandes_table',3),
(16,'TON_FICHIER_add_client_and_consultation_to_demandes_table',3),
(17,'2026_10_07_143655_add_information_to_clients_table',4),
(18,'2026_10_14_144947_add_details_to_clients_equipements_and_demandes_tables',5),
(19,'2026_10_14_150822_convert_equipement_id_to_location_equipement_table',6);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `parcelles`
--

DROP TABLE IF EXISTS `parcelles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `parcelles` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint(20) unsigned NOT NULL,
  `type_parcelle_id` bigint(20) unsigned NOT NULL,
  `statut` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `parcelles_site_id_foreign` (`site_id`),
  KEY `parcelles_type_parcelle_id_foreign` (`type_parcelle_id`),
  CONSTRAINT `parcelles_site_id_foreign` FOREIGN KEY (`site_id`) REFERENCES `sites` (`id`) ON DELETE CASCADE,
  CONSTRAINT `parcelles_type_parcelle_id_foreign` FOREIGN KEY (`type_parcelle_id`) REFERENCES `type_parcelles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=281 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `parcelles`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `parcelles` WRITE;
/*!40000 ALTER TABLE `parcelles` DISABLE KEYS */;
INSERT INTO `parcelles` VALUES
(1,1,1,'Louée','2026-09-23 13:03:36','2026-12-02 12:40:11'),
(2,2,1,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(3,3,2,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(4,4,3,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(5,5,1,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(6,6,2,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(7,7,3,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(8,8,1,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(9,9,2,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(10,10,3,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(11,2,2,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(12,3,3,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(13,4,1,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(14,5,2,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(15,6,3,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(16,7,1,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(17,8,2,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(18,9,3,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(19,10,1,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(20,2,3,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(21,3,1,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(22,4,2,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(23,5,3,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(24,6,1,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(25,7,2,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(26,8,3,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(27,9,1,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(29,2,1,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(30,3,2,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(31,4,3,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(32,5,1,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(33,6,2,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(34,7,3,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(35,8,1,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(38,2,2,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(39,3,3,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(40,4,1,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(41,5,2,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(42,6,3,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(43,7,1,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(44,8,2,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(45,9,3,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(46,10,1,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(47,2,2,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(48,3,3,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(49,4,1,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(50,5,2,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(51,6,3,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(56,2,3,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(57,3,1,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(65,2,1,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(83,2,3,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(84,3,1,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(85,4,2,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(86,5,3,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(87,6,1,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(88,7,2,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(89,8,3,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(90,9,1,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(91,10,2,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(128,2,1,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(129,3,2,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(130,4,3,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(131,5,1,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(132,6,2,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(133,7,3,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(134,8,1,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(135,9,2,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(136,10,3,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(173,2,2,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(174,3,3,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(175,4,1,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(176,5,2,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(177,6,3,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(178,7,1,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(179,8,2,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(180,9,3,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(181,10,1,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(218,2,3,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(219,3,1,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(220,4,2,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(221,5,3,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(222,6,1,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(223,7,2,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(224,8,3,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(225,9,1,'Louée','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(226,10,2,'Disponible','2026-10-07 13:44:35','2026-12-02 12:40:11'),
(257,1,3,'Louée','2026-10-07 13:45:05','2026-12-02 12:40:11'),
(258,1,1,'Louée','2026-10-07 13:45:05','2026-12-02 12:40:11'),
(259,1,2,'Louée','2026-10-07 13:45:05','2026-12-02 12:40:11'),
(260,1,3,'Louée','2026-10-07 13:45:05','2026-12-02 12:40:11'),
(261,1,2,'Louée','2026-10-07 13:45:05','2026-12-02 12:40:11'),
(262,1,1,'Disponible','2026-10-07 13:45:05','2026-12-02 12:40:11'),
(263,1,2,'Disponible','2026-10-07 13:45:05','2026-12-02 12:40:11'),
(264,1,3,'Disponible','2026-10-07 13:45:05','2026-12-02 12:40:11'),
(265,1,1,'Disponible','2026-10-07 13:45:05','2026-12-02 12:40:11'),
(266,1,3,'Louée','2026-10-07 13:45:05','2026-12-02 12:40:11'),
(267,1,2,'Disponible','2026-10-07 13:45:05','2026-12-02 12:40:11'),
(271,1,1,'Louée','2026-10-07 13:45:05','2026-12-02 12:40:11'),
(276,1,2,'Louée','2026-10-07 13:45:05','2026-12-02 12:40:11');
/*!40000 ALTER TABLE `parcelles` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `prestations`
--

DROP TABLE IF EXISTS `prestations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `prestations` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `demande_id` bigint(20) unsigned NOT NULL,
  `prix` decimal(10,2) NOT NULL,
  `type` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `prestations_demande_id_foreign` (`demande_id`),
  CONSTRAINT `prestations_demande_id_foreign` FOREIGN KEY (`demande_id`) REFERENCES `demandes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prestations`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `prestations` WRITE;
/*!40000 ALTER TABLE `prestations` DISABLE KEYS */;
INSERT INTO `prestations` VALUES
(1,1,250.00,'Étude','2026-09-23 13:07:54','2026-09-23 13:07:54'),
(2,3,30.00,'Débroussaillage','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(3,4,15.00,'Arrosage de la parcelle','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(4,5,40.00,'Bêchage','2026-12-02 12:40:11','2026-12-02 12:40:11'),
(5,6,25.00,'Retrait des mauvaises herbes','2026-12-02 12:40:11','2026-12-02 12:40:11');
/*!40000 ALTER TABLE `prestations` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES
('1oSju34mEWwsEmyu8rZkThzO7TpUrDBPSVANaQ31',1,'127.0.0.1','Mozilla/5.0 (X11; Linux x86_64; rv:140.0) Gecko/20100101 Firefox/140.0','eyJfdG9rZW4iOiI5VlROWU9xUktkTkZDUGtoMEZocGQ5cUZyZlRJTHBLQkpaRFNIdXFpIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOiJ3ZWxjb21lIn0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfSwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjEsInBhc3N3b3JkX2hhc2hfd2ViIjoiOGEzNzFjMDA1ZTg3MjJlOWYzYmRiNDIwNTFiZWIxYjVmNTQ5Mjg0NTU3MjkyODU0ZmJjNGQ4NGU5ZThiYTkxYiJ9',1791992731),
('Sw3BK6pEE24yhJkXQFz2mYUAu5SS3ISUd5vmUPFa',1,'127.0.0.1','Mozilla/5.0 (X11; Linux x86_64; rv:140.0) Gecko/20100101 Firefox/140.0','eyJfdG9rZW4iOiI4bUNxS1laYXRCMGllUDFVODJndEJMczF6SUR3MVdNWWFPSHRHakZRIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9hZG1pblwvY29udHJhdHMiLCJyb3V0ZSI6ImFkbWluLmNvbnRyYXRzLmluZGV4In0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfSwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjEsInBhc3N3b3JkX2hhc2hfd2ViIjoiOGEzNzFjMDA1ZTg3MjJlOWYzYmRiNDIwNTFiZWIxYjVmNTQ5Mjg0NTU3MjkyODU0ZmJjNGQ4NGU5ZThiYTkxYiJ9',1796217292);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `sites`
--

DROP TABLE IF EXISTS `sites`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sites` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `nom` varchar(255) NOT NULL,
  `adresse` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sites`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `sites` WRITE;
/*!40000 ALTER TABLE `sites` DISABLE KEYS */;
INSERT INTO `sites` VALUES
(1,'Site 1','1 rue de Paris','2026-09-23 13:03:10','2026-09-23 13:03:10'),
(2,'Site 2','2 rue de Paris','2026-10-07 13:42:27','2026-10-07 13:42:27'),
(3,'Site 3','3 rue de Paris','2026-10-07 13:42:27','2026-10-07 13:42:27'),
(4,'Site 4','4 rue de Paris','2026-10-07 13:42:27','2026-10-07 13:42:27'),
(5,'Site 5','5 rue de Paris','2026-10-07 13:42:27','2026-10-07 13:42:27'),
(6,'Site 6','6 rue de Paris','2026-10-07 13:42:27','2026-10-07 13:42:27'),
(7,'Site 7','7 rue de Paris','2026-10-07 13:42:27','2026-10-07 13:42:27'),
(8,'Site 8','8 rue de Paris','2026-10-07 13:42:27','2026-10-07 13:42:27'),
(9,'Site 9','9 rue de Paris','2026-10-07 13:42:27','2026-10-07 13:42:27'),
(10,'Site 10','10 rue de Paris','2026-10-07 13:42:27','2026-10-07 13:42:27');
/*!40000 ALTER TABLE `sites` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `type_parcelle_annees`
--

DROP TABLE IF EXISTS `type_parcelle_annees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `type_parcelle_annees` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `type_parcelle_id` bigint(20) unsigned NOT NULL,
  `annee_id` bigint(20) unsigned NOT NULL,
  `prix` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `type_parcelle_annees_type_parcelle_id_annee_id_unique` (`type_parcelle_id`,`annee_id`),
  KEY `type_parcelle_annees_annee_id_foreign` (`annee_id`),
  CONSTRAINT `type_parcelle_annees_annee_id_foreign` FOREIGN KEY (`annee_id`) REFERENCES `annees` (`id`) ON DELETE CASCADE,
  CONSTRAINT `type_parcelle_annees_type_parcelle_id_foreign` FOREIGN KEY (`type_parcelle_id`) REFERENCES `type_parcelles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `type_parcelle_annees`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `type_parcelle_annees` WRITE;
/*!40000 ALTER TABLE `type_parcelle_annees` DISABLE KEYS */;
INSERT INTO `type_parcelle_annees` VALUES
(1,1,1,1440.00,'2026-12-02 13:12:54','2026-12-02 13:12:54'),
(2,2,1,1680.00,'2026-12-02 13:12:54','2026-12-02 13:12:54'),
(3,3,1,2040.00,'2026-12-02 13:12:54','2026-12-02 13:12:54');
/*!40000 ALTER TABLE `type_parcelle_annees` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `type_parcelles`
--

DROP TABLE IF EXISTS `type_parcelles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `type_parcelles` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `libelle` varchar(255) NOT NULL,
  `superficie` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `type_parcelles`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `type_parcelles` WRITE;
/*!40000 ALTER TABLE `type_parcelles` DISABLE KEYS */;
INSERT INTO `type_parcelles` VALUES
(1,'Petite',250.00,'2026-09-23 13:03:16','2026-09-23 13:03:16'),
(2,'Moyenne',400.00,'2026-10-07 14:16:55','2026-10-07 14:16:55'),
(3,'Grande',600.00,'2026-10-07 14:16:55','2026-10-07 14:16:55');
/*!40000 ALTER TABLE `type_parcelles` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `role` enum('client','admin','gestionnaire','comptable') NOT NULL DEFAULT 'client',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES
(1,'Admin','admin@terramoi.fr','admin',NULL,'$2y$12$alub9CDVXao7XTXYB1qc/OXi0bsxvh7u70xA2fFm5RonCbhFtrGc2',NULL,'2026-09-30 12:30:34','2026-10-07 13:15:48'),
(2,'Gestionnaire','gestionnaire@terramoi.fr','gestionnaire',NULL,'$2y$12$UeFO.F8E43uI4iNnslPGfOG/1gABEMJvTfO6cPnEi2OJyu4o69HnS',NULL,'2026-09-30 12:30:43','2026-09-30 12:32:42'),
(3,'Client','client@terramoi.fr','client',NULL,'$2y$12$cM/YQFxKjBAXR0X2acKlCeN7WmsT/UqwYTy2Rmlo2r185wHjbrOvO',NULL,'2026-09-30 12:30:50','2026-09-30 12:30:50'),
(4,'Comptable','comptable@terramoi.fr','comptable',NULL,'$2y$12$poTPmKwe8UK8qbbjyAotCuakdjCTrgJp/2VWBS5JpBhT8SqGZScgS',NULL,'2026-09-30 12:32:50','2026-09-30 12:32:50');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-12-02 15:43:09
