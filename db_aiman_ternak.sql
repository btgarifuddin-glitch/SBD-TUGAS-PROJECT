-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: db_aiman_ternak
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
-- Table structure for table `detail_pembelian`
--

DROP TABLE IF EXISTS `detail_pembelian`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `detail_pembelian` (
  `id_detail_pembelian` int(11) NOT NULL AUTO_INCREMENT,
  `id_pembelian` int(11) NOT NULL,
  `id_produk` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `harga_beli` decimal(12,2) NOT NULL,
  `subtotal` decimal(14,2) NOT NULL,
  PRIMARY KEY (`id_detail_pembelian`),
  KEY `id_pembelian` (`id_pembelian`),
  KEY `id_produk` (`id_produk`),
  CONSTRAINT `detail_pembelian_ibfk_1` FOREIGN KEY (`id_pembelian`) REFERENCES `pembelian` (`id_pembelian`),
  CONSTRAINT `detail_pembelian_ibfk_2` FOREIGN KEY (`id_produk`) REFERENCES `produk` (`id_produk`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detail_pembelian`
--

LOCK TABLES `detail_pembelian` WRITE;
/*!40000 ALTER TABLE `detail_pembelian` DISABLE KEYS */;
INSERT INTO `detail_pembelian` VALUES (1,1,1,100,45000.00,4500000.00),(2,2,2,80,50000.00,4000000.00),(3,3,3,30,55000.00,1650000.00),(4,4,4,10,70000.00,700000.00),(5,5,5,20,55000.00,1100000.00),(6,6,1,100,45000.00,4500000.00),(7,7,2,80,50000.00,4000000.00),(8,8,3,30,55000.00,1650000.00),(9,9,4,10,70000.00,700000.00),(10,10,5,20,55000.00,1100000.00);
/*!40000 ALTER TABLE `detail_pembelian` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detail_penjualan`
--

DROP TABLE IF EXISTS `detail_penjualan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `detail_penjualan` (
  `id_detail_penjualan` int(11) NOT NULL AUTO_INCREMENT,
  `id_penjualan` int(11) NOT NULL,
  `id_produk` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `harga_jual` decimal(12,2) NOT NULL,
  `subtotal` decimal(14,2) NOT NULL,
  PRIMARY KEY (`id_detail_penjualan`),
  KEY `id_penjualan` (`id_penjualan`),
  KEY `id_produk` (`id_produk`),
  CONSTRAINT `detail_penjualan_ibfk_1` FOREIGN KEY (`id_penjualan`) REFERENCES `penjualan` (`id_penjualan`),
  CONSTRAINT `detail_penjualan_ibfk_2` FOREIGN KEY (`id_produk`) REFERENCES `produk` (`id_produk`)
) ENGINE=InnoDB AUTO_INCREMENT=99 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detail_penjualan`
--

LOCK TABLES `detail_penjualan` WRITE;
/*!40000 ALTER TABLE `detail_penjualan` DISABLE KEYS */;
INSERT INTO `detail_penjualan` VALUES (1,1,3,4,60000.00,240000.00),(2,1,2,1,55000.00,55000.00),(3,2,2,22,50000.00,1100000.00),(4,2,1,63,40000.00,2520000.00),(5,3,3,2,60000.00,120000.00),(6,4,3,1,60000.00,60000.00),(7,5,2,1,55000.00,55000.00),(8,6,1,2,50000.00,100000.00),(9,7,1,2,50000.00,100000.00),(10,8,2,4,52000.00,208000.00),(11,9,2,2,55000.00,110000.00),(12,10,1,3,50000.00,150000.00),(13,11,2,5,55000.00,275000.00),(14,12,1,2,47000.00,94000.00),(15,12,3,1,60000.00,60000.00),(16,13,3,1,60000.00,60000.00),(17,14,2,2,55000.00,110000.00),(18,15,1,1,50000.00,50000.00),(19,16,1,6,47000.00,282000.00),(20,17,3,1,60000.00,60000.00),(21,17,1,1,50000.00,50000.00),(22,18,3,2,60000.00,120000.00),(23,19,1,1,50000.00,50000.00),(24,20,1,6,47000.00,282000.00),(25,21,2,7,55000.00,385000.00),(26,21,5,14,60000.00,840000.00),(27,22,2,1,55000.00,55000.00),(28,23,3,2,60000.00,120000.00),(29,23,2,6,54000.00,324000.00),(30,24,2,2,55000.00,110000.00),(31,25,2,1,55000.00,55000.00),(32,26,2,2,27500.00,55000.00),(33,27,3,2,60000.00,120000.00),(34,28,1,4,50000.00,200000.00),(35,29,3,1,60000.00,60000.00),(36,29,2,2,53000.00,106000.00),(37,29,1,2,48000.00,96000.00),(38,30,2,1,55000.00,55000.00),(39,31,3,1,60000.00,60000.00),(40,31,2,2,55000.00,110000.00),(41,32,3,1,60000.00,60000.00),(42,33,3,1,60000.00,60000.00),(43,34,2,1,55000.00,55000.00),(44,35,2,1,55000.00,55000.00),(45,36,1,4,50000.00,200000.00),(46,37,2,2,55000.00,110000.00),(47,38,3,2,60000.00,120000.00),(48,38,2,1,55000.00,55000.00),(49,38,1,1,50000.00,50000.00),(50,39,3,1,60000.00,60000.00),(51,40,3,1,60000.00,60000.00),(52,41,2,1,55000.00,55000.00),(53,42,2,1,55000.00,55000.00),(54,43,2,2,55000.00,110000.00),(55,44,1,1,50000.00,50000.00),(56,45,3,2,60000.00,120000.00),(57,46,2,5,53000.00,265000.00),(58,47,2,1,55000.00,55000.00),(59,48,3,4,60000.00,240000.00),(60,49,3,1,60000.00,60000.00),(61,49,2,1,55000.00,55000.00),(62,50,1,3,50000.00,150000.00),(63,51,2,2,55000.00,110000.00),(64,52,3,1,60000.00,60000.00),(65,53,4,1,75000.00,75000.00),(66,54,2,1,55000.00,55000.00),(67,55,3,1,60000.00,60000.00),(68,56,2,2,55000.00,110000.00),(69,57,3,1,60000.00,60000.00),(70,58,2,1,55000.00,55000.00),(71,59,2,1,55000.00,55000.00),(72,60,2,1,55000.00,55000.00),(73,61,2,1,55000.00,55000.00),(74,62,2,1,55000.00,55000.00),(75,63,2,2,55000.00,110000.00),(76,64,2,1,55000.00,55000.00),(77,65,2,1,55000.00,55000.00),(78,66,2,1,55000.00,55000.00),(79,67,2,2,55000.00,110000.00),(80,68,2,2,55000.00,110000.00),(81,69,2,1,55000.00,55000.00),(82,70,2,2,55000.00,110000.00),(83,71,2,2,55000.00,110000.00),(84,72,3,2,60000.00,120000.00),(85,73,2,6,55000.00,330000.00),(86,73,1,6,50000.00,300000.00),(87,74,2,6,55000.00,330000.00),(88,74,1,6,50000.00,300000.00),(89,75,1,43,45000.00,1935000.00),(90,76,2,7,55000.00,385000.00),(91,77,1,10,50000.00,500000.00),(92,78,1,2,50000.00,100000.00),(93,79,1,2,50000.00,100000.00),(94,80,2,12,55000.00,660000.00),(95,80,3,4,60000.00,240000.00),(96,81,1,2,50000.00,100000.00),(97,82,1,6,45000.00,270000.00),(98,83,1,1,50000.00,50000.00);
/*!40000 ALTER TABLE `detail_penjualan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pelanggan`
--

DROP TABLE IF EXISTS `pelanggan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pelanggan` (
  `id_pelanggan` int(11) NOT NULL AUTO_INCREMENT,
  `nama_pelanggan` varchar(100) NOT NULL,
  `no_telepon` varchar(20) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  PRIMARY KEY (`id_pelanggan`)
) ENGINE=InnoDB AUTO_INCREMENT=67 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pelanggan`
--

LOCK TABLES `pelanggan` WRITE;
/*!40000 ALTER TABLE `pelanggan` DISABLE KEYS */;
INSERT INTO `pelanggan` VALUES (1,'Pelanggan PL001',NULL,NULL),(2,'Pelanggan PL002',NULL,NULL),(3,'Pelanggan PL003',NULL,NULL),(4,'Pelanggan PL004',NULL,NULL),(5,'Pelanggan PL005',NULL,NULL),(6,'Pelanggan PL006',NULL,NULL),(7,'Pelanggan PL007',NULL,NULL),(8,'Pelanggan PL008',NULL,NULL),(9,'Pelanggan PL009',NULL,NULL),(10,'Pelanggan PL010',NULL,NULL),(11,'Pelanggan PL011',NULL,NULL),(12,'Pelanggan PL012',NULL,NULL),(13,'Pelanggan PL013',NULL,NULL),(14,'Pelanggan PL014',NULL,NULL),(15,'Pelanggan PL015',NULL,NULL),(16,'Pelanggan PL016',NULL,NULL),(17,'Pelanggan PL017',NULL,NULL),(18,'Pelanggan PL018',NULL,NULL),(19,'Pelanggan PL019',NULL,NULL),(20,'Pelanggan PL020',NULL,NULL),(21,'Pelanggan PL021',NULL,NULL),(22,'Pelanggan PL022',NULL,NULL),(23,'Pelanggan PL023',NULL,NULL),(24,'Pelanggan PL024',NULL,NULL),(25,'Pelanggan PL025',NULL,NULL),(26,'Pelanggan PL026',NULL,NULL),(27,'Pelanggan PL027',NULL,NULL),(28,'Pelanggan PL028',NULL,NULL),(29,'Pelanggan PL029',NULL,NULL),(30,'Pelanggan PL030',NULL,NULL),(31,'Pelanggan PL031',NULL,NULL),(32,'Pelanggan PL032',NULL,NULL),(33,'Pelanggan PL033',NULL,NULL),(34,'Pelanggan PL034',NULL,NULL),(35,'Pelanggan PL035',NULL,NULL),(36,'Pelanggan PL036',NULL,NULL),(37,'Pelanggan PL037',NULL,NULL),(38,'Pelanggan PL038',NULL,NULL),(39,'Pelanggan PL039',NULL,NULL),(40,'Pelanggan PL040',NULL,NULL),(41,'Pelanggan PL041',NULL,NULL),(42,'Pelanggan PL042',NULL,NULL),(43,'Pelanggan PL043',NULL,NULL),(44,'Pelanggan PL044',NULL,NULL),(45,'Pelanggan PL045',NULL,NULL),(46,'Pelanggan PL046',NULL,NULL),(47,'Pelanggan PL047',NULL,NULL),(48,'Pelanggan PL048',NULL,NULL),(49,'Pelanggan PL049',NULL,NULL),(50,'Pelanggan PL050',NULL,NULL),(51,'Pelanggan PL051',NULL,NULL),(52,'Pelanggan PL052',NULL,NULL),(53,'Pelanggan PL053',NULL,NULL),(54,'Pelanggan PL054',NULL,NULL),(55,'Pelanggan PL055',NULL,NULL),(56,'Pelanggan PL056',NULL,NULL),(57,'Pelanggan PL057',NULL,NULL),(58,'Pelanggan PL058',NULL,NULL),(59,'Pelanggan PL059',NULL,NULL),(60,'Pelanggan PL060',NULL,NULL),(61,'Pelanggan PL061',NULL,NULL),(62,'Pelanggan PL062',NULL,NULL),(63,'Pelanggan PL063',NULL,NULL),(64,'Pelanggan PL064',NULL,NULL),(65,'Pelanggan PL065',NULL,NULL),(66,'Pelanggan PL066',NULL,NULL);
/*!40000 ALTER TABLE `pelanggan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pemasok`
--

DROP TABLE IF EXISTS `pemasok`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pemasok` (
  `id_pemasok` int(11) NOT NULL AUTO_INCREMENT,
  `nama_pemasok` varchar(100) NOT NULL,
  `alamat` text DEFAULT NULL,
  `no_telepon` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_pemasok`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pemasok`
--

LOCK TABLES `pemasok` WRITE;
/*!40000 ALTER TABLE `pemasok` DISABLE KEYS */;
INSERT INTO `pemasok` VALUES (1,'Pemasok Contoh 1','Alamat contoh','-'),(2,'Pemasok Contoh 2','Alamat contoh','-'),(3,'Pemasok Contoh 3','Alamat contoh','-'),(4,'Pemasok Contoh 4','Alamat contoh','-'),(5,'Pemasok Contoh 5','Alamat contoh','-'),(6,'Pemasok Contoh 6','Alamat contoh','-'),(7,'Pemasok Contoh 7','Alamat contoh','-'),(8,'Pemasok Contoh 8','Alamat contoh','-'),(9,'Pemasok Contoh 9','Alamat contoh','-'),(10,'Pemasok Contoh 10','Alamat contoh','-');
/*!40000 ALTER TABLE `pemasok` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pembelian`
--

DROP TABLE IF EXISTS `pembelian`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pembelian` (
  `id_pembelian` int(11) NOT NULL AUTO_INCREMENT,
  `id_pemasok` int(11) NOT NULL,
  `tanggal_pembelian` date NOT NULL,
  `total_pembelian` decimal(14,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (`id_pembelian`),
  KEY `id_pemasok` (`id_pemasok`),
  CONSTRAINT `pembelian_ibfk_1` FOREIGN KEY (`id_pemasok`) REFERENCES `pemasok` (`id_pemasok`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pembelian`
--

LOCK TABLES `pembelian` WRITE;
/*!40000 ALTER TABLE `pembelian` DISABLE KEYS */;
INSERT INTO `pembelian` VALUES (1,1,'2026-11-05',4500000.00),(2,2,'2026-11-10',4000000.00),(3,3,'2026-11-15',1650000.00),(4,4,'2026-11-20',700000.00),(5,5,'2026-11-28',1100000.00),(6,6,'2026-12-03',4500000.00),(7,7,'2026-12-07',4000000.00),(8,8,'2026-12-11',1650000.00),(9,9,'2026-12-15',700000.00),(10,10,'2026-12-19',1100000.00);
/*!40000 ALTER TABLE `pembelian` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `penjualan`
--

DROP TABLE IF EXISTS `penjualan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `penjualan` (
  `id_penjualan` int(11) NOT NULL AUTO_INCREMENT,
  `id_pelanggan` int(11) DEFAULT NULL,
  `tanggal_penjualan` date NOT NULL,
  `total_penjualan` decimal(14,2) NOT NULL DEFAULT 0.00,
  `uang_bayar` decimal(14,2) NOT NULL DEFAULT 0.00,
  `uang_kembali` decimal(14,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (`id_penjualan`),
  KEY `id_pelanggan` (`id_pelanggan`),
  CONSTRAINT `penjualan_ibfk_1` FOREIGN KEY (`id_pelanggan`) REFERENCES `pelanggan` (`id_pelanggan`)
) ENGINE=InnoDB AUTO_INCREMENT=84 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `penjualan`
--

LOCK TABLES `penjualan` WRITE;
/*!40000 ALTER TABLE `penjualan` DISABLE KEYS */;
INSERT INTO `penjualan` VALUES (1,1,'2026-12-01',295000.00,295000.00,0.00),(2,2,'2026-12-01',3620000.00,3620000.00,0.00),(3,3,'2026-12-02',120000.00,120000.00,0.00),(4,4,'2026-12-02',60000.00,60000.00,0.00),(5,5,'2026-12-02',55000.00,55000.00,0.00),(6,6,'2026-12-02',100000.00,100000.00,0.00),(7,7,'2026-12-02',100000.00,100000.00,0.00),(8,8,'2026-12-02',208000.00,208000.00,0.00),(9,9,'2026-12-02',110000.00,110000.00,0.00),(10,10,'2026-12-02',150000.00,150000.00,0.00),(11,1,'2026-12-02',275000.00,275000.00,0.00),(12,11,'2026-12-02',154000.00,154000.00,0.00),(13,12,'2026-12-02',60000.00,60000.00,0.00),(14,13,'2026-12-02',110000.00,110000.00,0.00),(15,14,'2026-12-02',50000.00,50000.00,0.00),(16,15,'2026-12-03',282000.00,282000.00,0.00),(17,16,'2026-12-03',110000.00,110000.00,0.00),(18,17,'2026-12-03',120000.00,120000.00,0.00),(19,18,'2026-12-04',50000.00,50000.00,0.00),(20,15,'2026-12-04',282000.00,282000.00,0.00),(21,19,'2026-12-04',1225000.00,1225000.00,0.00),(22,1,'2026-12-05',55000.00,55000.00,0.00),(23,15,'2026-12-05',444000.00,444000.00,0.00),(24,20,'2026-12-07',110000.00,110000.00,0.00),(25,21,'2026-12-07',55000.00,55000.00,0.00),(26,1,'2026-12-07',55000.00,55000.00,0.00),(27,22,'2026-12-07',120000.00,120000.00,0.00),(28,23,'2026-12-07',200000.00,200000.00,0.00),(29,24,'2026-12-07',262000.00,262000.00,0.00),(30,25,'2026-12-08',55000.00,55000.00,0.00),(31,26,'2026-12-08',170000.00,170000.00,0.00),(32,27,'2026-12-09',60000.00,60000.00,0.00),(33,28,'2026-12-09',60000.00,60000.00,0.00),(34,29,'2026-12-09',55000.00,55000.00,0.00),(35,30,'2026-12-09',55000.00,55000.00,0.00),(36,31,'2026-12-10',200000.00,200000.00,0.00),(37,7,'2026-12-10',110000.00,110000.00,0.00),(38,32,'2026-12-12',225000.00,225000.00,0.00),(39,33,'2026-12-12',60000.00,60000.00,0.00),(40,34,'2026-12-12',60000.00,60000.00,0.00),(41,35,'2026-12-12',55000.00,55000.00,0.00),(42,36,'2026-12-12',55000.00,55000.00,0.00),(43,37,'2026-12-12',110000.00,110000.00,0.00),(44,38,'2026-12-12',50000.00,50000.00,0.00),(45,39,'2026-12-12',120000.00,120000.00,0.00),(46,40,'2026-12-12',265000.00,265000.00,0.00),(47,41,'2026-12-13',55000.00,55000.00,0.00),(48,42,'2026-12-13',240000.00,240000.00,0.00),(49,43,'2026-12-14',115000.00,115000.00,0.00),(50,44,'2026-12-15',150000.00,150000.00,0.00),(51,45,'2026-12-15',110000.00,110000.00,0.00),(52,46,'2026-12-15',60000.00,60000.00,0.00),(53,NULL,'2026-12-16',75000.00,75000.00,0.00),(54,NULL,'2026-12-16',55000.00,55000.00,0.00),(55,NULL,'2026-12-16',60000.00,60000.00,0.00),(56,NULL,'2026-12-16',110000.00,110000.00,0.00),(57,NULL,'2026-12-16',60000.00,60000.00,0.00),(58,NULL,'2026-12-16',55000.00,55000.00,0.00),(59,NULL,'2026-12-16',55000.00,55000.00,0.00),(60,NULL,'2026-12-16',55000.00,55000.00,0.00),(61,47,'2026-12-17',55000.00,55000.00,0.00),(62,48,'2026-12-17',55000.00,55000.00,0.00),(63,17,'2026-12-17',110000.00,110000.00,0.00),(64,49,'2026-12-17',55000.00,55000.00,0.00),(65,50,'2026-12-17',55000.00,55000.00,0.00),(66,51,'2026-12-17',55000.00,55000.00,0.00),(67,52,'2026-12-18',110000.00,110000.00,0.00),(68,53,'2026-12-18',110000.00,110000.00,0.00),(69,54,'2026-12-18',55000.00,55000.00,0.00),(70,55,'2026-12-18',110000.00,110000.00,0.00),(71,56,'2026-12-18',110000.00,110000.00,0.00),(72,57,'2026-12-18',120000.00,120000.00,0.00),(73,43,'2026-12-18',630000.00,630000.00,0.00),(74,58,'2026-12-18',630000.00,630000.00,0.00),(75,59,'2026-12-18',1935000.00,1935000.00,0.00),(76,60,'2026-12-18',385000.00,385000.00,0.00),(77,61,'2026-12-20',500000.00,500000.00,0.00),(78,62,'2026-12-21',100000.00,100000.00,0.00),(79,63,'2026-12-21',100000.00,100000.00,0.00),(80,64,'2026-12-21',900000.00,900000.00,0.00),(81,65,'2026-12-21',100000.00,100000.00,0.00),(82,66,'2026-12-21',270000.00,270000.00,0.00),(83,25,'2026-12-21',50000.00,50000.00,0.00);
/*!40000 ALTER TABLE `penjualan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produk`
--

DROP TABLE IF EXISTS `produk`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `produk` (
  `id_produk` int(11) NOT NULL AUTO_INCREMENT,
  `nama_produk` varchar(100) NOT NULL,
  `satuan` varchar(30) NOT NULL,
  `harga_beli` decimal(12,2) NOT NULL,
  `harga_jual` decimal(12,2) NOT NULL,
  `stok` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id_produk`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produk`
--

LOCK TABLES `produk` WRITE;
/*!40000 ALTER TABLE `produk` DISABLE KEYS */;
INSERT INTO `produk` VALUES (1,'Telur Omega Kecil','piring',45000.00,50000.00,50),(2,'Telur Omega Sedang','piring',50000.00,55000.00,50),(3,'Telur Omega Besar','piring',55000.00,60000.00,50),(4,'Telur Omega Jumbo','piring',70000.00,75000.00,50),(5,'Telur Omega Campur','piring',55000.00,60000.00,50);
/*!40000 ALTER TABLE `produk` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-22 11:33:42
