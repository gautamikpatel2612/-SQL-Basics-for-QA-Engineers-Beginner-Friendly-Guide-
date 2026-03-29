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



