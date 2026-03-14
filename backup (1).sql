-- MySQL dump 10.13  Distrib 8.0.40, for Win64 (x86_64)
--
-- Host: localhost    Database: examepizzas
-- ------------------------------------------------------
-- Server version	8.0.40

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
-- Table structure for table `detalle_pedido`
--

DROP TABLE IF EXISTS `detalle_pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_pedido` (
  `id` int NOT NULL AUTO_INCREMENT,
  `pedido_id` int DEFAULT NULL,
  `tamano` varchar(50) DEFAULT NULL,
  `ingredientes` varchar(200) DEFAULT NULL,
  `cantidad` int DEFAULT NULL,
  `subtotal` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pedido_id` (`pedido_id`),
  CONSTRAINT `detalle_pedido_ibfk_1` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_pedido`
--

LOCK TABLES `detalle_pedido` WRITE;
/*!40000 ALTER TABLE `detalle_pedido` DISABLE KEYS */;
INSERT INTO `detalle_pedido` VALUES (1,1,'Grande','Pepperoni',2,200.00),(2,1,'Mediana','Hawaiana',1,150.00),(3,2,'Mediana','Atún',2,200.00),(7,6,'Chica','Hawaiana',1,50.00),(8,6,'Grande','Hawaiana, Peperoni, Champiñones',3,450.00),(9,7,'Grande','Hawaiana, Peperoni, Champiñones',1,150.00),(10,8,'Chica','Hawaiana',1,50.00),(11,9,'Mediana','Peperoni',1,90.00),(12,101,'Grande','Peperoni, Champiñones',1,140.00),(13,101,'Chica','Hawaiana',1,40.00),(14,102,'Mediana','Peperoni',1,90.00),(15,103,'Grande','Peperoni, Champiñones, Hawaiana',1,210.00),(16,104,'Mediana','Hawaiana',1,120.00),(17,105,'Grande','Peperoni',1,130.00),(18,105,'Chica','Champiñones',1,30.00),(19,106,'Grande','Peperoni, Champiñones',1,200.00),(20,107,'Mediana','Peperoni',1,90.00),(21,107,'Chica','Hawaiana',1,60.00),(22,108,'Grande','Hawaiana, Champiñones',1,220.00),(23,109,'Mediana','Champiñones',1,100.00),(24,110,'Grande','Peperoni',1,190.00),(25,111,'Grande','Hawaiana',1,130.00);
/*!40000 ALTER TABLE `detalle_pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedidos`
--

DROP TABLE IF EXISTS `pedidos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedidos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre_cliente` varchar(100) NOT NULL,
  `direccion` varchar(200) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `fecha` datetime DEFAULT CURRENT_TIMESTAMP,
  `total` decimal(10,2) DEFAULT '0.00',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=112 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedidos`
--

LOCK TABLES `pedidos` WRITE;
/*!40000 ALTER TABLE `pedidos` DISABLE KEYS */;
INSERT INTO `pedidos` VALUES (1,'Melannie Rivera','Parques de San Juan 123','4771234567','2026-03-11 18:30:06',350.00),(2,'Jaime Rivera','Siglo XVI','4776296980','2026-03-13 14:45:09',200.00),(6,'Jesus Romo','Parque yosemite #122','4776893978','2026-03-14 01:27:31',500.00),(7,'Cardiel','UTL Edificio D','4773894523','2026-03-14 01:57:44',150.00),(8,'Ricardo','UTL','4772347899','2026-03-14 02:02:18',50.00),(9,'Daniel','10 mayo','4773894523','2026-03-14 02:19:15',90.00),(101,'Carlos Ramirez','Av Central 123','4771112233','2022-03-15 00:00:00',180.00),(102,'Ana Lopez','Col Jardines 45','4772223344','2022-07-10 00:00:00',90.00),(103,'Luis Torres','Blvd Delta 200','4773334455','2023-01-20 00:00:00',210.00),(104,'Maria Gonzalez','Centro 55','4774445566','2023-05-18 00:00:00',120.00),(105,'Pedro Hernandez','San Juan 90','4775556677','2024-02-12 00:00:00',160.00),(106,'Laura Martinez','La Martinica 33','4776667788','2024-09-05 00:00:00',200.00),(107,'Jorge Diaz','Obregon 77','4777778899','2025-01-11 00:00:00',150.00),(108,'Fernanda Ruiz','Los Olivos 19','4778889900','2025-06-25 00:00:00',220.00),(109,'Ricardo Flores','Delta 300','4779990011','2025-10-14 00:00:00',100.00),(110,'Sofia Cruz','San Pedro 67','4770001122','2021-12-08 00:00:00',190.00),(111,'Elena','Siglo XXI','4776296980','2026-03-14 02:30:27',130.00);
/*!40000 ALTER TABLE `pedidos` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-14  2:40:57
