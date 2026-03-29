DROP DATABASE IF EXISTS `invoicing`;
CREATE DATABASE `invoicing`; 
USE `invoicing`;

SET NAMES utf8 ;
SET character_set_client = utf8mb4 ;

CREATE TABLE `payment_methods` (
  `payment_method_id` tinyint(4) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  PRIMARY KEY (`payment_method_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
INSERT INTO `payment_methods` VALUES (1, 'Card');
INSERT INTO `payment_methods` VALUES (2, 'Cash');
INSERT INTO `payment_methods` VALUES (3, 'UPI');
INSERT INTO `payment_methods` VALUES (4, 'Bank Transfer');

CREATE TABLE `clients` (
  `client_id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `address` varchar(50) NOT NULL,
  `city` varchar(50) NOT NULL,
  `state` char(2) NOT NULL,
  `phone` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`client_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
INSERT INTO `clients` VALUES (1, 'NovaSpark', '145 Elm Street', 'Albany', 'NY', '518-555-1100');
INSERT INTO `clients` VALUES (2, 'PixelNest', '77 Harbor Avenue', 'Charleston', 'SC', '843-555-1122');
INSERT INTO `clients` VALUES (3, 'BrightPath', '920 Market Road', 'San Jose', 'CA', '408-555-1189');
INSERT INTO `clients` VALUES (4, 'ClearLeaf', '12 Sunset Drive', 'Austin', 'TX', '512-555-1212');
INSERT INTO `clients` VALUES (5, 'OrbitWave', '430 Rose Lane', 'Seattle', 'WA', '206-555-1344');

CREATE TABLE `invoices` (
  `invoice_id` int(11) NOT NULL,
  `number` varchar(50) NOT NULL,
  `client_id` int(11) NOT NULL,
  `invoice_total` decimal(9,2) NOT NULL,
  `payment_total` decimal(9,2) NOT NULL DEFAULT '0.00',
  `invoice_date` date NOT NULL,
  `due_date` date NOT NULL,
  `payment_date` date DEFAULT NULL,
  PRIMARY KEY (`invoice_id`),
  KEY `FK_client_id` (`client_id`),
  CONSTRAINT `FK_client_id` FOREIGN KEY (`client_id`) REFERENCES `clients` (`client_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
INSERT INTO `invoices` VALUES (1, 'NV-1001', 2, 210.45, 0.0, '2021-01-12', '2021-02-01', NULL);
INSERT INTO `invoices` VALUES (2, 'NV-1002', 5, 185.9, 25.9, '2021-01-18', '2021-02-07', '2021-01-28');
INSERT INTO `invoices` VALUES (3, 'NV-1003', 5, 320.1, 0.0, '2021-02-02', '2021-02-22', NULL);
INSERT INTO `invoices` VALUES (4, 'NV-1004', 3, 149.75, 0.0, '2021-02-15', '2021-03-07', NULL);
INSERT INTO `invoices` VALUES (5, 'NV-1005', 5, 275.0, 0.0, '2021-03-01', '2021-03-21', NULL);
INSERT INTO `invoices` VALUES (6, 'NV-1006', 1, 198.6, 90.0, '2021-03-08', '2021-03-28', '2021-03-15');
INSERT INTO `invoices` VALUES (7, 'NV-1007', 3, 164.2, 0.0, '2021-03-26', '2021-04-15', NULL);
INSERT INTO `invoices` VALUES (8, 'NV-1008', 1, 410.55, 0.0, '2021-04-04', '2021-04-24', NULL);
INSERT INTO `invoices` VALUES (9, 'NV-1009', 5, 288.8, 0.0, '2021-04-11', '2021-05-01', NULL);
INSERT INTO `invoices` VALUES (10, 'NV-1010', 1, 132.4, 0.0, '2021-04-29', '2021-05-19', NULL);
INSERT INTO `invoices` VALUES (11, 'NV-1011', 3, 95.25, 15.25, '2021-05-08', '2021-05-28', '2021-05-18');
INSERT INTO `invoices` VALUES (13, 'NV-1013', 5, 221.7, 121.7, '2021-05-19', '2021-06-08', '2021-05-30');
INSERT INTO `invoices` VALUES (15, 'NV-1015', 3, 307.35, 100.0, '2021-06-02', '2021-06-22', '2021-06-10');
INSERT INTO `invoices` VALUES (16, 'NV-1016', 1, 176.8, 0.0, '2021-06-15', '2021-07-05', NULL);
INSERT INTO `invoices` VALUES (17, 'NV-1017', 3, 142.95, 42.95, '2021-07-03', '2021-07-23', '2021-07-09');
INSERT INTO `invoices` VALUES (18, 'NV-1018', 5, 264.5, 74.5, '2021-07-14', '2021-08-03', '2021-07-22');
INSERT INTO `invoices` VALUES (19, 'NV-1019', 1, 118.3, 0.0, '2021-08-01', '2021-08-21', NULL);

CREATE TABLE `payments` (
  `payment_id` int(11) NOT NULL AUTO_INCREMENT,
  `client_id` int(11) NOT NULL,
  `invoice_id` int(11) NOT NULL,
  `date` date NOT NULL,
  `amount` decimal(9,2) NOT NULL,
  `payment_method` tinyint(4) NOT NULL,
  PRIMARY KEY (`payment_id`),
  KEY `fk_client_id_idx` (`client_id`),
  KEY `fk_invoice_id_idx` (`invoice_id`),
  KEY `fk_payment_payment_method_idx` (`payment_method`),
  CONSTRAINT `fk_payment_client` FOREIGN KEY (`client_id`) REFERENCES `clients` (`client_id`) ON UPDATE CASCADE,
  CONSTRAINT `fk_payment_invoice` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`invoice_id`) ON UPDATE CASCADE,
  CONSTRAINT `fk_payment_payment_method` FOREIGN KEY (`payment_method`) REFERENCES `payment_methods` (`payment_method_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
INSERT INTO `payments` VALUES (1, 5, 2, '2021-01-28', 25.9, 1);
INSERT INTO `payments` VALUES (2, 1, 6, '2021-03-15', 90.0, 1);
INSERT INTO `payments` VALUES (3, 3, 11, '2021-05-18', 15.25, 3);
INSERT INTO `payments` VALUES (4, 5, 13, '2021-05-30', 121.7, 1);
INSERT INTO `payments` VALUES (5, 3, 15, '2021-06-10', 100.0, 4);
INSERT INTO `payments` VALUES (6, 3, 17, '2021-07-09', 42.95, 1);
INSERT INTO `payments` VALUES (7, 5, 18, '2021-07-22', 54.5, 1);
INSERT INTO `payments` VALUES (8, 5, 18, '2021-07-22', 20.0, 2);
