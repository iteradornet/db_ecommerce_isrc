-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versión del servidor:         10.4.32-MariaDB - mariadb.org binary distribution
-- SO del servidor:              Win64
-- HeidiSQL Versión:             12.10.0.7000
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Volcando estructura de base de datos para my_database
CREATE DATABASE IF NOT EXISTS `my_database` /*!40100 DEFAULT CHARACTER SET armscii8 COLLATE armscii8_bin */;
USE `my_database`;

-- Volcando estructura para tabla my_database.administrador
CREATE TABLE IF NOT EXISTS `administrador` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `usuario` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `usuario` (`usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=armscii8 COLLATE=armscii8_bin;

-- Volcando datos para la tabla my_database.administrador: ~1 rows (aproximadamente)
DELETE FROM `administrador`;
INSERT INTO `administrador` (`id`, `usuario`, `password`, `createdAt`, `updatedAt`) VALUES
	(1, 'admin', '$2b$10$Y6LhyCFzaLmhA6khy86/5.CZRo5cRgIDhHc/Ube3gcpf.hxY.yh/m', '0000-00-00 00:00:00', '0000-00-00 00:00:00');

-- Volcando estructura para tabla my_database.carrito
CREATE TABLE IF NOT EXISTS `carrito` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_usuario` int(11) NOT NULL,
  `id_producto` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `id_usuario` (`id_usuario`),
  KEY `id_producto` (`id_producto`),
  CONSTRAINT `carrito_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `carrito_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=armscii8 COLLATE=armscii8_bin;

-- Volcando datos para la tabla my_database.carrito: ~0 rows (aproximadamente)
DELETE FROM `carrito`;

-- Volcando estructura para tabla my_database.categoria
CREATE TABLE IF NOT EXISTS `categoria` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(255) NOT NULL,
  `imagenUrl` text NOT NULL,
  `activa` tinyint(1) NOT NULL DEFAULT 1,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=armscii8 COLLATE=armscii8_bin;

-- Volcando datos para la tabla my_database.categoria: ~5 rows (aproximadamente)
DELETE FROM `categoria`;
INSERT INTO `categoria` (`id`, `nombre`, `imagenUrl`, `activa`, `createdAt`, `updatedAt`) VALUES
	(1, 'CUIDADO BEBE', '', 1, '2025-09-16 19:43:10', '2025-09-16 19:43:10'),
	(2, 'ADULTOS', '', 1, '2025-09-27 19:07:27', '2025-09-27 19:07:27'),
	(3, 'Pa?ALES', '', 0, '2025-09-27 19:21:46', '2025-09-29 13:31:08'),
	(4, 'PANALES', '', 1, '2025-09-27 19:22:39', '2025-09-27 19:22:39'),
	(5, 'HIGIENE', '', 1, '2025-09-27 19:22:47', '2025-09-27 19:22:47'),
	(6, 'ALIMENTACION', '', 1, '2025-09-27 19:26:09', '2025-09-27 19:26:09'),
	(7, 'LIMPIEZA', '', 1, '2025-09-30 19:50:01', '2025-09-30 19:50:01'),
	(8, 'modificado', 'sin imagen', 1, '2025-10-13 03:06:01', '2025-10-14 19:33:23');

-- Volcando estructura para tabla my_database.imagen_producto
CREATE TABLE IF NOT EXISTS `imagen_producto` (
  `id_imagen` int(11) NOT NULL AUTO_INCREMENT,
  `id_producto` int(11) NOT NULL,
  `url` varchar(500) NOT NULL,
  `es_principal` tinyint(1) NOT NULL DEFAULT 0,
  `orden` int(11) NOT NULL DEFAULT 0,
  `creado_en` datetime NOT NULL,
  PRIMARY KEY (`id_imagen`),
  KEY `id_producto` (`id_producto`),
  CONSTRAINT `imagen_producto_ibfk_1` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=armscii8 COLLATE=armscii8_bin;

-- Volcando datos para la tabla my_database.imagen_producto: ~2 rows (aproximadamente)
DELETE FROM `imagen_producto`;
INSERT INTO `imagen_producto` (`id_imagen`, `id_producto`, `url`, `es_principal`, `orden`, `creado_en`) VALUES
	(4, 46, 'https://tiendamundobebe.com/dev/images/productos/1760470266695-babysecG.jpg', 0, 0, '2025-10-14 19:31:07'),
	(5, 46, 'https://tiendamundobebe.com/dev/images/productos/1760470268021-babysecM.jpg', 0, 1, '2025-10-14 19:31:08'),
	(6, 46, 'https://tiendamundobebe.com/dev/images/productos/1760470269549-babysecXXG.webp', 1, 2, '2025-10-14 19:31:09');

-- Volcando estructura para tabla my_database.mensaje
CREATE TABLE IF NOT EXISTS `mensaje` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `texto` text NOT NULL,
  `productoId` int(11) NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=armscii8 COLLATE=armscii8_bin;

-- Volcando datos para la tabla my_database.mensaje: ~0 rows (aproximadamente)
DELETE FROM `mensaje`;

-- Volcando estructura para tabla my_database.pedido
CREATE TABLE IF NOT EXISTS `pedido` (
  `id_pedido` int(11) NOT NULL AUTO_INCREMENT,
  `id_usuario` int(11) NOT NULL,
  `numero_pedido` varchar(255) NOT NULL,
  `fecha_pedido` datetime NOT NULL,
  `estado` enum('pendiente','procesando','enviado','entregado','cancelado') NOT NULL DEFAULT 'pendiente',
  `total` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_pedido`),
  UNIQUE KEY `numero_pedido` (`numero_pedido`),
  KEY `id_usuario` (`id_usuario`),
  CONSTRAINT `pedido_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=armscii8 COLLATE=armscii8_bin;

-- Volcando datos para la tabla my_database.pedido: ~0 rows (aproximadamente)
DELETE FROM `pedido`;

-- Volcando estructura para tabla my_database.pedido_item
CREATE TABLE IF NOT EXISTS `pedido_item` (
  `id_pedido_item` int(11) NOT NULL AUTO_INCREMENT,
  `id_pedido` int(11) NOT NULL,
  `id_producto` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_pedido_item`),
  KEY `id_pedido` (`id_pedido`),
  KEY `id_producto` (`id_producto`),
  CONSTRAINT `pedido_item_ibfk_1` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `pedido_item_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=armscii8 COLLATE=armscii8_bin;

-- Volcando datos para la tabla my_database.pedido_item: ~0 rows (aproximadamente)
DELETE FROM `pedido_item`;

-- Volcando estructura para tabla my_database.producto
CREATE TABLE IF NOT EXISTS `producto` (
  `id_producto` int(11) NOT NULL AUTO_INCREMENT,
  `id_categoria` int(11) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `precio` decimal(10,2) NOT NULL,
  `stock` int(11) NOT NULL DEFAULT 0,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `fecha_creacion` datetime NOT NULL,
  `marca` varchar(255) DEFAULT NULL,
  `imagen_url` text DEFAULT NULL,
  PRIMARY KEY (`id_producto`),
  KEY `id_categoria` (`id_categoria`),
  CONSTRAINT `producto_ibfk_1` FOREIGN KEY (`id_categoria`) REFERENCES `categoria` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=armscii8 COLLATE=armscii8_bin;

-- Volcando datos para la tabla my_database.producto: ~38 rows (aproximadamente)
DELETE FROM `producto`;
INSERT INTO `producto` (`id_producto`, `id_categoria`, `nombre`, `descripcion`, `precio`, `stock`, `activo`, `fecha_creacion`, `marca`, `imagen_url`) VALUES
	(1, 1, 'toallitas Q SOF MANZA', '', 22.00, 6, 0, '2025-09-16 19:52:25', NULL, NULL),
	(6, 1, 'asdasdasd', 'asdasdasd', 22.00, 6, 0, '2025-09-27 09:06:57', 'asdasd', 'https://tiendamundobebe.com/dev/images/productos/1758964016792-logo.jpg'),
	(7, 4, 'BabySec G', '', 7800.00, 1, 1, '2025-09-27 18:58:59', 'BabySec', 'https://tiendamundobebe.com/dev/images/productos/1758999538749-babysecG.jpg'),
	(8, 4, 'BabySec M', '', 7800.00, 1, 0, '2025-09-27 18:59:26', 'BabySec', 'https://tiendamundobebe.com/dev/images/productos/1758999566119-babysecM.jpg'),
	(9, 4, 'BabySec XXG', '', 7800.00, 1, 1, '2025-09-27 18:59:50', 'BabySec', 'https://tiendamundobebe.com/dev/images/productos/1758999589857-babysecXXG.webp'),
	(10, 2, 'Comodin XG Anatomico', '', 8900.00, 5, 1, '2025-09-27 19:08:11', 'Comodin', 'https://tiendamundobebe.com/dev/images/productos/1759000091225-ComodinAnatSegundaEG.webp'),
	(11, 2, 'Comodin Clasico', '', 8900.00, 2, 1, '2025-09-27 19:08:51', 'Comodin', 'https://tiendamundobebe.com/dev/images/productos/1759000130815-ComodinClasico20ud.jpg'),
	(12, 2, 'Comodin G Anatomico', '', 8900.00, 2, 1, '2025-09-27 19:09:46', 'Comodin', 'https://tiendamundobebe.com/dev/images/productos/1759000186605-ComodinAnatSegundaG.webp'),
	(13, 2, 'Comodin Elastizado', '', 9100.00, 5, 1, '2025-09-27 19:10:28', 'Comodin', 'https://tiendamundobebe.com/dev/images/productos/1759000227825-ComodinElastizado.png'),
	(14, 4, 'Duffy G', '', 7000.00, 5, 1, '2025-09-27 19:11:02', 'Duffy', 'https://tiendamundobebe.com/dev/images/productos/1759000262434-DuffyG.webp'),
	(15, 2, 'Duffy M', '', 7000.00, 4, 1, '2025-09-27 19:11:35', 'Duffy', 'https://tiendamundobebe.com/dev/images/productos/1759000294831-DuffyM.webp'),
	(16, 4, 'Duffy XG', '', 7000.00, 5, 1, '2025-09-27 19:12:09', 'Dffy', 'https://tiendamundobebe.com/dev/images/productos/1759000329066-DuffyXG.webp'),
	(17, 4, 'Duffy XXG', '', 7000.00, 5, 1, '2025-09-27 19:12:36', 'Duffy', 'https://tiendamundobebe.com/dev/images/productos/1759000356438-DuffyXXG.webp'),
	(18, 4, 'Estrella G', '', 6900.00, 5, 1, '2025-09-27 19:13:12', 'Estrella', 'https://tiendamundobebe.com/dev/images/productos/1759000391806-EstrellaG.jpg'),
	(19, 4, 'Estrella M', '', 6900.00, 5, 1, '2025-09-27 19:13:41', 'Estrella', 'https://tiendamundobebe.com/dev/images/productos/1759000420747-EstrellaM.jpg'),
	(20, 4, 'Estrella XG', '', 6900.00, 5, 1, '2025-09-27 19:14:17', 'Estrella', 'https://tiendamundobebe.com/dev/images/productos/1759000457038-Estrellaxg36.webp'),
	(21, 4, 'Estrella XXG', '', 6900.00, 5, 1, '2025-09-27 19:14:44', 'Estrella', 'https://tiendamundobebe.com/dev/images/productos/1759000484481-EstrellaXXG.jpg'),
	(22, 4, 'Huggies Flexi G', '', 9400.00, 5, 1, '2025-09-27 19:15:22', 'Huggies', 'https://tiendamundobebe.com/dev/images/productos/1759000521704-HuggiesFlexiG.webp'),
	(23, 4, 'Huggies Flexi M', '', 9400.00, 5, 1, '2025-09-27 19:16:01', 'Huggies', 'https://tiendamundobebe.com/dev/images/productos/1759000561306-HuggiesFlexiM.jpg'),
	(24, 4, 'Huggies Flexi P', '', 9400.00, 5, 1, '2025-09-27 19:16:45', 'Huggies', 'https://tiendamundobebe.com/dev/images/productos/1759000604684-HuggiesFlexiP.jpg'),
	(25, 4, 'Huggies Flexi RN', '', 9400.00, 6, 1, '2025-09-27 19:17:08', 'Huggies', 'https://tiendamundobebe.com/dev/images/productos/1759000627901-HuggiesFlexiRN.png'),
	(26, 4, 'Huggies Flexi XG', '', 9400.00, 4, 1, '2025-09-27 19:17:39', 'Huggies', 'https://tiendamundobebe.com/dev/images/productos/1759000658987-HuggiesFlexiXG.webp'),
	(27, 4, 'Huggies Flexi XG', '', 9400.00, 7, 1, '2025-09-27 19:18:06', 'Huggies', 'https://tiendamundobebe.com/dev/images/productos/1759000686300-HuggiesFlexiXG.webp'),
	(28, 4, 'Huggies Flexi XXG', '', 9400.00, 9, 1, '2025-09-27 19:18:30', 'Huggies', 'https://tiendamundobebe.com/dev/images/productos/1759000709796-HuggiesFlexiXXG.webp'),
	(29, 4, 'Huggies G', '', 9200.00, 4, 1, '2025-09-27 19:18:53', 'Huggies', 'https://tiendamundobebe.com/dev/images/productos/1759000733534-huggiesG.webp'),
	(30, 5, 'Johnson Oil', '', 3400.00, 1, 1, '2025-09-27 19:25:16', 'Johnson', 'https://tiendamundobebe.com/dev/images/productos/1759001116326-johnsons_oil.webp'),
	(31, 5, 'Johnson Shampoo', '', 3400.00, 5, 1, '2025-09-27 19:25:49', 'Johnson', 'https://tiendamundobebe.com/dev/images/productos/1759001149263-johnsons_shampoo.jpg'),
	(32, 6, 'Mamadera Dr Brown', '', 16500.00, 4, 1, '2025-09-27 19:26:50', 'Dr Brown', 'https://tiendamundobebe.com/dev/images/productos/1759001209819-drbrowns.webp'),
	(33, 5, 'Javon Dove', '', 2100.00, 6, 1, '2025-09-27 19:27:17', 'Dove', 'https://tiendamundobebe.com/dev/images/productos/1759001236658-dove.jpg'),
	(34, 5, 'Javon Liquido Dove', '', 4600.00, 8, 1, '2025-09-27 19:27:53', 'Dove', 'https://tiendamundobebe.com/dev/images/productos/1759001273148-dove_jabon.webp'),
	(35, 5, 'Desinfectante Lysoform', '', 6100.00, 6, 1, '2025-09-27 19:28:30', 'Lysoform', 'https://tiendamundobebe.com/dev/images/productos/1759001310195-lysoform.webp'),
	(36, 5, 'Toallitas Lavanda Pumpers', '', 7600.00, 5, 1, '2025-09-27 19:29:51', 'Pumpers', 'https://tiendamundobebe.com/dev/images/productos/1759001390636-lavanda.jpg'),
	(37, 6, 'Mamadera Recien Nacido MAM', '', 12100.00, 5, 1, '2025-09-27 19:30:35', 'MAM', 'https://tiendamundobebe.com/dev/images/productos/1759001435588-mam.webp'),
	(38, 5, 'Crema Bebe Mustela', '', 3400.00, 8, 1, '2025-09-27 19:31:22', 'Mustela', 'https://tiendamundobebe.com/dev/images/productos/1759001482061-mustela.webp'),
	(39, 6, 'Leche bebe 1 NAN', '', 35000.00, 5, 1, '2025-09-27 19:31:57', 'NAN', 'https://tiendamundobebe.com/dev/images/productos/1759001517099-nan.png'),
	(40, 5, 'Toallitas Femeninas', '', 2900.00, 6, 1, '2025-09-27 19:32:28', 'Nosotras', 'https://tiendamundobebe.com/dev/images/productos/1759001548209-nosotras.jpg'),
	(41, 6, 'Leche bebe', '', 28000.00, 3, 1, '2025-09-27 19:32:56', 'Similac', 'https://tiendamundobebe.com/dev/images/productos/1759001575893-similac.jpg'),
	(42, 5, 'Tena Lady', '', 9800.00, 2, 1, '2025-09-27 19:33:18', 'Lady', 'https://tiendamundobebe.com/dev/images/productos/1759001598132-tena_lady.jpg'),
	(43, 2, 'Plenitud', '', 7800.00, 2, 1, '2025-09-27 19:33:46', 'Plenitud', 'https://tiendamundobebe.com/dev/images/productos/1759001626136-plenitud.webp'),
	(44, 6, 'PURE DE MANZANA', '', 1500.00, 2, 1, '2025-09-30 19:54:44', 'GERBER', 'https://tiendamundobebe.com/dev/images/productos/1759262083692-gerber.webp'),
	(45, 2, 'Prueba', 'asdasdasd', 22.00, 6, 0, '2025-10-13 06:22:15', 'asdasd', NULL),
	(46, 4, 'babysec pack', 'Su cubierta interna absorbente permite una r?pida absorci?n y retenci?n de l?quidos.\nSuave cubierta que acaricia y protege, otorgando mayor comodidad y cuidado a la piel de tu beb?.\nCon corte para el ombligo, evita el contacto del pa?al con el ?rea umbilical. \nCon indicador de humedad que cambia de color para mostrar cuando el pa?al est? mojado.', 2000.00, 2, 1, '2025-10-14 19:31:05', 'BabySec', NULL);

-- Volcando estructura para tabla my_database.usuario
CREATE TABLE IF NOT EXISTS `usuario` (
  `id_usuario` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(255) NOT NULL,
  `apellido` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `telefono` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `fecha_registro` datetime NOT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `tipo_usuario` enum('cliente','admin') NOT NULL DEFAULT 'cliente',
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=armscii8 COLLATE=armscii8_bin;

-- Volcando datos para la tabla my_database.usuario: ~5 rows (aproximadamente)
DELETE FROM `usuario`;
INSERT INTO `usuario` (`id_usuario`, `nombre`, `apellido`, `email`, `telefono`, `password`, `fecha_registro`, `activo`, `tipo_usuario`) VALUES
	(1, 'Diego Alberto', 'Videla', 'dvidela@redsos.com.ar', '03517506297', '12313123', '2025-09-16 19:54:37', 0, 'cliente'),
	(2, 'Usuario de prueba', 'sin dato', 'prueba@prueba.com', '13123', '123', '2025-09-27 19:35:13', 0, 'cliente'),
	(3, 'Diego', 'Videla', 'diego@hotmail.com', '35123333333', '$2b$10$L/OpcK0UB0ZeYhBxPYFAcOqPG8qJz88tMPBBk2GUZ7ArLb7oV0ifW', '2025-09-29 13:21:48', 1, 'cliente'),
	(4, 'Nadia', 'Achiarri', 'nachiarr@gmail.com', '351222222', '$2b$2b$10$L/OpcK0UB0ZeYhBxPYFAcOqPG8qJz88tMPBBk2GUZ7ArLb7oV0ifW', '2025-09-29 13:37:38', 1, 'cliente'),
	(5, 'diego videla', '', 'scrollcomputacioncba@gmail.com', NULL, '$2b$10$QmJhisxa1t2Wb4Zc.C9dW.7WrC4EOWrE1feSpWYKvO0wMYPOGUFf2', '2025-09-30 07:23:11', 1, 'cliente'),
	(8, 'Diego', 'Videla', 'diego@mail.com', '1111111111', '$2b$10$Qr.BF0g9aodW2.nSP3hq.OEZh5fMp4j5KHYUX1b1JWnZQZTp37GUq', '2025-10-01 23:25:14', 0, 'cliente');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
