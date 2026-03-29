
DROP DATABASE IF EXISTS `store`;
CREATE DATABASE `store`;
USE `store`;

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


CREATE TABLE `shippers` (
  `shipper_id` smallint(6) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  PRIMARY KEY (`shipper_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
INSERT INTO `shippers` VALUES (1, 'BlueRoute Logistics');
INSERT INTO `shippers` VALUES (2, 'NorthPeak Shipping');
INSERT INTO `shippers` VALUES (3, 'SwiftBridge Couriers');
INSERT INTO `shippers` VALUES (4, 'Golden Harbor Freight');
INSERT INTO `shippers` VALUES (5, 'Everlane Express');


CREATE TABLE `customers` (
  `customer_id` int(11) NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `birth_date` date DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `address` varchar(50) NOT NULL,
  `city` varchar(50) NOT NULL,
  `state` char(2) NOT NULL,
  `points` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
INSERT INTO `customers` VALUES (1, 'Aarav', 'Shah', '1990-02-14', '617-555-1034', '142 Cedar Lane', 'Boston', 'MA', 1840);
INSERT INTO `customers` VALUES (2, 'Maya', 'Rao', '1988-11-22', '804-555-1188', '88 Lakeview Avenue', 'Richmond', 'VA', 920);
INSERT INTO `customers` VALUES (3, 'Noah', 'Patel', '1994-05-09', '719-555-1456', '410 Pine Street', 'Denver', 'CO', 3115);
INSERT INTO `customers` VALUES (4, 'Kiara', 'Mehta', '1979-03-30', '407-555-1672', '27 Orange Grove', 'Orlando', 'FL', 640);
INSERT INTO `customers` VALUES (5, 'Rohan', 'Desai', '1982-07-18', NULL, '905 River Walk', 'Dallas', 'TX', 4025);
INSERT INTO `customers` VALUES (6, 'Anika', 'Joshi', '1993-09-01', '312-555-1829', '63 Greenview Road', 'Chicago', 'IL', 2894);
INSERT INTO `customers` VALUES (7, 'Ishaan', 'Kapoor', '1968-12-11', '615-555-1907', '500 Music Row', 'Nashville', 'TN', 1735);
INSERT INTO `customers` VALUES (8, 'Sara', 'Kulkarni', '1996-04-28', '941-555-2045', '72 Palm Circle', 'Sarasota', 'FL', 365);
INSERT INTO `customers` VALUES (9, 'Dev', 'Malhotra', '1991-08-16', '559-555-2190', '318 Valley Drive', 'Fresno', 'CA', 1568);
INSERT INTO `customers` VALUES (10, 'Nina', 'Trivedi', '1971-01-05', '404-555-2234', '44 Peachtree Court', 'Atlanta', 'GA', 870);


CREATE TABLE `order_statuses` (
  `order_status_id` tinyint(4) NOT NULL,
  `name` varchar(50) NOT NULL,
  PRIMARY KEY (`order_status_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
INSERT INTO `order_statuses` VALUES (1, 'Pending Review');
INSERT INTO `order_statuses` VALUES (2, 'Packed');
INSERT INTO `order_statuses` VALUES (3, 'Completed');


CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL AUTO_INCREMENT,
  `customer_id` int(11) NOT NULL,
  `order_date` date NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT '1',
  `comments` varchar(2000) DEFAULT NULL,
  `shipped_date` date DEFAULT NULL,
  `shipper_id` smallint(6) DEFAULT NULL,
  PRIMARY KEY (`order_id`),
  KEY `fk_orders_customers_idx` (`customer_id`),
  KEY `fk_orders_shippers_idx` (`shipper_id`),
  KEY `fk_orders_order_statuses_idx` (`status`),
  CONSTRAINT `fk_orders_customers` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`) ON UPDATE CASCADE,
  CONSTRAINT `fk_orders_order_statuses` FOREIGN KEY (`status`) REFERENCES `order_statuses` (`order_status_id`) ON UPDATE CASCADE,
  CONSTRAINT `fk_orders_shippers` FOREIGN KEY (`shipper_id`) REFERENCES `shippers` (`shipper_id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
INSERT INTO `orders` VALUES (1, 6, '2021-02-10', 1, NULL, NULL, NULL);
INSERT INTO `orders` VALUES (2, 7, '2021-03-14', 2, NULL, '2021-03-15', 4);
INSERT INTO `orders` VALUES (3, 8, '2021-04-02', 1, NULL, NULL, NULL);
INSERT INTO `orders` VALUES (4, 2, '2021-04-18', 1, NULL, NULL, NULL);
INSERT INTO `orders` VALUES (5, 5, '2021-05-09', 2, 'Customer requested gift wrap.', '2021-05-10', 3);
INSERT INTO `orders` VALUES (6, 10, '2021-05-21', 1, 'Priority checkout for office supplies.', NULL, NULL);
INSERT INTO `orders` VALUES (7, 2, '2021-06-03', 2, NULL, '2021-06-04', 4);
INSERT INTO `orders` VALUES (8, 5, '2021-06-20', 1, 'Bundle discount applied at checkout.', NULL, NULL);
INSERT INTO `orders` VALUES (9, 10, '2021-07-11', 2, 'Deliver to reception desk.', '2021-07-12', 1);
INSERT INTO `orders` VALUES (10, 6, '2021-08-01', 2, NULL, '2021-08-02', 2);


CREATE TABLE `order_items` (
  `order_id` int(11) NOT NULL AUTO_INCREMENT,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `unit_price` decimal(4,2) NOT NULL,
  PRIMARY KEY (`order_id`,`product_id`),
  KEY `fk_order_items_products_idx` (`product_id`),
  CONSTRAINT `fk_order_items_orders` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON UPDATE CASCADE,
  CONSTRAINT `fk_order_items_products` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
INSERT INTO `order_items` VALUES (1, 4, 2, 31.5);
INSERT INTO `order_items` VALUES (2, 1, 1, 19.75);
INSERT INTO `order_items` VALUES (2, 4, 2, 32.1);
INSERT INTO `order_items` VALUES (2, 6, 3, 5.95);
INSERT INTO `order_items` VALUES (3, 3, 4, 28.2);
INSERT INTO `order_items` VALUES (4, 3, 2, 27.8);
INSERT INTO `order_items` VALUES (4, 10, 5, 7.9);
INSERT INTO `order_items` VALUES (5, 2, 1, 62.4);
INSERT INTO `order_items` VALUES (6, 1, 2, 18.95);
INSERT INTO `order_items` VALUES (6, 2, 1, 64.5);
INSERT INTO `order_items` VALUES (6, 3, 1, 27.75);
INSERT INTO `order_items` VALUES (6, 5, 1, 88.9);
INSERT INTO `order_items` VALUES (7, 3, 3, 26.99);
INSERT INTO `order_items` VALUES (8, 5, 1, 90.0);
INSERT INTO `order_items` VALUES (8, 8, 2, 13.85);
INSERT INTO `order_items` VALUES (9, 6, 6, 6.25);
INSERT INTO `order_items` VALUES (10, 1, 3, 18.2);
INSERT INTO `order_items` VALUES (10, 9, 2, 24.75);

CREATE TABLE `sql_store`.`order_item_notes` (
  `note_id` INT NOT NULL,
  `order_Id` INT NOT NULL,
  `product_id` INT NOT NULL,
  `note` VARCHAR(255) NOT NULL,
  PRIMARY KEY (`note_id`));

INSERT INTO `order_item_notes` (`note_id`, `order_Id`, `product_id`, `note`) VALUES (1, 1, 4, 'check stand height before packing');
INSERT INTO `order_item_notes` (`note_id`, `order_Id`, `product_id`, `note`) VALUES (2, 1, 4, 'include quick setup card');
