-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: db_toko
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
-- Current Database: `db_toko`
--

/*!40000 DROP DATABASE IF EXISTS `db_toko`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `db_toko` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;

USE `db_toko`;

--
-- Table structure for table `barang`
--

DROP TABLE IF EXISTS `barang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `barang` (
  `idbarang` int(11) NOT NULL AUTO_INCREMENT,
  `jenis` char(1) NOT NULL,
  `nama` varchar(45) NOT NULL,
  `idsatuan` int(11) NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `harga` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`idbarang`),
  KEY `fk_barang_satuan` (`idsatuan`),
  CONSTRAINT `fk_barang_satuan` FOREIGN KEY (`idsatuan`) REFERENCES `satuan` (`idsatuan`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `barang`
--

LOCK TABLES `barang` WRITE;
/*!40000 ALTER TABLE `barang` DISABLE KEYS */;
INSERT INTO `barang` VALUES (1,'M','Beras Premium 5 Kg',3,1,68000),(2,'M','Gula Pasir',4,1,16000),(3,'M','Mi Instan Goreng',1,1,3000),(4,'M','Biskuit Kaleng',2,1,45000),(5,'N','Air Mineral 600 ml',1,1,2500),(6,'N','Minyak Goreng',5,1,18000),(7,'K','Sabun Mandi Batang',1,1,3500),(8,'K','Deterjen Bubuk 800 g',3,0,21000);
/*!40000 ALTER TABLE `barang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detail_penerimaan`
--

DROP TABLE IF EXISTS `detail_penerimaan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `detail_penerimaan` (
  `iddetail_penerimaan` bigint(20) NOT NULL AUTO_INCREMENT,
  `idpenerimaan` bigint(20) NOT NULL,
  `barang_idbarang` int(11) NOT NULL,
  `jumlah_terima` int(11) NOT NULL,
  `harga_satuan_terima` int(11) NOT NULL,
  `harga_lama` int(11) DEFAULT NULL,
  `status_harga` char(1) NOT NULL DEFAULT 'N',
  `catatan_harga` varchar(200) DEFAULT NULL,
  `diajukan_oleh` int(11) DEFAULT NULL,
  `diproses_oleh` int(11) DEFAULT NULL,
  `diproses_at` datetime DEFAULT NULL,
  `catatan_admin` varchar(200) DEFAULT NULL,
  `sub_total_terima` int(11) NOT NULL,
  PRIMARY KEY (`iddetail_penerimaan`),
  KEY `fk_detpenerimaan_penerimaan` (`idpenerimaan`),
  KEY `fk_detpenerimaan_barang` (`barang_idbarang`),
  KEY `fk_detpenerimaan_admin` (`diproses_oleh`),
  KEY `fk_detpenerimaan_pengaju` (`diajukan_oleh`),
  CONSTRAINT `fk_detpenerimaan_admin` FOREIGN KEY (`diproses_oleh`) REFERENCES `user` (`iduser`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_detpenerimaan_barang` FOREIGN KEY (`barang_idbarang`) REFERENCES `barang` (`idbarang`) ON UPDATE CASCADE,
  CONSTRAINT `fk_detpenerimaan_penerimaan` FOREIGN KEY (`idpenerimaan`) REFERENCES `penerimaan` (`idpenerimaan`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_detpenerimaan_pengaju` FOREIGN KEY (`diajukan_oleh`) REFERENCES `user` (`iduser`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detail_penerimaan`
--

LOCK TABLES `detail_penerimaan` WRITE;
/*!40000 ALTER TABLE `detail_penerimaan` DISABLE KEYS */;
INSERT INTO `detail_penerimaan` VALUES (1,1,1,20,68000,NULL,'N',NULL,NULL,NULL,NULL,NULL,1360000),(2,1,2,30,16000,NULL,'N',NULL,NULL,NULL,NULL,NULL,480000),(3,1,3,100,3000,NULL,'N',NULL,NULL,NULL,NULL,NULL,300000),(4,2,5,30,2500,NULL,'N',NULL,NULL,NULL,NULL,NULL,75000),(5,2,5,15,2500,NULL,'N',NULL,NULL,NULL,NULL,NULL,37500),(6,2,6,10,1700,NULL,'N',NULL,NULL,NULL,NULL,NULL,17000),(7,2,5,5,1500,2500,'T','Ada penurunan harga barang sebesar Rp1.000',NULL,1,'2026-12-18 08:39:30',NULL,7500),(8,3,6,5,20000,17000,'T','Kenaikan harga menjadi Rp20.000',3,1,'2026-12-18 08:39:33',NULL,100000),(9,2,6,5,17000,NULL,'N',NULL,NULL,NULL,NULL,NULL,85000),(10,2,6,5,18000,17000,'S',NULL,3,1,'2026-12-18 08:39:51',NULL,90000);
/*!40000 ALTER TABLE `detail_penerimaan` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_after_insert_detail_penerimaan
AFTER INSERT ON detail_penerimaan
FOR EACH ROW
BEGIN
    DECLARE v_stok_sebelum INT DEFAULT 0;

    SELECT COALESCE((
        SELECT stok
        FROM kartu_stok
        WHERE idbarang = NEW.barang_idbarang
        ORDER BY idkartu_stok DESC
        LIMIT 1
    ), 0) INTO v_stok_sebelum;

    INSERT INTO kartu_stok (jenis_transaksi, masuk, keluar, stok, idtransaksi, idbarang)
    VALUES ('M', NEW.jumlah_terima, 0, v_stok_sebelum + NEW.jumlah_terima, NEW.idpenerimaan, NEW.barang_idbarang);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_after_delete_detail_penerimaan
AFTER DELETE ON detail_penerimaan
FOR EACH ROW
BEGIN
	DECLARE v_stok_sebelum INT DEFAULT 0;
    
    SELECT COALESCE(stok, 0) INTO v_stok_sebelum
    FROM kartu_stok
    WHERE idbarang = OLD.barang_idbarang
    ORDER BY idkartu_stok DESC
    LIMIT 1;
    
    INSERT INTO kartu_stok (jenis_transaksi, masuk, keluar, stok, idtransaksi, idbarang)
    VALUES ('X', 0, OLD.jumlah_terima, v_stok_sebelum - OLD.jumlah_terima, OLD.idpenerimaan, OLD.barang_idbarang);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `detail_pengadaan`
--

DROP TABLE IF EXISTS `detail_pengadaan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `detail_pengadaan` (
  `iddetail_pengadaan` bigint(20) NOT NULL AUTO_INCREMENT,
  `harga_satuan` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `sub_total` int(11) NOT NULL,
  `idbarang` int(11) NOT NULL,
  `idpengadaan` bigint(20) NOT NULL,
  PRIMARY KEY (`iddetail_pengadaan`),
  KEY `fk_detpengadaan_barang` (`idbarang`),
  KEY `fk_detpengadaan_pengadaan` (`idpengadaan`),
  CONSTRAINT `fk_detpengadaan_barang` FOREIGN KEY (`idbarang`) REFERENCES `barang` (`idbarang`) ON UPDATE CASCADE,
  CONSTRAINT `fk_detpengadaan_pengadaan` FOREIGN KEY (`idpengadaan`) REFERENCES `pengadaan` (`idpengadaan`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detail_pengadaan`
--

LOCK TABLES `detail_pengadaan` WRITE;
/*!40000 ALTER TABLE `detail_pengadaan` DISABLE KEYS */;
INSERT INTO `detail_pengadaan` VALUES (1,68000,20,1360000,1,1),(2,16000,30,480000,2,1),(3,3000,100,300000,3,1),(4,2500,50,125000,5,2),(5,17000,25,425000,6,2);
/*!40000 ALTER TABLE `detail_pengadaan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detail_penjualan`
--

DROP TABLE IF EXISTS `detail_penjualan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `detail_penjualan` (
  `iddetail_penjualan` bigint(20) NOT NULL AUTO_INCREMENT,
  `harga_satuan` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `subtotal` int(11) NOT NULL,
  `penjualan_idpenjualan` int(11) NOT NULL,
  `idbarang` int(11) NOT NULL,
  PRIMARY KEY (`iddetail_penjualan`),
  KEY `fk_detpenjualan_barang` (`idbarang`),
  KEY `fk_detpenjualan_penjualan` (`penjualan_idpenjualan`),
  CONSTRAINT `fk_detpenjualan_barang` FOREIGN KEY (`idbarang`) REFERENCES `barang` (`idbarang`) ON UPDATE CASCADE,
  CONSTRAINT `fk_detpenjualan_penjualan` FOREIGN KEY (`penjualan_idpenjualan`) REFERENCES `penjualan` (`idpenjualan`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detail_penjualan`
--

LOCK TABLES `detail_penjualan` WRITE;
/*!40000 ALTER TABLE `detail_penjualan` DISABLE KEYS */;
INSERT INTO `detail_penjualan` VALUES (1,74800,3,224400,1,1),(2,3300,15,49500,1,3),(3,2750,10,27500,1,5),(4,2750,1,2750,5,5),(5,74800,1,74800,5,1),(8,17600,1,17600,7,2),(9,74800,3,224400,11,1),(11,17600,1,17600,12,2);
/*!40000 ALTER TABLE `detail_penjualan` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_after_insert_detail_penjualan
AFTER INSERT ON detail_penjualan
FOR EACH ROW
BEGIN
	DECLARE v_stok_sebelum INT DEFAULT 0;
    
    SELECT COALESCE(stok, 0) INTO v_stok_sebelum
    FROM kartu_stok
    WHERE idbarang = NEW.idbarang
    ORDER BY idkartu_stok DESC
    LIMIT 1;
    
    INSERT INTO kartu_stok (jenis_transaksi, masuk, keluar, stok, idtransaksi, idbarang)
    VALUES ('K', 0, NEW.jumlah, v_stok_sebelum - NEW.jumlah, NEW.penjualan_idpenjualan, NEW.idbarang);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_after_delete_detail_penjualan
AFTER DELETE ON detail_penjualan
FOR EACH ROW
BEGIN
    DECLARE v_stok_sebelum INT DEFAULT 0;

    SELECT COALESCE(stok, 0) INTO v_stok_sebelum
    FROM kartu_stok
    WHERE idbarang = OLD.idbarang
    ORDER BY idkartu_stok DESC
    LIMIT 1;

    INSERT INTO kartu_stok (jenis_transaksi, masuk, keluar, stok, idtransaksi, idbarang)
    VALUES ('B', OLD.jumlah, 0, v_stok_sebelum + OLD.jumlah, OLD.penjualan_idpenjualan, OLD.idbarang);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `detail_retur`
--

DROP TABLE IF EXISTS `detail_retur`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `detail_retur` (
  `iddetail_retur` int(11) NOT NULL AUTO_INCREMENT,
  `jumlah` int(11) NOT NULL,
  `alasan` varchar(200) NOT NULL,
  `idretur` bigint(20) NOT NULL,
  `iddetail_penerimaan` bigint(20) NOT NULL,
  PRIMARY KEY (`iddetail_retur`),
  KEY `fk_detretur_retur` (`idretur`),
  KEY `fk_detretur_detpenerimaan` (`iddetail_penerimaan`),
  CONSTRAINT `fk_detretur_detpenerimaan` FOREIGN KEY (`iddetail_penerimaan`) REFERENCES `detail_penerimaan` (`iddetail_penerimaan`) ON UPDATE CASCADE,
  CONSTRAINT `fk_detretur_retur` FOREIGN KEY (`idretur`) REFERENCES `retur` (`idretur`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detail_retur`
--

LOCK TABLES `detail_retur` WRITE;
/*!40000 ALTER TABLE `detail_retur` DISABLE KEYS */;
INSERT INTO `detail_retur` VALUES (1,2,'Kemasan dus penyok dan sobek saat pengiriman',1,3),(2,5,'ada dent di kemasan botol yang cukup parah',4,4),(3,15,'ada bocor',3,1);
/*!40000 ALTER TABLE `detail_retur` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kartu_stok`
--

DROP TABLE IF EXISTS `kartu_stok`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `kartu_stok` (
  `idkartu_stok` bigint(20) NOT NULL AUTO_INCREMENT,
  `jenis_transaksi` char(1) NOT NULL,
  `masuk` int(11) NOT NULL DEFAULT 0,
  `keluar` int(11) NOT NULL DEFAULT 0,
  `stok` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `idtransaksi` int(11) NOT NULL,
  `idbarang` int(11) NOT NULL,
  PRIMARY KEY (`idkartu_stok`),
  KEY `fk_kartustok_barang` (`idbarang`),
  CONSTRAINT `fk_kartustok_barang` FOREIGN KEY (`idbarang`) REFERENCES `barang` (`idbarang`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kartu_stok`
--

LOCK TABLES `kartu_stok` WRITE;
/*!40000 ALTER TABLE `kartu_stok` DISABLE KEYS */;
INSERT INTO `kartu_stok` VALUES (1,'M',20,0,20,'2026-12-13 16:17:01',1,1),(2,'M',30,0,30,'2026-12-13 16:17:02',1,2),(3,'M',100,0,100,'2026-12-13 16:17:03',1,3),(4,'M',30,0,30,'2026-12-13 16:17:19',2,5),(5,'K',0,3,17,'2026-12-13 16:17:25',1,1),(6,'K',0,15,85,'2026-12-13 16:17:26',1,3),(7,'K',0,10,20,'2026-12-13 16:17:28',1,5),(8,'R',0,2,83,'2026-12-13 16:17:35',1,3),(9,'M',15,0,35,'2026-12-13 17:29:42',2,5),(10,'M',10,0,10,'2026-12-13 17:29:56',2,6),(11,'K',0,1,34,'2026-12-17 09:36:22',5,5),(12,'K',0,1,16,'2026-12-17 09:36:41',5,1),(13,'B',1,0,17,'2026-12-17 18:17:19',5,1),(14,'B',1,0,35,'2026-12-17 18:17:19',5,5),(15,'K',0,1,34,'2026-12-17 18:17:31',6,5),(16,'K',0,1,82,'2026-12-17 18:17:42',6,3),(17,'B',1,0,35,'2026-12-17 18:17:45',6,5),(18,'B',1,0,83,'2026-12-17 18:17:57',6,3),(19,'K',0,1,29,'2026-12-17 18:18:15',7,2),(20,'B',1,0,30,'2026-12-17 18:20:57',7,2),(21,'M',5,0,40,'2026-12-17 20:08:22',2,5),(22,'M',5,0,15,'2026-12-17 20:14:01',3,6),(23,'M',5,0,20,'2026-12-18 01:37:41',2,6),(24,'M',5,0,25,'2026-12-18 01:39:01',2,6),(25,'K',0,3,14,'2026-12-18 01:58:44',11,1),(26,'K',0,2,38,'2026-12-18 02:00:44',12,5),(27,'K',0,1,29,'2026-12-18 02:00:50',12,2),(28,'B',2,0,40,'2026-12-18 02:02:02',12,5),(29,'K',0,2,38,'2026-12-18 02:02:17',12,5),(30,'B',2,0,40,'2026-12-18 02:02:22',12,5),(31,'B',1,0,30,'2026-12-18 02:03:16',12,2);
/*!40000 ALTER TABLE `kartu_stok` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `margin_penjualan`
--

DROP TABLE IF EXISTS `margin_penjualan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `margin_penjualan` (
  `idmargin_penjualan` int(11) NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `persen` double NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `iduser` int(11) NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`idmargin_penjualan`),
  KEY `fk_margin_user` (`iduser`),
  CONSTRAINT `fk_margin_user` FOREIGN KEY (`iduser`) REFERENCES `user` (`iduser`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `margin_penjualan`
--

LOCK TABLES `margin_penjualan` WRITE;
/*!40000 ALTER TABLE `margin_penjualan` DISABLE KEYS */;
INSERT INTO `margin_penjualan` VALUES (1,'2026-11-17 04:52:07',5,0,1,'2026-11-17 04:52:07'),(2,'2026-11-17 04:52:07',8,0,1,'2026-12-13 16:58:21'),(3,'2026-11-17 04:52:07',10,1,1,'2026-12-13 16:58:21');
/*!40000 ALTER TABLE `margin_penjualan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `penerimaan`
--

DROP TABLE IF EXISTS `penerimaan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `penerimaan` (
  `idpenerimaan` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` char(1) NOT NULL DEFAULT 'P',
  `idpengadaan` bigint(20) NOT NULL,
  `iduser` int(11) NOT NULL,
  PRIMARY KEY (`idpenerimaan`),
  KEY `fk_penerimaan_pengadaan` (`idpengadaan`),
  KEY `fk_penerimaan_user` (`iduser`),
  CONSTRAINT `fk_penerimaan_pengadaan` FOREIGN KEY (`idpengadaan`) REFERENCES `pengadaan` (`idpengadaan`) ON UPDATE CASCADE,
  CONSTRAINT `fk_penerimaan_user` FOREIGN KEY (`iduser`) REFERENCES `user` (`iduser`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `penerimaan`
--

LOCK TABLES `penerimaan` WRITE;
/*!40000 ALTER TABLE `penerimaan` DISABLE KEYS */;
INSERT INTO `penerimaan` VALUES (1,'2026-12-13 16:16:57','S',1,1),(2,'2026-12-13 16:17:13','S',2,1),(3,'2026-12-13 17:32:40','S',2,1);
/*!40000 ALTER TABLE `penerimaan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pengadaan`
--

DROP TABLE IF EXISTS `pengadaan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pengadaan` (
  `idpengadaan` bigint(20) NOT NULL AUTO_INCREMENT,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  `user_iduser` int(11) NOT NULL,
  `status` char(1) NOT NULL DEFAULT 'P',
  `vendor_idvendor` int(11) NOT NULL,
  `subtotal_nilai` int(11) NOT NULL DEFAULT 0,
  `ppn` int(11) NOT NULL DEFAULT 0,
  `total_nilai` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`idpengadaan`),
  KEY `fk_pengadaan_user` (`user_iduser`),
  KEY `fk_pengadaan_vendor` (`vendor_idvendor`),
  CONSTRAINT `fk_pengadaan_user` FOREIGN KEY (`user_iduser`) REFERENCES `user` (`iduser`) ON UPDATE CASCADE,
  CONSTRAINT `fk_pengadaan_vendor` FOREIGN KEY (`vendor_idvendor`) REFERENCES `vendor` (`idvendor`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pengadaan`
--

LOCK TABLES `pengadaan` WRITE;
/*!40000 ALTER TABLE `pengadaan` DISABLE KEYS */;
INSERT INTO `pengadaan` VALUES (1,'2026-12-13 16:16:42',1,'S',1,2140000,235400,2375400),(2,'2026-12-13 16:17:05',1,'S',2,550000,60500,610500);
/*!40000 ALTER TABLE `pengadaan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `penjualan`
--

DROP TABLE IF EXISTS `penjualan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `penjualan` (
  `idpenjualan` int(11) NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `subtotal_nilai` int(11) NOT NULL DEFAULT 0,
  `ppn` int(11) NOT NULL DEFAULT 0,
  `total_nilai` int(11) NOT NULL DEFAULT 0,
  `iduser` int(11) NOT NULL,
  `idmargin_penjualan` int(11) NOT NULL,
  `status` char(1) NOT NULL DEFAULT 'P',
  PRIMARY KEY (`idpenjualan`),
  KEY `fk_penjualan_user` (`iduser`),
  KEY `fk_penjualan_margin` (`idmargin_penjualan`),
  CONSTRAINT `fk_penjualan_margin` FOREIGN KEY (`idmargin_penjualan`) REFERENCES `margin_penjualan` (`idmargin_penjualan`) ON UPDATE CASCADE,
  CONSTRAINT `fk_penjualan_user` FOREIGN KEY (`iduser`) REFERENCES `user` (`iduser`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `penjualan`
--

LOCK TABLES `penjualan` WRITE;
/*!40000 ALTER TABLE `penjualan` DISABLE KEYS */;
INSERT INTO `penjualan` VALUES (1,'2026-12-13 16:17:20',301400,33154,334554,2,3,'S'),(5,'2026-12-17 09:36:10',77550,8531,86081,1,3,'B'),(7,'2026-12-17 18:18:08',17600,1936,19536,1,3,'B'),(11,'2026-12-18 01:58:10',224400,24684,249084,2,3,'S'),(12,'2026-12-18 02:00:20',17600,1936,19536,2,3,'B');
/*!40000 ALTER TABLE `penjualan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `retur`
--

DROP TABLE IF EXISTS `retur`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `retur` (
  `idretur` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `idpenerimaan` bigint(20) NOT NULL,
  `iduser` int(11) NOT NULL,
  `status` char(1) NOT NULL DEFAULT 'A',
  `diproses_oleh` int(11) DEFAULT NULL,
  `diproses_at` datetime DEFAULT NULL,
  `catatan_admin` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`idretur`),
  KEY `fk_retur_penerimaan` (`idpenerimaan`),
  KEY `fk_retur_user` (`iduser`),
  KEY `fk_retur_admin` (`diproses_oleh`),
  CONSTRAINT `fk_retur_admin` FOREIGN KEY (`diproses_oleh`) REFERENCES `user` (`iduser`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_retur_penerimaan` FOREIGN KEY (`idpenerimaan`) REFERENCES `penerimaan` (`idpenerimaan`) ON UPDATE CASCADE,
  CONSTRAINT `fk_retur_user` FOREIGN KEY (`iduser`) REFERENCES `user` (`iduser`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `retur`
--

LOCK TABLES `retur` WRITE;
/*!40000 ALTER TABLE `retur` DISABLE KEYS */;
INSERT INTO `retur` VALUES (1,'2026-12-13 16:17:30',1,1,'S',NULL,NULL,NULL),(2,'2026-12-17 20:06:02',3,3,'A',NULL,NULL,NULL),(3,'2026-12-17 20:06:56',1,3,'A',NULL,NULL,NULL),(4,'2026-12-18 01:41:05',2,3,'T',1,'2026-12-18 08:51:02','setelah dilakukan pengecekan, kondisi masih layak jual');
/*!40000 ALTER TABLE `retur` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role`
--

DROP TABLE IF EXISTS `role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `role` (
  `idrole` int(11) NOT NULL AUTO_INCREMENT,
  `nama_role` varchar(100) NOT NULL,
  PRIMARY KEY (`idrole`),
  UNIQUE KEY `uq_role_nama` (`nama_role`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role`
--

LOCK TABLES `role` WRITE;
/*!40000 ALTER TABLE `role` DISABLE KEYS */;
INSERT INTO `role` VALUES (1,'admin'),(3,'gudang'),(2,'kasir');
/*!40000 ALTER TABLE `role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `satuan`
--

DROP TABLE IF EXISTS `satuan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `satuan` (
  `idsatuan` int(11) NOT NULL AUTO_INCREMENT,
  `nama_satuan` varchar(45) NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  PRIMARY KEY (`idsatuan`),
  UNIQUE KEY `uq_satuan_nama` (`nama_satuan`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `satuan`
--

LOCK TABLES `satuan` WRITE;
/*!40000 ALTER TABLE `satuan` DISABLE KEYS */;
INSERT INTO `satuan` VALUES (1,'Pcs',1),(2,'Box',1),(3,'Pak',1),(4,'Kg',1),(5,'Liter',1);
/*!40000 ALTER TABLE `satuan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user` (
  `iduser` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(45) NOT NULL,
  `password` varchar(100) NOT NULL,
  `idrole` int(11) NOT NULL,
  PRIMARY KEY (`iduser`),
  UNIQUE KEY `uq_user_username` (`username`),
  KEY `fk_user_role` (`idrole`),
  CONSTRAINT `fk_user_role` FOREIGN KEY (`idrole`) REFERENCES `role` (`idrole`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'admintoko','$2y$12$ulQpVILMCZMVJxh.h4DaLeknVPx6LOFzkSToHU/uRMJkQ0J6tCwXS',1),(2,'kasirtoko','$2y$12$0BCv/im8qq9QI4KkiviRW.K3sLPmJ2n.kIEl/ytUd4Hqu54WmPkpW',2),(3,'gudangtoko','$2y$12$JD39dHDSiCamJJpmKLcIUu5umjGQ8xTP1GAEMQkiY92J5UQo8yhUG',3);
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary table structure for view `v_barang`
--

DROP TABLE IF EXISTS `v_barang`;
/*!50001 DROP VIEW IF EXISTS `v_barang`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_barang` AS SELECT
 1 AS `ID Barang`,
  1 AS `Nama Barang`,
  1 AS `Jenis Barang`,
  1 AS `Satuan Barang`,
  1 AS `Harga Pokok`,
  1 AS `Status Barang` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_barang_kasir`
--

DROP TABLE IF EXISTS `v_barang_kasir`;
/*!50001 DROP VIEW IF EXISTS `v_barang_kasir`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_barang_kasir` AS SELECT
 1 AS `ID Barang`,
  1 AS `Nama Barang`,
  1 AS `Satuan Barang`,
  1 AS `Harga Pokok`,
  1 AS `Harga Jual`,
  1 AS `Stok Tersedia` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_dashboard_ringkasan`
--

DROP TABLE IF EXISTS `v_dashboard_ringkasan`;
/*!50001 DROP VIEW IF EXISTS `v_dashboard_ringkasan`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_dashboard_ringkasan` AS SELECT
 1 AS `total_barang_aktif`,
  1 AS `barang_stok_menipis`,
  1 AS `pengadaan_proses`,
  1 AS `omzet_hari_ini`,
  1 AS `total_omzet` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_detail_penerimaan`
--

DROP TABLE IF EXISTS `v_detail_penerimaan`;
/*!50001 DROP VIEW IF EXISTS `v_detail_penerimaan`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_detail_penerimaan` AS SELECT
 1 AS `ID Detail Penerimaan`,
  1 AS `ID Penerimaan`,
  1 AS `ID Barang`,
  1 AS `Nama Barang`,
  1 AS `Kuantitas Diterima`,
  1 AS `Harga Satuan`,
  1 AS `Harga Pokok Lama`,
  1 AS `kode_status_harga`,
  1 AS `Status Harga`,
  1 AS `Catatan Gudang`,
  1 AS `Catatan Admin`,
  1 AS `Subtotal` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_detail_pengadaan`
--

DROP TABLE IF EXISTS `v_detail_pengadaan`;
/*!50001 DROP VIEW IF EXISTS `v_detail_pengadaan`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_detail_pengadaan` AS SELECT
 1 AS `ID Detail Pengadaan`,
  1 AS `ID Pengadaan`,
  1 AS `ID Barang`,
  1 AS `Nama Barang`,
  1 AS `Satuan Barang`,
  1 AS `Harga Satuan`,
  1 AS `Kuantitas`,
  1 AS `Subtotal` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_detail_penjualan`
--

DROP TABLE IF EXISTS `v_detail_penjualan`;
/*!50001 DROP VIEW IF EXISTS `v_detail_penjualan`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_detail_penjualan` AS SELECT
 1 AS `ID Detail Penjualan`,
  1 AS `ID Penjualan`,
  1 AS `ID Barang`,
  1 AS `Nama Barang`,
  1 AS `Harga Satuan`,
  1 AS `Kuantitas`,
  1 AS `Subtotal` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_harga_jual`
--

DROP TABLE IF EXISTS `v_harga_jual`;
/*!50001 DROP VIEW IF EXISTS `v_harga_jual`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_harga_jual` AS SELECT
 1 AS `ID Barang`,
  1 AS `Nama Barang`,
  1 AS `Satuan Barang`,
  1 AS `ID Margin`,
  1 AS `Harga Jual` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_kartu_stok`
--

DROP TABLE IF EXISTS `v_kartu_stok`;
/*!50001 DROP VIEW IF EXISTS `v_kartu_stok`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_kartu_stok` AS SELECT
 1 AS `ID Kartu Stok`,
  1 AS `Waktu Transaksi`,
  1 AS `ID Barang`,
  1 AS `Nama Barang`,
  1 AS `Jenis Transaksi`,
  1 AS `ID Transaksi`,
  1 AS `Masuk`,
  1 AS `Keluar`,
  1 AS `Saldo Stok` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_margin_penjualan`
--

DROP TABLE IF EXISTS `v_margin_penjualan`;
/*!50001 DROP VIEW IF EXISTS `v_margin_penjualan`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_margin_penjualan` AS SELECT
 1 AS `ID Margin`,
  1 AS `Persentase Margin`,
  1 AS `Status Margin`,
  1 AS `Dibuat oleh`,
  1 AS `Tanggal Dibuat`,
  1 AS `Terakhir Diubah` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_penerimaan`
--

DROP TABLE IF EXISTS `v_penerimaan`;
/*!50001 DROP VIEW IF EXISTS `v_penerimaan`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_penerimaan` AS SELECT
 1 AS `ID Penerimaan`,
  1 AS `Tanggal`,
  1 AS `ID Pengadaan`,
  1 AS `Nama Vendor`,
  1 AS `Dibuat oleh`,
  1 AS `Status` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_pengadaan`
--

DROP TABLE IF EXISTS `v_pengadaan`;
/*!50001 DROP VIEW IF EXISTS `v_pengadaan`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_pengadaan` AS SELECT
 1 AS `ID Pengadaan`,
  1 AS `Tanggal`,
  1 AS `Nama Vendor`,
  1 AS `Dibuat oleh`,
  1 AS `Status`,
  1 AS `Subtotal`,
  1 AS `PPN`,
  1 AS `Total` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_pengajuan_harga`
--

DROP TABLE IF EXISTS `v_pengajuan_harga`;
/*!50001 DROP VIEW IF EXISTS `v_pengajuan_harga`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_pengajuan_harga` AS SELECT
 1 AS `ID Detail Penerimaan`,
  1 AS `ID Penerimaan`,
  1 AS `Tanggal`,
  1 AS `Nama Vendor`,
  1 AS `Diajukan oleh`,
  1 AS `ID Barang`,
  1 AS `Nama Barang`,
  1 AS `Harga Master Saat Ini`,
  1 AS `Harga Lama Pengajuan`,
  1 AS `Harga Terima Baru`,
  1 AS `Selisih`,
  1 AS `kode_status_harga`,
  1 AS `Status`,
  1 AS `Catatan Gudang`,
  1 AS `Diproses oleh`,
  1 AS `Waktu Proses`,
  1 AS `Catatan Admin` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_penjualan`
--

DROP TABLE IF EXISTS `v_penjualan`;
/*!50001 DROP VIEW IF EXISTS `v_penjualan`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_penjualan` AS SELECT
 1 AS `ID Penjualan`,
  1 AS `Tanggal`,
  1 AS `Kasir`,
  1 AS `Persentase Margin`,
  1 AS `Status`,
  1 AS `Subtotal`,
  1 AS `PPN`,
  1 AS `Total` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_penjualan_harian`
--

DROP TABLE IF EXISTS `v_penjualan_harian`;
/*!50001 DROP VIEW IF EXISTS `v_penjualan_harian`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_penjualan_harian` AS SELECT
 1 AS `Tanggal`,
  1 AS `Jumlah Transaksi`,
  1 AS `Total Penjualan` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_retur`
--

DROP TABLE IF EXISTS `v_retur`;
/*!50001 DROP VIEW IF EXISTS `v_retur`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_retur` AS SELECT
 1 AS `ID Retur`,
  1 AS `Tanggal`,
  1 AS `ID Penerimaan`,
  1 AS `Nama Vendor`,
  1 AS `Diajukan oleh`,
  1 AS `kode_status`,
  1 AS `Status`,
  1 AS `Jumlah Jenis Item`,
  1 AS `Total Unit`,
  1 AS `Diproses oleh`,
  1 AS `Waktu Proses`,
  1 AS `Catatan Admin` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_riwayat_retur`
--

DROP TABLE IF EXISTS `v_riwayat_retur`;
/*!50001 DROP VIEW IF EXISTS `v_riwayat_retur`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_riwayat_retur` AS SELECT
 1 AS `ID Retur`,
  1 AS `Tanggal`,
  1 AS `ID Penerimaan`,
  1 AS `Nama Barang`,
  1 AS `Kuantitas`,
  1 AS `Alasan`,
  1 AS `Dibuat oleh`,
  1 AS `kode_status`,
  1 AS `Status` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_satuan`
--

DROP TABLE IF EXISTS `v_satuan`;
/*!50001 DROP VIEW IF EXISTS `v_satuan`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_satuan` AS SELECT
 1 AS `ID Satuan`,
  1 AS `Nama Satuan`,
  1 AS `Status Satuan` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_satuan_aktif`
--

DROP TABLE IF EXISTS `v_satuan_aktif`;
/*!50001 DROP VIEW IF EXISTS `v_satuan_aktif`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_satuan_aktif` AS SELECT
 1 AS `ID Satuan`,
  1 AS `Nama Satuan` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_sisa_pengadaan`
--

DROP TABLE IF EXISTS `v_sisa_pengadaan`;
/*!50001 DROP VIEW IF EXISTS `v_sisa_pengadaan`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_sisa_pengadaan` AS SELECT
 1 AS `ID Pengadaan`,
  1 AS `ID Barang`,
  1 AS `Nama Barang`,
  1 AS `Jumlah Dipesan`,
  1 AS `Jumlah Diterima`,
  1 AS `Sisa` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_stok_barang`
--

DROP TABLE IF EXISTS `v_stok_barang`;
/*!50001 DROP VIEW IF EXISTS `v_stok_barang`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_stok_barang` AS SELECT
 1 AS `ID Barang`,
  1 AS `Nama Barang`,
  1 AS `Satuan Barang`,
  1 AS `Status Barang`,
  1 AS `Stok` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_user`
--

DROP TABLE IF EXISTS `v_user`;
/*!50001 DROP VIEW IF EXISTS `v_user`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_user` AS SELECT
 1 AS `ID Pengguna`,
  1 AS `Nama Pengguna`,
  1 AS `Peran` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_vendor`
--

DROP TABLE IF EXISTS `v_vendor`;
/*!50001 DROP VIEW IF EXISTS `v_vendor`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_vendor` AS SELECT
 1 AS `ID Vendor`,
  1 AS `Nama Vendor`,
  1 AS `Status Badan Hukum`,
  1 AS `Status Vendor` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_vendor_aktif`
--

DROP TABLE IF EXISTS `v_vendor_aktif`;
/*!50001 DROP VIEW IF EXISTS `v_vendor_aktif`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_vendor_aktif` AS SELECT
 1 AS `ID Vendor`,
  1 AS `Nama Vendor`,
  1 AS `Status Badan Hukum` */;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `vendor`
