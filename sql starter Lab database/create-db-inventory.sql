DROP DATABASE IF EXISTS `sql_inventory`;
CREATE DATABASE `sql_inventory`;
USE `sql_inventory`;


CREATE TABLE `products` (
  `product_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `quantity_in_stock` int(11) NOT NULL,
  `unit_price` decimal(4,2) NOT NULL,
  PRIMARY KEY (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
INSERT INTO `products` VALUES (1, 'Wireless Mouse', 55, 18.99);
INSERT INTO `products` VALUES (2, 'Mechanical Keyboard', 32, 64.5);
INSERT INTO `products` VALUES (3, 'USB-C Hub', 41, 27.75);
INSERT INTO `products` VALUES (4, 'Laptop Stand', 24, 33.4);
INSERT INTO `products` VALUES (5, 'Noise Cancelling Headphones', 18, 89.95);
INSERT INTO `products` VALUES (6, 'Webcam Cover Pack', 73, 6.8);
INSERT INTO `products` VALUES (7, 'Portable SSD 500GB', 16, 72.3);
INSERT INTO `products` VALUES (8, 'Phone Tripod', 29, 14.6);
INSERT INTO `products` VALUES (9, 'LED Desk Lamp', 21, 25.15);
INSERT INTO `products` VALUES (10, 'Cable Organizer Kit', 67, 8.25);

