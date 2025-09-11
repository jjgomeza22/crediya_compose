/*
SQLyog Community v13.3.0 (64 bit)
MySQL - 8.0.43 : Database - autenticacion
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`autenticacion` /*!40100 DEFAULT CHARACTER SET utf8mb3 */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `autenticacion`;

/*Table structure for table `rol` */

DROP TABLE IF EXISTS `rol`;

CREATE TABLE `rol` (
  `id_rol` int NOT NULL AUTO_INCREMENT,
  `nombre` enum('ADMIN','ADVISOR','CLIENT') CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `descripcion` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_rol`),
  UNIQUE KEY `id_rol_UNIQUE` (`id_rol`),
  UNIQUE KEY `nombre_UNIQUE` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;

/*Data for the table `rol` */

insert  into `rol`(`id_rol`,`nombre`,`descripcion`) values 
(1,'ADMIN','Administrador con permisos de modificar y aprobar prestamos'),
(2,'ADVISOR','Persona revisa y aprueba prestamos para prestamos'),
(3,'CLIENT','Persona que envia solicitudes para prestamos');

/*Table structure for table `usuario` */

DROP TABLE IF EXISTS `usuario`;

CREATE TABLE `usuario` (
  `id_usuario` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(45) NOT NULL,
  `apellido` varchar(45) NOT NULL,
  `email` varchar(45) NOT NULL,
  `documento_identidad` varchar(45) NOT NULL,
  `telefono` varchar(45) NOT NULL,
  `salario_base` decimal(10,0) NOT NULL,
  `id_rol` int NOT NULL,
  `fecha_nacimiento` date NOT NULL,
  `direccion` varchar(100) NOT NULL,
  `contrasena` varchar(100) NOT NULL,
  PRIMARY KEY (`id_usuario`,`id_rol`),
  UNIQUE KEY `id_usuario_UNIQUE` (`id_usuario`),
  UNIQUE KEY `email_UNIQUE` (`email`),
  KEY `fk_usuario_rol_idx` (`id_rol`),
  CONSTRAINT `fk_usuario_rol` FOREIGN KEY (`id_rol`) REFERENCES `rol` (`id_rol`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb3;

/*Data for the table `usuario` */

insert  into `usuario`(`id_usuario`,`nombre`,`apellido`,`email`,`documento_identidad`,`telefono`,`salario_base`,`id_rol`,`fecha_nacimiento`,`direccion`,`contrasena`) values 
(24,'admin','gomez','admin@mail.com','123456','3165436876',0,1,'1999-05-22','Mercedes','$2a$10$ZsLC0s.81fSiLjwJPTn01Onz0.s01ZKq.P32dDQJM6YaMPacklbCu'),
(25,'advisor','gomez','advisor@mail.com','123456','3165436876',0,2,'1999-05-22','Mercedes','$2a$10$tI5mcEdjp7DK94dfunIceuIwV6m/v9ua4nexYDi08d0lMxjbfYUse'),
(26,'client','gomez','client@mail.com','123456','3165436876',8500000,3,'1999-05-22','Mercedes','$2a$10$kurJheQPpkb4BZkYYFfKkevHiFAPLLmnji5rxPMOzMG1XkAIM9gVS'),
(27,'juan','aguirre','juan@mail.com','123456','3165436876',8500000,3,'1999-05-22','Mercedes','$2a$10$kurJheQPpkb4BZkYYFfKkevHiFAPLLmnji5rxPMOzMG1XkAIM9gVS'),
(30,'juan','gomez','jjgomeza22@gmail.com','123456','3165436876',8500000,3,'1999-05-22','Mercedes','$2a$10$kurJheQPpkb4BZkYYFfKkevHiFAPLLmnji5rxPMOzMG1XkAIM9gVS');

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