--

DROP TABLE IF EXISTS `vendor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `vendor` (
  `idvendor` int(11) NOT NULL AUTO_INCREMENT,
  `nama_vendor` varchar(100) NOT NULL,
  `badan_hukum` char(1) NOT NULL DEFAULT 'Y',
  `status` char(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`idvendor`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendor`
--

LOCK TABLES `vendor` WRITE;
/*!40000 ALTER TABLE `vendor` DISABLE KEYS */;
INSERT INTO `vendor` VALUES (1,'PT Indoprisma Marcotama','Y','1'),(2,'PT Sumber Alfajaya Triria Tbk','Y','1'),(3,'UD Abadi Nan Jaya','N','1'),(4,'PT Mitra Nusa','Y','0');
/*!40000 ALTER TABLE `vendor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'db_toko'
--

--
-- Dumping routines for database 'db_toko'
--
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_harga_jual` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_harga_jual`(p_idbarang INT) RETURNS int(11)
    READS SQL DATA
BEGIN
	RETURN (SELECT ROUND(b.harga * (1 + m.persen / 100))
			FROM barang b
            JOIN margin_penjualan m
            ON m.idmargin_penjualan = fn_idmargin_aktif()
            WHERE b.idbarang = p_idbarang);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_idmargin_aktif` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_idmargin_aktif`() RETURNS int(11)
    READS SQL DATA
BEGIN
	RETURN (SELECT MAX(idmargin_penjualan)
			FROM margin_penjualan
            WHERE status = 1);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_jumlah_diterima` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_jumlah_diterima`(p_idpengadaan BIGINT, p_idbarang INT) RETURNS int(11)
    READS SQL DATA
BEGIN
	RETURN (SELECT COALESCE((SELECT SUM(dpn.jumlah_terima)
							 FROM detail_penerimaan dpn
                             JOIN penerimaan pn ON pn.idpenerimaan = dpn.idpenerimaan
                             WHERE pn.idpengadaan = dp.idpengadaan
                             AND dpn.barang_idbarang = dp.idbarang
                             AND pn.status <> 'B'), 0)
			FROM detail_pengadaan dp
            WHERE dp.idpengadaan = p_idpengadaan
            AND dp.idbarang = p_idbarang
            LIMIT 1);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_ppn` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_ppn`(p_subtotal INT) RETURNS int(11)
    DETERMINISTIC
BEGIN
	RETURN ROUND(p_subtotal * 11 / 100);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_sisa_pengadaan` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_sisa_pengadaan`(p_idpengadaan BIGINT, p_idbarang INT) RETURNS int(11)
    READS SQL DATA
BEGIN
    RETURN COALESCE((SELECT SUM(jumlah)
                     FROM detail_pengadaan
                     WHERE idpengadaan = p_idpengadaan
                       AND idbarang = p_idbarang), 0)
           - fn_jumlah_diterima(p_idpengadaan, p_idbarang);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_sisa_retur` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_sisa_retur`(p_iddetail_penerimaan BIGINT) RETURNS int(11)
    READS SQL DATA
    DETERMINISTIC
BEGIN
    DECLARE v_terima INT DEFAULT 0;
    DECLARE v_retur INT DEFAULT 0;

    SELECT COALESCE(jumlah_terima, 0) INTO v_terima
    FROM detail_penerimaan
    WHERE iddetail_penerimaan = p_iddetail_penerimaan;

    SELECT COALESCE(SUM(dr.jumlah), 0) INTO v_retur
    FROM detail_retur dr
    JOIN retur r ON r.idretur = dr.idretur
    WHERE dr.iddetail_penerimaan = p_iddetail_penerimaan
      AND r.status <> 'T';

    RETURN v_terima - v_retur;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_stok_barang` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_stok_barang`(p_idbarang INT) RETURNS int(11)
    READS SQL DATA
BEGIN
	RETURN (SELECT COALESCE((SELECT SUM(k.masuk) - SUM(k.keluar)
							 FROM kartu_stok k
                             WHERE k.idbarang = b.idbarang), 0)
			FROM barang b
            WHERE b.idbarang = p_idbarang);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_aktifkan_margin` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_aktifkan_margin`(
    IN p_idmargin INT
)
BEGIN
    START TRANSACTION;
    UPDATE margin_penjualan SET status = 0 WHERE status = 1;
    UPDATE margin_penjualan SET status = 1 WHERE idmargin_penjualan = p_idmargin;
    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_batal_pengadaan` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_batal_pengadaan`(
    IN p_idpengadaan BIGINT
)
BEGIN
    DECLARE v_status CHAR(1);
    DECLARE v_jml_penerimaan INT DEFAULT 0;

    SELECT status INTO v_status FROM pengadaan WHERE idpengadaan = p_idpengadaan;

    SELECT COUNT(*) INTO v_jml_penerimaan
    FROM penerimaan
    WHERE idpengadaan = p_idpengadaan AND status <> 'B';

    IF v_status <> 'P' OR v_jml_penerimaan > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Pengadaan tidak dapat dibatalkan karena sudah diproses atau selesai.';
    END IF;

    UPDATE pengadaan SET status = 'B' WHERE idpengadaan = p_idpengadaan;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_buat_penerimaan` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_buat_penerimaan`(
    IN p_idpengadaan BIGINT,
    IN p_iduser INT
)
BEGIN
    DECLARE v_status CHAR(1);
    SELECT status INTO v_status FROM pengadaan WHERE idpengadaan = p_idpengadaan;

    IF v_status <> 'P' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Pengadaan tidak valid atau sudah selesai/batal.';
    END IF;

    INSERT INTO penerimaan (status, idpengadaan, iduser)
    VALUES ('P', p_idpengadaan, p_iduser);

    SELECT LAST_INSERT_ID() AS idpenerimaan;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_buat_pengadaan` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_buat_pengadaan`(
    IN p_iduser INT,
    IN p_idvendor INT
)
BEGIN
    INSERT INTO pengadaan (user_iduser, status, vendor_idvendor, subtotal_nilai, ppn, total_nilai)
    VALUES (p_iduser, 'P', p_idvendor, 0, 0, 0);

    SELECT LAST_INSERT_ID() AS idpengadaan;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_buat_penjualan` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_buat_penjualan`(
    IN p_iduser INT
)
BEGIN
    DECLARE v_idmargin INT;
    SET v_idmargin = fn_idmargin_aktif();

    IF v_idmargin IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Belum ada margin penjualan yang aktif.';
    END IF;

    INSERT INTO penjualan (subtotal_nilai, ppn, total_nilai, iduser, idmargin_penjualan)
    VALUES (0, 0, 0, p_iduser, v_idmargin);

    SELECT LAST_INSERT_ID() AS idpenjualan;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_buat_retur` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_buat_retur`(
    IN p_idpenerimaan INT,
    IN p_iduser INT
)
BEGIN
    DECLARE v_status_pn CHAR(1);

    SELECT status INTO v_status_pn FROM penerimaan WHERE idpenerimaan = p_idpenerimaan;

    IF v_status_pn IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Dokumen penerimaan tidak ditemukan.';
    END IF;

    IF v_status_pn = 'B' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Tidak dapat mengajukan retur untuk penerimaan yang dibatalkan.';
    END IF;

    INSERT INTO retur (idpenerimaan, iduser, status)
    VALUES (p_idpenerimaan, p_iduser, 'A');

    SELECT LAST_INSERT_ID() AS idretur;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_hapus_detail_pengadaan` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_hapus_detail_pengadaan`(
    IN p_iddetail_pengadaan BIGINT
)
BEGIN
    DECLARE v_idpengadaan BIGINT;
    DECLARE v_status CHAR(1);
    DECLARE v_jml_penerimaan INT DEFAULT 0;
    DECLARE v_subtotal_header INT;
    DECLARE v_ppn INT;

    SELECT idpengadaan INTO v_idpengadaan
    FROM detail_pengadaan
    WHERE iddetail_pengadaan = p_iddetail_pengadaan;

    SELECT status INTO v_status FROM pengadaan WHERE idpengadaan = v_idpengadaan;

    SELECT COUNT(*) INTO v_jml_penerimaan
    FROM penerimaan
    WHERE idpengadaan = v_idpengadaan AND status <> 'B';

    IF v_status <> 'P' OR v_jml_penerimaan > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Item pengadaan tidak dapat dihapus karena sudah ada penerimaan.';
    END IF;

    DELETE FROM detail_pengadaan WHERE iddetail_pengadaan = p_iddetail_pengadaan;

    SELECT COALESCE(SUM(sub_total), 0) INTO v_subtotal_header
    FROM detail_pengadaan
    WHERE idpengadaan = v_idpengadaan;

    SET v_ppn = fn_ppn(v_subtotal_header);

    UPDATE pengadaan
    SET subtotal_nilai = v_subtotal_header,
        ppn = v_ppn,
        total_nilai = v_subtotal_header + v_ppn
    WHERE idpengadaan = v_idpengadaan;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_hapus_detail_penjualan` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_hapus_detail_penjualan`(
    IN p_iddetail_penjualan BIGINT
)
BEGIN
    DECLARE v_idpenjualan INT;
    DECLARE v_status CHAR(1);
    DECLARE v_subtotal_header INT;
    DECLARE v_ppn INT;

    SELECT penjualan_idpenjualan INTO v_idpenjualan
    FROM detail_penjualan
    WHERE iddetail_penjualan = p_iddetail_penjualan;

    IF v_idpenjualan IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Item penjualan tidak ditemukan.';
    END IF;

    SELECT status INTO v_status
    FROM penjualan
    WHERE idpenjualan = v_idpenjualan;

    IF v_status <> 'P' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Item tidak dapat dihapus karena nota sudah dikunci (Selesai/Batal).';
    END IF;

    DELETE FROM detail_penjualan WHERE iddetail_penjualan = p_iddetail_penjualan;

    SELECT COALESCE(SUM(subtotal), 0) INTO v_subtotal_header
    FROM detail_penjualan
    WHERE penjualan_idpenjualan = v_idpenjualan;

    SET v_ppn = fn_ppn(v_subtotal_header);

    UPDATE penjualan
    SET subtotal_nilai = v_subtotal_header,
        ppn = v_ppn,
        total_nilai = v_subtotal_header + v_ppn
    WHERE idpenjualan = v_idpenjualan;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_hapus_penjualan` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_hapus_penjualan`(
    IN p_idpenjualan INT
)
BEGIN
    DECLARE v_status CHAR(1);

    SELECT status INTO v_status FROM penjualan WHERE idpenjualan = p_idpenjualan;

    IF v_status IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Nota penjualan tidak ditemukan.';
    END IF;

    IF v_status <> 'P' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Hanya draft nota (Proses) yang dapat dihapus. Gunakan Void untuk nota Selesai.';
    END IF;

    DELETE FROM penjualan WHERE idpenjualan = p_idpenjualan;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_selesaikan_penjualan` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_selesaikan_penjualan`(
    IN p_idpenjualan INT
)
BEGIN
    DECLARE v_status CHAR(1);
    DECLARE v_jml_item INT DEFAULT 0;

    SELECT status INTO v_status FROM penjualan WHERE idpenjualan = p_idpenjualan;

    IF v_status IS NULL OR v_status <> 'P' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Nota tidak valid atau sudah diselesaikan/dibatalkan.';
    END IF;

    SELECT COUNT(*) INTO v_jml_item
    FROM detail_penjualan
    WHERE penjualan_idpenjualan = p_idpenjualan;

    IF v_jml_item = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Tidak dapat mengonfirmasi nota yang masih kosong.';
    END IF;

    UPDATE penjualan SET status = 'S' WHERE idpenjualan = p_idpenjualan;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_setujui_harga` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_setujui_harga`(
    IN p_iddetail_penerimaan BIGINT,
    IN p_iduser_admin INT
)
BEGIN
    DECLARE v_status CHAR(1);
    DECLARE v_idbarang INT;
    DECLARE v_harga_baru INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    SELECT status_harga, barang_idbarang, harga_satuan_terima
    INTO v_status, v_idbarang, v_harga_baru
    FROM detail_penerimaan
    WHERE iddetail_penerimaan = p_iddetail_penerimaan;

    IF v_status IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Detail penerimaan tidak ditemukan.';
    END IF;

    IF v_status <> 'P' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Pengajuan harga ini sudah diproses atau tidak memerlukan persetujuan.';
    END IF;

    START TRANSACTION;

    UPDATE barang SET harga = v_harga_baru WHERE idbarang = v_idbarang;

    UPDATE detail_penerimaan
    SET status_harga = 'S',
        diproses_oleh = p_iduser_admin,
        diproses_at = NOW()
    WHERE iddetail_penerimaan = p_iddetail_penerimaan;

    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_setujui_retur` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_setujui_retur`(
    IN p_idretur INT,
    IN p_iduser_admin INT
)
BEGIN
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_status CHAR(1);
    DECLARE v_jml_item INT DEFAULT 0;
    DECLARE v_idbarang INT;
    DECLARE v_jumlah INT;
    DECLARE v_stok_sebelum INT DEFAULT 0;

    DECLARE cur_retur CURSOR FOR
        SELECT dpn.barang_idbarang, SUM(dr.jumlah)
        FROM detail_retur dr
        JOIN detail_penerimaan dpn ON dpn.iddetail_penerimaan = dr.iddetail_penerimaan
        WHERE dr.idretur = p_idretur
        GROUP BY dpn.barang_idbarang;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done = 1;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    SELECT status INTO v_status FROM retur WHERE idretur = p_idretur;

    IF v_status IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Dokumen retur tidak ditemukan.';
    END IF;

    IF v_status <> 'A' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Hanya pengajuan retur berstatus Diajukan yang dapat disetujui.';
    END IF;

    SELECT COUNT(*) INTO v_jml_item FROM detail_retur WHERE idretur = p_idretur;

    IF v_jml_item = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Tidak dapat menyetujui pengajuan retur yang masih kosong.';
    END IF;

    START TRANSACTION;

    SET v_done = 0;
    OPEN cur_retur;
    loop_retur: LOOP
        FETCH cur_retur INTO v_idbarang, v_jumlah;
        IF v_done = 1 THEN
            LEAVE loop_retur;
        END IF;

        SELECT COALESCE((
            SELECT stok
            FROM kartu_stok
            WHERE idbarang = v_idbarang
            ORDER BY idkartu_stok DESC
            LIMIT 1
        ), 0) INTO v_stok_sebelum;

        IF v_stok_sebelum < v_jumlah THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Stok barang saat ini tidak mencukupi untuk mengeksekusi retur.';
        END IF;

        INSERT INTO kartu_stok (jenis_transaksi, masuk, keluar, stok, idtransaksi, idbarang)
        VALUES ('R', 0, v_jumlah, v_stok_sebelum - v_jumlah, p_idretur, v_idbarang);
    END LOOP;
    CLOSE cur_retur;

    UPDATE retur
    SET status = 'S',
        diproses_oleh = p_iduser_admin,
        diproses_at = NOW()
    WHERE idretur = p_idretur;

    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_set_margin_aktif` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_set_margin_aktif`(
    IN p_persen DOUBLE,
    IN p_iduser INT
)
BEGIN
    START TRANSACTION;
    UPDATE margin_penjualan SET status = 0 WHERE status = 1;
    INSERT INTO margin_penjualan (persen, status, iduser) VALUES (p_persen, 1, p_iduser);
    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_tambah_detail_penerimaan` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_tambah_detail_penerimaan`(
    IN p_idpenerimaan INT,
    IN p_idbarang INT,
    IN p_jumlah_terima INT,
    IN p_harga_satuan_terima INT,
    IN p_catatan_harga VARCHAR(200),
    IN p_iduser_pengaju INT
)
BEGIN
    DECLARE v_idpengadaan INT;
    DECLARE v_status_pn CHAR(1);
    DECLARE v_jml_pesan INT DEFAULT 0;
    DECLARE v_jml_sudah_terima INT DEFAULT 0;
    DECLARE v_harga_pokok INT DEFAULT 0;
    DECLARE v_status_harga CHAR(1) DEFAULT 'N';
    DECLARE v_harga_lama INT DEFAULT NULL;
    DECLARE v_catatan VARCHAR(200) DEFAULT NULL;
    DECLARE v_diajukan_oleh INT DEFAULT NULL;
    DECLARE v_total_sisa INT DEFAULT 0;

    SELECT idpengadaan, status INTO v_idpengadaan, v_status_pn
    FROM penerimaan
    WHERE idpenerimaan = p_idpenerimaan;

    IF v_idpengadaan IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Dokumen penerimaan tidak ditemukan.';
    END IF;

    IF v_status_pn = 'B' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Dokumen penerimaan sudah dibatalkan.';
    END IF;

    SELECT COALESCE(SUM(jumlah), 0) INTO v_jml_pesan
    FROM detail_pengadaan
    WHERE idpengadaan = v_idpengadaan AND idbarang = p_idbarang;

    IF v_jml_pesan = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Barang tidak terdaftar pada pengadaan ini.';
    END IF;

    SELECT COALESCE(SUM(dpn.jumlah_terima), 0) INTO v_jml_sudah_terima
    FROM detail_penerimaan dpn
    JOIN penerimaan pn ON pn.idpenerimaan = dpn.idpenerimaan
    WHERE pn.idpengadaan = v_idpengadaan AND pn.status <> 'B'
      AND dpn.barang_idbarang = p_idbarang;

    IF p_jumlah_terima <= 0 OR p_jumlah_terima > (v_jml_pesan - v_jml_sudah_terima) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Jumlah terima melebihi sisa pesanan pengadaan.';
    END IF;

    IF p_harga_satuan_terima <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Harga satuan terima harus lebih dari 0.';
    END IF;

    SELECT harga INTO v_harga_pokok FROM barang WHERE idbarang = p_idbarang;

    IF p_harga_satuan_terima <> v_harga_pokok THEN
        SET v_status_harga = 'P';
        SET v_harga_lama = v_harga_pokok;
        SET v_catatan = NULLIF(TRIM(p_catatan_harga), '');
        SET v_diajukan_oleh = p_iduser_pengaju;
    END IF;

    INSERT INTO detail_penerimaan (
        idpenerimaan, barang_idbarang, jumlah_terima, harga_satuan_terima,
        harga_lama, status_harga, catatan_harga, diajukan_oleh, sub_total_terima
    ) VALUES (
        p_idpenerimaan, p_idbarang, p_jumlah_terima, p_harga_satuan_terima,
        v_harga_lama, v_status_harga, v_catatan, v_diajukan_oleh, (p_jumlah_terima * p_harga_satuan_terima)
    );

    SELECT COALESCE(SUM(s.Sisa), 0) INTO v_total_sisa
    FROM v_sisa_pengadaan s
    WHERE s.`ID Pengadaan` = v_idpengadaan;

    IF v_total_sisa = 0 THEN
        UPDATE pengadaan SET status = 'S' WHERE idpengadaan = v_idpengadaan;
        UPDATE penerimaan SET status = 'S' WHERE idpengadaan = v_idpengadaan AND status = 'P';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_tambah_detail_pengadaan` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_tambah_detail_pengadaan`(
    IN p_idpengadaan BIGINT,
    IN p_idbarang INT,
    IN p_harga_satuan INT,
    IN p_jumlah INT
)
BEGIN
    DECLARE v_status CHAR(1);
    DECLARE v_subtotal_item INT;
    DECLARE v_subtotal_header INT;
    DECLARE v_ppn INT;

    SELECT status INTO v_status FROM pengadaan WHERE idpengadaan = p_idpengadaan;

    IF v_status <> 'P' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Tidak dapat menambah barang karena pengadaan sudah selesai atau batal.';
    END IF;

    SET v_subtotal_item = p_harga_satuan * p_jumlah;

    INSERT INTO detail_pengadaan (harga_satuan, jumlah, sub_total, idbarang, idpengadaan)
    VALUES (p_harga_satuan, p_jumlah, v_subtotal_item, p_idbarang, p_idpengadaan);

    SELECT COALESCE(SUM(sub_total), 0) INTO v_subtotal_header
    FROM detail_pengadaan
    WHERE idpengadaan = p_idpengadaan;

    SET v_ppn = fn_ppn(v_subtotal_header);

    UPDATE pengadaan
    SET subtotal_nilai = v_subtotal_header,
        ppn = v_ppn,
        total_nilai = v_subtotal_header + v_ppn
    WHERE idpengadaan = p_idpengadaan;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_tambah_detail_penjualan` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_tambah_detail_penjualan`(
    IN p_idpenjualan INT,
    IN p_idbarang INT,
    IN p_jumlah INT
)
BEGIN
    DECLARE v_status CHAR(1);
    DECLARE v_stok INT;
    DECLARE v_harga_jual INT;
    DECLARE v_subtotal_item INT;
    DECLARE v_subtotal_header INT;
    DECLARE v_ppn INT;

    SELECT status INTO v_status FROM penjualan WHERE idpenjualan = p_idpenjualan;

    IF v_status IS NULL OR v_status <> 'P' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Nota penjualan sudah dikunci atau dibatalkan dan tidak dapat diubah.';
    END IF;

    SET v_stok = fn_stok_barang(p_idbarang);

    IF p_jumlah <= 0 OR p_jumlah > v_stok THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Stok barang tidak mencukupi untuk dijual.';
    END IF;

    SET v_harga_jual = fn_harga_jual(p_idbarang);
    SET v_subtotal_item = v_harga_jual * p_jumlah;

    INSERT INTO detail_penjualan (harga_satuan, jumlah, subtotal, penjualan_idpenjualan, idbarang)
    VALUES (v_harga_jual, p_jumlah, v_subtotal_item, p_idpenjualan, p_idbarang);

    SELECT COALESCE(SUM(subtotal), 0) INTO v_subtotal_header
    FROM detail_penjualan
    WHERE penjualan_idpenjualan = p_idpenjualan;

    SET v_ppn = fn_ppn(v_subtotal_header);

    UPDATE penjualan
    SET subtotal_nilai = v_subtotal_header,
        ppn = v_ppn,
        total_nilai = v_subtotal_header + v_ppn
    WHERE idpenjualan = p_idpenjualan;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_tambah_detail_retur` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_tambah_detail_retur`(
    IN p_idretur INT,
    IN p_iddetail_penerimaan BIGINT,
    IN p_jumlah INT,
    IN p_alasan VARCHAR(200)
)
BEGIN
    DECLARE v_status_rt CHAR(1);
    DECLARE v_idpn_retur INT;
    DECLARE v_idpn_detail INT;
    DECLARE v_idbarang INT;
    DECLARE v_sisa INT DEFAULT 0;
    DECLARE v_stok INT DEFAULT 0;

    SELECT status, idpenerimaan INTO v_status_rt, v_idpn_retur
    FROM retur
    WHERE idretur = p_idretur;

    IF v_status_rt IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Dokumen retur tidak ditemukan.';
    END IF;

    IF v_status_rt <> 'A' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Tidak dapat menambah item pada pengajuan retur yang sudah diproses Admin.';
    END IF;

    SELECT idpenerimaan, barang_idbarang INTO v_idpn_detail, v_idbarang
    FROM detail_penerimaan
    WHERE iddetail_penerimaan = p_iddetail_penerimaan;

    IF v_idpn_detail IS NULL OR v_idpn_detail <> v_idpn_retur THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Item penerimaan tidak sesuai dengan dokumen retur ini.';
    END IF;

    SET v_sisa = fn_sisa_retur(p_iddetail_penerimaan);
    IF p_jumlah <= 0 OR p_jumlah > v_sisa THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Jumlah retur melebihi sisa kuota barang yang dapat diretur.';
    END IF;

    SET v_stok = fn_stok_barang(v_idbarang);
    IF p_jumlah > v_stok THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Stok barang saat ini tidak mencukupi untuk pengajuan retur.';
    END IF;

    INSERT INTO detail_retur (jumlah, alasan, idretur, iddetail_penerimaan)
    VALUES (p_jumlah, p_alasan, p_idretur, p_iddetail_penerimaan);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_tolak_harga` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_tolak_harga`(
    IN p_iddetail_penerimaan BIGINT,
    IN p_iduser_admin INT,
    IN p_catatan_admin VARCHAR(200)
)
BEGIN
    DECLARE v_status CHAR(1);

    SELECT status_harga INTO v_status
    FROM detail_penerimaan
    WHERE iddetail_penerimaan = p_iddetail_penerimaan;

    IF v_status IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Detail penerimaan tidak ditemukan.';
    END IF;

    IF v_status <> 'P' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Pengajuan harga ini sudah diproses atau tidak memerlukan persetujuan.';
    END IF;

    -- Fakta harga_satuan_terima tetap tersimpan; barang.harga master tetap harga lama
    UPDATE detail_penerimaan
    SET status_harga = 'T',
        diproses_oleh = p_iduser_admin,
        diproses_at = NOW(),
        catatan_admin = NULLIF(TRIM(p_catatan_admin), '')
    WHERE iddetail_penerimaan = p_iddetail_penerimaan;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_tolak_retur` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_tolak_retur`(
    IN p_idretur INT,
    IN p_iduser_admin INT,
    IN p_catatan_admin VARCHAR(200)
)
BEGIN
    DECLARE v_status CHAR(1);

    SELECT status INTO v_status FROM retur WHERE idretur = p_idretur;

    IF v_status IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Dokumen retur tidak ditemukan.';
    END IF;

    IF v_status <> 'A' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Hanya pengajuan retur berstatus Diajukan yang dapat ditolak.';
    END IF;

    UPDATE retur
    SET status = 'T',
        diproses_oleh = p_iduser_admin,
        diproses_at = NOW(),
        catatan_admin = NULLIF(TRIM(p_catatan_admin), '')
    WHERE idretur = p_idretur;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_void_penjualan` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_void_penjualan`(
    IN p_idpenjualan INT
)
BEGIN
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_status CHAR(1);
    DECLARE v_idbarang INT;
    DECLARE v_jumlah INT;
    DECLARE v_stok_sebelum INT DEFAULT 0;

    DECLARE cur_item CURSOR FOR
        SELECT idbarang, SUM(jumlah)
        FROM detail_penjualan
        WHERE penjualan_idpenjualan = p_idpenjualan
        GROUP BY idbarang;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done = 1;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    SELECT status INTO v_status FROM penjualan WHERE idpenjualan = p_idpenjualan;

    IF v_status IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Nota penjualan tidak ditemukan.';
    END IF;

    IF v_status <> 'S' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Hanya nota berstatus Selesai yang dapat di-Void.';
    END IF;

    START TRANSACTION;

    UPDATE penjualan SET status = 'B' WHERE idpenjualan = p_idpenjualan;

    SET v_done = 0;
    OPEN cur_item;
    loop_item: LOOP
        FETCH cur_item INTO v_idbarang, v_jumlah;
        IF v_done = 1 THEN
            LEAVE loop_item;
        END IF;

        SELECT COALESCE((
            SELECT stok
            FROM kartu_stok
            WHERE idbarang = v_idbarang
            ORDER BY idkartu_stok DESC
            LIMIT 1
        ), 0) INTO v_stok_sebelum;

        INSERT INTO kartu_stok (jenis_transaksi, masuk, keluar, stok, idtransaksi, idbarang)
        VALUES ('B', v_jumlah, 0, v_stok_sebelum + v_jumlah, p_idpenjualan, v_idbarang);
    END LOOP;
    CLOSE cur_item;

    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Current Database: `db_toko`
--

USE `db_toko`;

--
-- Final view structure for view `v_barang`
--

/*!50001 DROP VIEW IF EXISTS `v_barang`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_barang` AS select `b`.`idbarang` AS `ID Barang`,`b`.`nama` AS `Nama Barang`,`b`.`jenis` AS `Jenis Barang`,`s`.`nama_satuan` AS `Satuan Barang`,`b`.`harga` AS `Harga Pokok`,case `b`.`status` when 1 then 'Aktif' else 'Nonaktif' end AS `Status Barang` from (`barang` `b` join `satuan` `s` on(`s`.`idsatuan` = `b`.`idsatuan`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_barang_kasir`
--

/*!50001 DROP VIEW IF EXISTS `v_barang_kasir`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_barang_kasir` AS select `b`.`idbarang` AS `ID Barang`,`b`.`nama` AS `Nama Barang`,`s`.`nama_satuan` AS `Satuan Barang`,`b`.`harga` AS `Harga Pokok`,`fn_harga_jual`(`b`.`idbarang`) AS `Harga Jual`,`fn_stok_barang`(`b`.`idbarang`) AS `Stok Tersedia` from (`barang` `b` join `satuan` `s` on(`s`.`idsatuan` = `b`.`idsatuan`)) where `b`.`status` = 1 and `fn_idmargin_aktif`() is not null */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_dashboard_ringkasan`
--

/*!50001 DROP VIEW IF EXISTS `v_dashboard_ringkasan`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_dashboard_ringkasan` AS select (select count(0) from `barang` where `barang`.`status` = 1) AS `total_barang_aktif`,(select count(0) from `barang` where `barang`.`status` = 1 and `fn_stok_barang`(`barang`.`idbarang`) < 10) AS `barang_stok_menipis`,(select count(0) from `pengadaan` where `pengadaan`.`status` = 'P') AS `pengadaan_proses`,(select coalesce(sum(`penjualan`.`total_nilai`),0) from `penjualan` where `penjualan`.`status` = 'S' and cast(`penjualan`.`created_at` as date) = curdate()) AS `omzet_hari_ini`,(select coalesce(sum(`penjualan`.`total_nilai`),0) from `penjualan` where `penjualan`.`status` = 'S') AS `total_omzet` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_detail_penerimaan`
--

/*!50001 DROP VIEW IF EXISTS `v_detail_penerimaan`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_detail_penerimaan` AS select `dpn`.`iddetail_penerimaan` AS `ID Detail Penerimaan`,`dpn`.`idpenerimaan` AS `ID Penerimaan`,`dpn`.`barang_idbarang` AS `ID Barang`,`b`.`nama` AS `Nama Barang`,`dpn`.`jumlah_terima` AS `Kuantitas Diterima`,`dpn`.`harga_satuan_terima` AS `Harga Satuan`,`dpn`.`harga_lama` AS `Harga Pokok Lama`,`dpn`.`status_harga` AS `kode_status_harga`,case `dpn`.`status_harga` when 'P' then 'Menunggu Approval' when 'S' then 'Disetujui' when 'T' then 'Ditolak' else 'Sesuai' end AS `Status Harga`,`dpn`.`catatan_harga` AS `Catatan Gudang`,`dpn`.`catatan_admin` AS `Catatan Admin`,`dpn`.`sub_total_terima` AS `Subtotal` from (`detail_penerimaan` `dpn` join `barang` `b` on(`b`.`idbarang` = `dpn`.`barang_idbarang`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_detail_pengadaan`
--

/*!50001 DROP VIEW IF EXISTS `v_detail_pengadaan`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_detail_pengadaan` AS select `dp`.`iddetail_pengadaan` AS `ID Detail Pengadaan`,`dp`.`idpengadaan` AS `ID Pengadaan`,`b`.`idbarang` AS `ID Barang`,`b`.`nama` AS `Nama Barang`,`s`.`nama_satuan` AS `Satuan Barang`,`dp`.`harga_satuan` AS `Harga Satuan`,`dp`.`jumlah` AS `Kuantitas`,`dp`.`sub_total` AS `Subtotal` from ((`detail_pengadaan` `dp` join `barang` `b` on(`b`.`idbarang` = `dp`.`idbarang`)) join `satuan` `s` on(`s`.`idsatuan` = `b`.`idsatuan`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_detail_penjualan`
--

/*!50001 DROP VIEW IF EXISTS `v_detail_penjualan`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_detail_penjualan` AS select `dpj`.`iddetail_penjualan` AS `ID Detail Penjualan`,`dpj`.`penjualan_idpenjualan` AS `ID Penjualan`,`b`.`idbarang` AS `ID Barang`,`b`.`nama` AS `Nama Barang`,`dpj`.`harga_satuan` AS `Harga Satuan`,`dpj`.`jumlah` AS `Kuantitas`,`dpj`.`subtotal` AS `Subtotal` from (`detail_penjualan` `dpj` join `barang` `b` on(`b`.`idbarang` = `dpj`.`idbarang`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_harga_jual`
--

/*!50001 DROP VIEW IF EXISTS `v_harga_jual`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_harga_jual` AS select `b`.`idbarang` AS `ID Barang`,`b`.`nama` AS `Nama Barang`,`s`.`nama_satuan` AS `Satuan Barang`,`fn_idmargin_aktif`() AS `ID Margin`,`fn_harga_jual`(`b`.`idbarang`) AS `Harga Jual` from (`barang` `b` join `satuan` `s` on(`s`.`idsatuan` = `b`.`idsatuan`)) where `b`.`status` = 1 and `fn_idmargin_aktif`() is not null */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_kartu_stok`
--

/*!50001 DROP VIEW IF EXISTS `v_kartu_stok`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_kartu_stok` AS select `k`.`idkartu_stok` AS `ID Kartu Stok`,`k`.`created_at` AS `Waktu Transaksi`,`b`.`idbarang` AS `ID Barang`,`b`.`nama` AS `Nama Barang`,case `k`.`jenis_transaksi` when 'M' then 'Masuk (Penerimaan)' when 'K' then 'Keluar (Penjualan)' when 'R' then 'Keluar (Retur Vendor)' when 'B' then 'Masuk (Batal Penjualan)' when 'X' then 'Keluar (Batal Penerimaan)' else `k`.`jenis_transaksi` end AS `Jenis Transaksi`,`k`.`idtransaksi` AS `ID Transaksi`,`k`.`masuk` AS `Masuk`,`k`.`keluar` AS `Keluar`,`k`.`stok` AS `Saldo Stok` from (`kartu_stok` `k` join `barang` `b` on(`b`.`idbarang` = `k`.`idbarang`)) order by `k`.`idkartu_stok` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_margin_penjualan`
--

/*!50001 DROP VIEW IF EXISTS `v_margin_penjualan`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_margin_penjualan` AS select `m`.`idmargin_penjualan` AS `ID Margin`,`m`.`persen` AS `Persentase Margin`,case `m`.`status` when 1 then 'Aktif' else 'Nonaktif' end AS `Status Margin`,`u`.`username` AS `Dibuat oleh`,`m`.`created_at` AS `Tanggal Dibuat`,`m`.`updated_at` AS `Terakhir Diubah` from (`margin_penjualan` `m` join `user` `u` on(`u`.`iduser` = `m`.`iduser`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_penerimaan`
--

/*!50001 DROP VIEW IF EXISTS `v_penerimaan`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_penerimaan` AS select `pn`.`idpenerimaan` AS `ID Penerimaan`,`pn`.`created_at` AS `Tanggal`,`pn`.`idpengadaan` AS `ID Pengadaan`,`v`.`nama_vendor` AS `Nama Vendor`,`u`.`username` AS `Dibuat oleh`,case `pn`.`status` when 'P' then 'Proses' when 'S' then 'Selesai' when 'B' then 'Batal' else `pn`.`status` end AS `Status` from (((`penerimaan` `pn` join `pengadaan` `p` on(`p`.`idpengadaan` = `pn`.`idpengadaan`)) join `vendor` `v` on(`v`.`idvendor` = `p`.`vendor_idvendor`)) join `user` `u` on(`u`.`iduser` = `pn`.`iduser`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_pengadaan`
--

/*!50001 DROP VIEW IF EXISTS `v_pengadaan`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_pengadaan` AS select `p`.`idpengadaan` AS `ID Pengadaan`,`p`.`timestamp` AS `Tanggal`,`v`.`nama_vendor` AS `Nama Vendor`,`u`.`username` AS `Dibuat oleh`,case `p`.`status` when 'P' then 'Proses' when 'S' then 'Selesai' when 'B' then 'Batal' else `p`.`status` end AS `Status`,`p`.`subtotal_nilai` AS `Subtotal`,`p`.`ppn` AS `PPN`,`p`.`total_nilai` AS `Total` from ((`pengadaan` `p` join `vendor` `v` on(`v`.`idvendor` = `p`.`vendor_idvendor`)) join `user` `u` on(`u`.`iduser` = `p`.`user_iduser`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_pengajuan_harga`
--

/*!50001 DROP VIEW IF EXISTS `v_pengajuan_harga`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_pengajuan_harga` AS select `dpn`.`iddetail_penerimaan` AS `ID Detail Penerimaan`,`dpn`.`idpenerimaan` AS `ID Penerimaan`,`pn`.`created_at` AS `Tanggal`,`v`.`nama_vendor` AS `Nama Vendor`,`u_gudang`.`username` AS `Diajukan oleh`,`b`.`idbarang` AS `ID Barang`,`b`.`nama` AS `Nama Barang`,`b`.`harga` AS `Harga Master Saat Ini`,`dpn`.`harga_lama` AS `Harga Lama Pengajuan`,`dpn`.`harga_satuan_terima` AS `Harga Terima Baru`,`dpn`.`harga_satuan_terima` - coalesce(`dpn`.`harga_lama`,`b`.`harga`) AS `Selisih`,`dpn`.`status_harga` AS `kode_status_harga`,case `dpn`.`status_harga` when 'P' then 'Menunggu Approval' when 'S' then 'Disetujui' when 'T' then 'Ditolak' else 'Sesuai' end AS `Status`,`dpn`.`catatan_harga` AS `Catatan Gudang`,`u_admin`.`username` AS `Diproses oleh`,`dpn`.`diproses_at` AS `Waktu Proses`,`dpn`.`catatan_admin` AS `Catatan Admin` from ((((((`detail_penerimaan` `dpn` join `penerimaan` `pn` on(`pn`.`idpenerimaan` = `dpn`.`idpenerimaan`)) join `pengadaan` `po` on(`po`.`idpengadaan` = `pn`.`idpengadaan`)) join `vendor` `v` on(`v`.`idvendor` = `po`.`vendor_idvendor`)) join `barang` `b` on(`b`.`idbarang` = `dpn`.`barang_idbarang`)) left join `user` `u_gudang` on(`u_gudang`.`iduser` = coalesce(`dpn`.`diajukan_oleh`,`pn`.`iduser`))) left join `user` `u_admin` on(`u_admin`.`iduser` = `dpn`.`diproses_oleh`)) where `dpn`.`status_harga` in ('P','S','T') */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_penjualan`
--

/*!50001 DROP VIEW IF EXISTS `v_penjualan`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_penjualan` AS select `pj`.`idpenjualan` AS `ID Penjualan`,`pj`.`created_at` AS `Tanggal`,`u`.`username` AS `Kasir`,`m`.`persen` AS `Persentase Margin`,case `pj`.`status` when 'P' then 'Proses' when 'S' then 'Selesai' when 'B' then 'Batal (Void)' else `pj`.`status` end AS `Status`,`pj`.`subtotal_nilai` AS `Subtotal`,`pj`.`ppn` AS `PPN`,`pj`.`total_nilai` AS `Total` from ((`penjualan` `pj` join `user` `u` on(`u`.`iduser` = `pj`.`iduser`)) join `margin_penjualan` `m` on(`m`.`idmargin_penjualan` = `pj`.`idmargin_penjualan`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_penjualan_harian`
--

/*!50001 DROP VIEW IF EXISTS `v_penjualan_harian`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_penjualan_harian` AS select cast(`penjualan`.`created_at` as date) AS `Tanggal`,count(0) AS `Jumlah Transaksi`,sum(`penjualan`.`total_nilai`) AS `Total Penjualan` from `penjualan` where `penjualan`.`status` = 'S' group by cast(`penjualan`.`created_at` as date) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_retur`
--

/*!50001 DROP VIEW IF EXISTS `v_retur`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_retur` AS select `r`.`idretur` AS `ID Retur`,`r`.`created_at` AS `Tanggal`,`r`.`idpenerimaan` AS `ID Penerimaan`,`v`.`nama_vendor` AS `Nama Vendor`,`u_pengaju`.`username` AS `Diajukan oleh`,`r`.`status` AS `kode_status`,case `r`.`status` when 'A' then 'Diajukan' when 'S' then 'Disetujui' when 'T' then 'Ditolak' else `r`.`status` end AS `Status`,(select count(0) from `detail_retur` `dr` where `dr`.`idretur` = `r`.`idretur`) AS `Jumlah Jenis Item`,(select coalesce(sum(`dr`.`jumlah`),0) from `detail_retur` `dr` where `dr`.`idretur` = `r`.`idretur`) AS `Total Unit`,`u_admin`.`username` AS `Diproses oleh`,`r`.`diproses_at` AS `Waktu Proses`,`r`.`catatan_admin` AS `Catatan Admin` from (((((`retur` `r` join `penerimaan` `pn` on(`pn`.`idpenerimaan` = `r`.`idpenerimaan`)) join `pengadaan` `po` on(`po`.`idpengadaan` = `pn`.`idpengadaan`)) join `vendor` `v` on(`v`.`idvendor` = `po`.`vendor_idvendor`)) join `user` `u_pengaju` on(`u_pengaju`.`iduser` = `r`.`iduser`)) left join `user` `u_admin` on(`u_admin`.`iduser` = `r`.`diproses_oleh`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_riwayat_retur`
--

/*!50001 DROP VIEW IF EXISTS `v_riwayat_retur`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_riwayat_retur` AS select `r`.`idretur` AS `ID Retur`,`r`.`created_at` AS `Tanggal`,`r`.`idpenerimaan` AS `ID Penerimaan`,`b`.`nama` AS `Nama Barang`,`dr`.`jumlah` AS `Kuantitas`,`dr`.`alasan` AS `Alasan`,`u`.`username` AS `Dibuat oleh`,`r`.`status` AS `kode_status`,case `r`.`status` when 'A' then 'Diajukan' when 'S' then 'Disetujui' when 'T' then 'Ditolak' else `r`.`status` end AS `Status` from ((((`detail_retur` `dr` join `retur` `r` on(`r`.`idretur` = `dr`.`idretur`)) join `detail_penerimaan` `dpn` on(`dpn`.`iddetail_penerimaan` = `dr`.`iddetail_penerimaan`)) join `barang` `b` on(`b`.`idbarang` = `dpn`.`barang_idbarang`)) join `user` `u` on(`u`.`iduser` = `r`.`iduser`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_satuan`
--

/*!50001 DROP VIEW IF EXISTS `v_satuan`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_satuan` AS select `satuan`.`idsatuan` AS `ID Satuan`,`satuan`.`nama_satuan` AS `Nama Satuan`,case `satuan`.`status` when 1 then 'Aktif' else 'Nonaktif' end AS `Status Satuan` from `satuan` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_satuan_aktif`
--

/*!50001 DROP VIEW IF EXISTS `v_satuan_aktif`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_satuan_aktif` AS select `satuan`.`idsatuan` AS `ID Satuan`,`satuan`.`nama_satuan` AS `Nama Satuan` from `satuan` where `satuan`.`status` = 1 */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_sisa_pengadaan`
--

/*!50001 DROP VIEW IF EXISTS `v_sisa_pengadaan`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_sisa_pengadaan` AS select `dp`.`idpengadaan` AS `ID Pengadaan`,`dp`.`idbarang` AS `ID Barang`,`b`.`nama` AS `Nama Barang`,sum(`dp`.`jumlah`) AS `Jumlah Dipesan`,`fn_jumlah_diterima`(`dp`.`idpengadaan`,`dp`.`idbarang`) AS `Jumlah Diterima`,`fn_sisa_pengadaan`(`dp`.`idpengadaan`,`dp`.`idbarang`) AS `Sisa` from (`detail_pengadaan` `dp` join `barang` `b` on(`b`.`idbarang` = `dp`.`idbarang`)) group by `dp`.`idpengadaan`,`dp`.`idbarang`,`b`.`nama` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_stok_barang`
--

/*!50001 DROP VIEW IF EXISTS `v_stok_barang`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_stok_barang` AS select `b`.`idbarang` AS `ID Barang`,`b`.`nama` AS `Nama Barang`,`s`.`nama_satuan` AS `Satuan Barang`,case `b`.`status` when 1 then 'Aktif' else 'Nonaktif' end AS `Status Barang`,`fn_stok_barang`(`b`.`idbarang`) AS `Stok` from (`barang` `b` join `satuan` `s` on(`s`.`idsatuan` = `b`.`idsatuan`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_user`
--

/*!50001 DROP VIEW IF EXISTS `v_user`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_user` AS select `u`.`iduser` AS `ID Pengguna`,`u`.`username` AS `Nama Pengguna`,`r`.`nama_role` AS `Peran` from (`user` `u` join `role` `r` on(`r`.`idrole` = `u`.`idrole`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_vendor`
--

/*!50001 DROP VIEW IF EXISTS `v_vendor`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_vendor` AS select `vendor`.`idvendor` AS `ID Vendor`,`vendor`.`nama_vendor` AS `Nama Vendor`,case `vendor`.`badan_hukum` when 'Y' then 'Berbadan Hukum' when 'N' then 'Perorangan' else `vendor`.`badan_hukum` end AS `Status Badan Hukum`,case `vendor`.`status` when '1' then 'Aktif' else 'Nonaktif' end AS `Status Vendor` from `vendor` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_vendor_aktif`
--

/*!50001 DROP VIEW IF EXISTS `v_vendor_aktif`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_vendor_aktif` AS select `vendor`.`idvendor` AS `ID Vendor`,`vendor`.`nama_vendor` AS `Nama Vendor`,case `vendor`.`badan_hukum` when 'Y' then 'Berbadan Hukum' when 'N' then 'Perorangan' else `vendor`.`badan_hukum` end AS `Status Badan Hukum` from `vendor` where `vendor`.`status` = '1' */;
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

-- Dump completed on 2026-12-18  9:56:25
