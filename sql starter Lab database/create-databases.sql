DROP DATABASE IF EXISTS `sql_invoicing`;
CREATE DATABASE `sql_invoicing`; 
USE `sql_invoicing`;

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


DROP DATABASE IF EXISTS `sql_store`;
CREATE DATABASE `sql_store`;
USE `sql_store`;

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


DROP DATABASE IF EXISTS `sql_hr`;
CREATE DATABASE `sql_hr`;
USE `sql_hr`;


CREATE TABLE `offices` (
  `office_id` int(11) NOT NULL,
  `address` varchar(50) NOT NULL,
  `city` varchar(50) NOT NULL,
  `state` varchar(50) NOT NULL,
  PRIMARY KEY (`office_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
INSERT INTO `offices` VALUES (1, '125 Riverfront Ave', 'Columbus', 'OH');
INSERT INTO `offices` VALUES (2, '480 Madison Street', 'Buffalo', 'NY');
INSERT INTO `offices` VALUES (3, '901 Willow Park', 'Richmond', 'VA');
INSERT INTO `offices` VALUES (4, '77 Market Square', 'Cleveland', 'OH');
INSERT INTO `offices` VALUES (5, '18 Lake Shore Drive', 'Madison', 'WI');
INSERT INTO `offices` VALUES (6, '602 Aurora Lane', 'Denver', 'CO');
INSERT INTO `offices` VALUES (7, '341 Summit Court', 'Boise', 'ID');
INSERT INTO `offices` VALUES (8, '950 Lexington Blvd', 'Brooklyn', 'NY');
INSERT INTO `offices` VALUES (9, '73 Volunteer Way', 'Knoxville', 'TN');
INSERT INTO `offices` VALUES (10, '8 Magnolia Point', 'Savannah', 'GA');



CREATE TABLE `employees` (
  `employee_id` int(11) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `job_title` varchar(50) NOT NULL,
  `salary` int(11) NOT NULL,
  `reports_to` int(11) DEFAULT NULL,
  `office_id` int(11) NOT NULL,
  PRIMARY KEY (`employee_id`),
  KEY `fk_employees_offices_idx` (`office_id`),
  KEY `fk_employees_employees_idx` (`reports_to`),
  CONSTRAINT `fk_employees_managers` FOREIGN KEY (`reports_to`) REFERENCES `employees` (`employee_id`),
  CONSTRAINT `fk_employees_offices` FOREIGN KEY (`office_id`) REFERENCES `offices` (`office_id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
INSERT INTO `employees` VALUES (37270, 'Priya', 'Nand', 'Executive Coordinator', 70250, NULL, 10);
INSERT INTO `employees` VALUES (33391, 'Arjun', 'Sethi', 'Account Manager', 68100, 37270, 1);
INSERT INTO `employees` VALUES (37851, 'Liam', 'Parker', 'Data Analyst', 99500, 37270, 1);
INSERT INTO `employees` VALUES (40448, 'Emma', 'Reed', 'Research Scientist', 101200, 37270, 1);
INSERT INTO `employees` VALUES (56274, 'Olivia', 'Brooks', 'VP Growth', 126300, 37270, 1);
INSERT INTO `employees` VALUES (63196, 'Ethan', 'Cole', 'Training Lead', 58900, 37270, 2);
INSERT INTO `employees` VALUES (67009, 'Sophia', 'Mills', 'VP Product', 132450, 37270, 2);
INSERT INTO `employees` VALUES (67370, 'Mason', 'Gray', 'Case Manager', 84520, 37270, 2);
INSERT INTO `employees` VALUES (68249, 'Ava', 'Singh', 'Financial Consultant', 77440, 37270, 2);
INSERT INTO `employees` VALUES (72540, 'Noah', 'Bennett', 'Operations Assistant', 52180, 37270, 3);
INSERT INTO `employees` VALUES (72913, 'Isabella', 'Ward', 'Systems Analyst', 93870, 37270, 3);
INSERT INTO `employees` VALUES (75900, 'Lucas', 'Foster', 'IT Manager', 109600, 37270, 3);
INSERT INTO `employees` VALUES (76196, 'Mia', 'Hayes', 'Cost Analyst', 88340, 37270, 3);
INSERT INTO `employees` VALUES (80529, 'Elijah', 'Price', 'Sales Executive', 81620, 37270, 4);
INSERT INTO `employees` VALUES (80679, 'Charlotte', 'Long', 'Geologist', 73410, 37270, 4);
INSERT INTO `employees` VALUES (84791, 'Amelia', 'Scott', 'General Manager', 118900, 37270, 4);
INSERT INTO `employees` VALUES (95213, 'Benjamin', 'Cook', 'Pharmacist', 95830, 37270, 4);
INSERT INTO `employees` VALUES (96513, 'Harper', 'Bell', 'Quality Chemist', 69125, 37270, 5);
INSERT INTO `employees` VALUES (98374, 'Henry', 'Murphy', 'Senior Accountant', 87350, 37270, 5);
INSERT INTO `employees` VALUES (115357, 'Evelyn', 'Perry', 'Structural Engineer', 104500, 37270, 5);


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



