/*
SQLyog Community v13.3.0 (64 bit)
MySQL - 8.0.43 : Database - solicitudes
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`solicitudes` /*!40100 DEFAULT CHARACTER SET utf8mb3 */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `solicitudes`;

/*Table structure for table `estados` */

DROP TABLE IF EXISTS `estados`;

CREATE TABLE `estados` (
  `id_estado` int NOT NULL AUTO_INCREMENT,
  `nombre` enum('APROBADO','RECHAZADO','PRE_APROBADO','PE_REVISION') CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `descripcion` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_estado`),
  UNIQUE KEY `nombre_UNIQUE` (`nombre`),
  UNIQUE KEY `id_estado_UNIQUE` (`id_estado`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3;

/*Data for the table `estados` */

insert  into `estados`(`id_estado`,`nombre`,`descripcion`) values 
(1,'APROBADO','Estado cuando se acepta un credito'),
(2,'RECHAZADO','Estado cuando el credido no es admitido'),
(3,'PRE_APROBADO','Estado dado automaticamente por el sistema'),
(4,'PE_REVISION','Estado automatico al ingresar la solicitud');

/*Table structure for table `solicitud` */

DROP TABLE IF EXISTS `solicitud`;

CREATE TABLE `solicitud` (
  `id_solicitud` int NOT NULL AUTO_INCREMENT,
  `monto` decimal(10,0) NOT NULL,
  `plazo` int NOT NULL,
  `email` varchar(45) NOT NULL,
  `id_tipo_prestamo` int NOT NULL,
  `id_estado` int NOT NULL,
  PRIMARY KEY (`id_solicitud`,`id_tipo_prestamo`,`id_estado`),
  UNIQUE KEY `id_solicitud_UNIQUE` (`id_solicitud`),
  KEY `fk_solicitud_tipo_prestamo1_idx` (`id_tipo_prestamo`),
  KEY `fk_solicitud_estados1_idx` (`id_estado`),
  CONSTRAINT `fk_solicitud_estados1` FOREIGN KEY (`id_estado`) REFERENCES `estados` (`id_estado`),
  CONSTRAINT `fk_solicitud_tipo_prestamo1` FOREIGN KEY (`id_tipo_prestamo`) REFERENCES `tipo_prestamo` (`id_tipo_prestamo`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb3;

/*Data for the table `solicitud` */

insert  into `solicitud`(`id_solicitud`,`monto`,`plazo`,`email`,`id_tipo_prestamo`,`id_estado`) values 
(2,1000000,48,'jjgomeza22@gmail.com',1,1),
(3,1000000,48,'juan@mail.com',1,4),
(4,1000000,48,'juan@mail.com',1,4),
(5,1000000,48,'client@mail.com',1,2),
(6,1000000,48,'client@mail.com',2,3),
(7,1000000,48,'client@mail.com',2,3),
(8,1000000,48,'juan@mail.com',1,4),
(9,1000000,48,'client@mail.com',1,4),
(10,1000000,48,'juan@mail.com',1,4),
(11,1000000,48,'juan@mail.com',1,4),
(12,1000000,48,'juan@mail.com',1,4),
(13,1000000,48,'juan@mail.com',1,4),
(14,1000000,48,'juan@mail.com',1,4),
(15,1000000,48,'juan@mail.com',1,4),
(16,1000000,48,'juan@mail.com',1,4),
(17,1000000,48,'juan@mail.com',1,4),
(18,1000000,48,'juan@mail.com',1,4),
(19,1000000,48,'juan@mail.com',1,4),
(20,1000000,12,'juan@mail.com',1,4),
(21,500000,12,'juan@mail.com',1,4),
(22,500000,12,'juan@mail.com',1,4),
(23,500000,12,'juan@mail.com',1,4),
(24,500000,12,'juan@mail.com',1,4),
(25,500000,12,'juan@mail.com',1,4),
(26,500000,12,'juan@mail.com',1,4),
(27,500000,12,'juan@mail.com',1,4),
(28,500000,12,'client@mail.com',1,3),
(29,500000,12,'client@mail.com',1,4),
(30,500000,12,'client@mail.com',1,4),
(31,500000,12,'client@mail.com',1,4),
(32,500000,12,'client@mail.com',1,4),
(33,500000,12,'client@mail.com',1,4),
(34,500000,12,'client@mail.com',1,4);

/*Table structure for table `tipo_prestamo` */

DROP TABLE IF EXISTS `tipo_prestamo`;

CREATE TABLE `tipo_prestamo` (
  `id_tipo_prestamo` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(45) NOT NULL,
  `monto_minimo` decimal(10,0) NOT NULL,
  `monto_maximo` decimal(10,0) NOT NULL,
  `tasa_interes` decimal(10,8) NOT NULL,
  `validacion_automatica` tinyint NOT NULL,
  PRIMARY KEY (`id_tipo_prestamo`),
  UNIQUE KEY `id_tipo_prestamo_UNIQUE` (`id_tipo_prestamo`),
  UNIQUE KEY `nombre_UNIQUE` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3;

/*Data for the table `tipo_prestamo` */

insert  into `tipo_prestamo`(`id_tipo_prestamo`,`nombre`,`monto_minimo`,`monto_maximo`,`tasa_interes`,`validacion_automatica`) values 
(1,'Crédito de consumo',500000,10000000,0.01780000,0),
(2,'Crédito hipotecario',5000000,120000000,0.03000000,0);

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
