/*
Name : Adithya R
BA Batch : 10th July 2023
mail : adithyaramadoss@gmail.com
phno : 8056124917
*/
-- REFFERENCE
SELECT * FROM `employees`;
SELECT * FROM customers;
SELECT * FROM offices;
SELECT * FROM productlines;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM orderdetails;
SELECT * FROM payments;
SELECT * FROM products;
USE classicmodels;

-- Day 3
-- Task 1
SELECT customernumber, customername, state, creditlimit
FROM customers
WHERE state IS NOT NULL AND creditlimit BETWEEN 80000.00 AND 100000.00
ORDER BY creditlimit DESC;

-- Task 2
SELECT * FROM products;
SELECT DISTINCT productline
FROM products
WHERE productline LIKE "%cars";

-- Day 4
-- Task 1
SELECT orderNumber, status, IFNULL(comments, "_") AS comments
FROM orders
WHERE status LIKE "shipped";

-- Task 2
SELECT employeenumber, firstname, jobtitle,
  CASE
    WHEN jobtitle LIKE "president" THEN "P"
    WHEN jobtitle LIKE "s%" THEN "SM"
    WHEN jobtitle LIKE "sales rep" THEN "SR"
    WHEN jobtitle LIKE "%VP%" THEN "VP"
  END AS "jobtitle abbreviation"
FROM employees
ORDER BY jobtitle;

-- Day 5
-- Task 1
SELECT YEAR(paymentDate) AS `year`, MIN(amount)
FROM payments
GROUP BY YEAR
ORDER BY YEAR;

-- Task 2
SELECT
  YEAR,
  quarter,
  `unique customer`,
  totalorders
FROM (
  SELECT
    YEAR(orderDate) AS `year`,
    CONCAT("q-", QUARTER(orderDate)) AS `quarter`,
    COUNT(ordernumber) AS totalorders,
    COUNT(DISTINCT(customernumber)) AS `unique customer`
  FROM orders
  GROUP BY YEAR, `quarter`
) abc
ORDER BY YEAR, `quarter`;

-- Task 3
SELECT LEFT(MONTH, 3) AS month,
  CONCAT(LEFT(totalamount, 3), "k") AS `formatted amount`
FROM (
  SELECT
    MONTHNAME(paymentdate) AS month,
    SUM(amount) AS total,
    CASE
      WHEN MID(SUM(amount), 4, 3) > 500 THEN LEFT(SUM(amount), 3) + 1
      ELSE LEFT(SUM(amount), 3)
    END AS totalamount
  FROM payments
  GROUP BY month
  HAVING total BETWEEN 500000 AND 1000000
) asd
ORDER BY `formatted amount` DESC;

-- Day 6
-- Task 1
CREATE TABLE journey (
  Bus_ID INT NOT NULL,
  Bus_Name VARCHAR(20) NOT NULL,
  Source_station VARCHAR(10) NOT NULL,
  Destination VARCHAR(10) NOT NULL,
  Email VARCHAR(20) UNIQUE
);
DESC journey;

-- Task 2
CREATE TABLE vendor (
  Vendor_ID INT NOT NULL UNIQUE,
  Name VARCHAR(20) NOT NULL,
  Email VARCHAR(20) UNIQUE,
  Country VARCHAR(10) DEFAULT "N/A"
);
DESC vendor;

-- Task 3
CREATE TABLE movies (
  Movie_ID INT NOT NULL UNIQUE,
  Name VARCHAR(20) NOT NULL,
  Release_year VARCHAR(20) DEFAULT "-",
  Cast VARCHAR(20) NOT NULL,
  Gender VARCHAR(20) CHECK (Gender = "male" OR Gender = "female"),
  No_of_shows INT CHECK (No_of_shows > 0)
);
DESC movies;

-- Task 4 (a)
CREATE TABLE suppliers (
  supplier_id INT PRIMARY KEY AUTO_INCREMENT,
  supplier_name CHAR(10),
  location VARCHAR(20)
);
DESC suppliers;

-- Task 4 (b)
CREATE TABLE product (
  product_id INT PRIMARY KEY,
  product_name VARCHAR(20) NOT NULL UNIQUE,
  description VARCHAR(20),
  supplier_id INT,
  FOREIGN KEY product(supplier_id) REFERENCES suppliers(supplier_id)
);
DESC product;

-- Task 4 (c)
CREATE TABLE stock (
  id INT PRIMARY KEY,
  product_id INT,
  FOREIGN KEY stock(product_id) REFERENCES product(product_id),
  balance_stock INT
);
DESC stock;

-- Day 7
-- Task 1
SELECT a.employeeNumber, CONCAT(a.firstName, " ", a.lastName) AS `sales person`,
  COUNT(DISTINCT(b.customerNumber)) AS `unique customers`
FROM employees AS a
JOIN customers AS b ON a.employeenumber = b.salesRepEmployeeNumber
GROUP BY a.employeenumber
ORDER BY `unique customers` DESC;

-- Task 2
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM orderdetails;
SELECT * FROM customers;

SELECT
  a.customernumber,
  a.customername,
  c.productcode,
  d.productName,
  c.quantityOrdered AS `ordered qty`,
  d.quantityInStock AS `total inventory`,
  (d.quantityInStock - c.quantityOrdered) AS `Left qty`
FROM customers AS a
JOIN orders AS b ON a.customerNumber = b.customerNumber
JOIN orderdetails AS c ON b.orderNumber = c.orderNumber
JOIN products AS d ON c.productCode = d.productcode
ORDER BY customernumber, productcode;

-- Task 3
CREATE TABLE laptop (Num INT, laptop_name VARCHAR(20));
SELECT * FROM laptop;
INSERT INTO laptop VALUES ("dell"), ("dell"), ("dell"), ("hp"), ("hp"), ("hp");

CREATE TABLE colours (colour_name VARCHAR(20));
SELECT * FROM colours;
INSERT INTO colours VALUES ("white"), ("silver"), ("black"), ("silver"), ("white"), ("black");

SELECT DISTINCT laptop_name, colour_name
FROM laptop
CROSS JOIN colours
ORDER BY laptop_name;

-- Task 4
CREATE TABLE project (
  EmployeeID INT,
  FullName VARCHAR(20),
  Gender VARCHAR(10),
  ManagerID INT
);

INSERT INTO Project VALUES (1, 'Pranaya', 'Male', 3);
INSERT INTO Project VALUES (2, 'Priyanka', 'Female', 1);
INSERT INTO Project VALUES (3, 'Preety', 'Female', NULL);
INSERT INTO Project VALUES (4, 'Anurag', 'Male', 1);
INSERT INTO Project VALUES (5, 'Sambit', 'Male', 1);
INSERT INTO Project VALUES (6, 'Rajesh', 'Male', 3);
INSERT INTO Project VALUES (7, 'Hina', 'Female', 3);

SELECT * FROM project;

SELECT (mgr.FullName) AS `Manager Name`, (emp.FullName) AS `EMP Name`
FROM project AS emp
JOIN project AS mgr ON emp.ManagerID = mgr.EmployeeID;

-- Day 8
CREATE TABLE facility (
  Facility_ID INT,
  Name VARCHAR(100),
  State VARCHAR(100),
  Country VARCHAR(100)
);

SELECT * FROM facility;

ALTER TABLE facility ADD CONSTRAINT PRIMARY KEY (Facility_ID);
ALTER TABLE facility MODIFY Facility_ID INT AUTO_INCREMENT;
ALTER TABLE facility ADD city INT NOT NULL AFTER name;

DESC facility;

-- Day 9
DROP TABLE UNIVERSITY;

CREATE TABLE university (
  ID INT PRIMARY KEY,
  Name VARCHAR(100)
);

INSERT INTO University
VALUES (1, "       Pune          University     "), 
               (2, "  Mumbai          University     "),
              (3, "     Delhi   University     "),
              (4, "Madras University"),
              (5, "Nagpur University");
update university set name=("Pune University") where id=1;
update university set name=("Mumbai University") where id=2;
update university set name=("Delhi University") where id=3;
SELECT * FROM UNIVERSITY;

-- Day 10
CREATE VIEW `PRODUCT STATUS` AS
SELECT YEAR(orderDate) AS year,
  CONCAT(COUNT(productCode), " (", ROUND(COUNT(productCode) / (SELECT COUNT(productCode) FROM orderdetails) * 100), "%", ")") AS value
FROM orders
JOIN orderdetails ON orders.orderNumber = orderdetails.orderNumber
GROUP BY year
ORDER BY COUNT(productCode) DESC;

SELECT * FROM `PRODUCT STATUS`;

-- Day 11
-- Task 1
DELIMITER $$

CREATE PROCEDURE GetCustomerLevel(cc VARCHAR(20))
BEGIN
  SELECT
    CASE
      WHEN creditlimit > 100000 THEN "platinum"
      WHEN creditlimit BETWEEN 25000 AND 100000 THEN "gold"
      WHEN creditlimit < 25000 THEN "silver"
    END AS customerlevel
  FROM customers
  WHERE customernumber = cc;
END$$

DELIMITER ;

CALL GetCustomerLevel(119);

-- Task 2
DELIMITER $$

CREATE PROCEDURE `get_country_payments`(cc1 INT, cc2 VARCHAR(10))
BEGIN
  SELECT YEAR(a.paymentDate) AS year, b.country AS country,
    CASE
      WHEN LENGTH(ROUND(SUM(a.amount))) > 5 THEN REPLACE(ROUND(SUM(a.amount)), RIGHT(ROUND(SUM(a.amount)), 3), "K")
      ELSE ROUND(SUM(a.amount))
    END AS total
  FROM payments AS a
  JOIN customers AS b ON a.customerNumber = b.customerNumber
  WHERE country = cc2
  GROUP BY year, country
  HAVING year = cc1
  ORDER BY year;
END$$

DELIMITER ;

CALL `get_country_payments`(2003, "france");

-- Day 12
-- Task 1
SELECT
  year,
  month,
  PY AS total_orders,
  LAG(CONCAT(ROUND(((CY - PY) / PY) * 100), "%")) OVER (ORDER BY year) AS `% YOY change`
FROM (
  SELECT
    YEAR(orderDate) AS year,
    MONTHNAME(orderDate) AS month,
    MONTH(orderDate) AS mno,
    COUNT(orderNumber) AS PY,
    LEAD(COUNT(orderNumber)) OVER (ORDER BY YEAR(orderDate)) AS CY
  FROM orders
  GROUP BY year, month, mno
  ORDER BY year, mno
) asd;

-- Task 2
CREATE TABLE emp_udf (
  Emp_ID INT AUTO_INCREMENT PRIMARY KEY,
  Name VARCHAR(20),
  DOB DATE
);

INSERT INTO Emp_UDF(Name, DOB)
VALUES
  ("Piyush", "1990-03-30"),
  ("Aman", "1992-08-15"),
  ("Meena", "1998-07-28"),
  ("Ketan", "2000-11-21"),
  ("Sanjay", "1995-05-21");

DELIMITER $$

CREATE FUNCTION `CALCULATE_AGE`(DOB DATE)
RETURNS VARCHAR(100)
DETERMINISTIC
BEGIN
  DECLARE years INT;
  DECLARE months INT;
  DECLARE age VARCHAR(100);
  SET years = TIMESTAMPDIFF(YEAR, dob, CURDATE());
  SET months = TIMESTAMPDIFF(MONTH, dob, CURDATE()) % 12;
  SET age = CONCAT(years, ' years ', months, ' months');
  RETURN AGE;
END$$

DELIMITER ;

SELECT *, `CALCULATE_AGE`(DOB) AS AGE FROM emp_udf;

-- Day 13
-- Task 1
SELECT
  customernumber,
  customername
FROM customers
WHERE customernumber NOT IN (SELECT customernumber FROM orders);

-- Task 2
SELECT
  a.customernumber,
  a.customername,
  COUNT(b.orderNumber) AS `total orders`
FROM customers AS a
LEFT JOIN orders AS b ON a.customernumber = b.customernumber
GROUP BY a.customernumber, a.customername
UNION
SELECT
  a.customernumber,
  a.customername,
  COUNT(b.orderNumber) AS `total orders`
FROM customers AS a
RIGHT JOIN orders AS b ON a.customernumber = b.customernumber
GROUP BY a.customernumber, a.customername;

-- Task 3
SELECT
  ordernumber,
  MAX(quantityordered) AS `Quantity ordered`
FROM (
  SELECT
    ordernumber,
    quantityOrdered,
    DENSE_RANK() OVER (PARTITION BY ORDERNUMBER ORDER BY quantityOrdered DESC) AS NUM
  FROM ORDERDETAILS
) ABC
WHERE NUM = 2
GROUP BY ordernumber;

-- Task 4
SELECT
  MAX(ORDERS) AS `MAX TOTAL`,
  MIN(ORDERS) AS `MINI TOTAL`
FROM (
  SELECT
    ORDERNUMBER,
    COUNT(PRODUCTCODE) AS ORDERS
  FROM ORDERDETAILS
  GROUP BY ORDERNUMBER
) ABC;

-- Task 5
SELECT
  PRODUCTLINE,
  COUNT(productline) AS `total`
FROM products
WHERE buyprice > (SELECT AVG(buyprice) FROM products)
GROUP BY productline
ORDER BY TOTAL DESC;

-- Day 14
CREATE TABLE Emp_EH (
  EmpID INT PRIMARY KEY,
  EmpName VARCHAR(20),
  EmailAddress VARCHAR(100)
);

SELECT * FROM Emp_EH;

DELIMITER $$

CREATE PROCEDURE INSERT_EMP(id INT, NAME VARCHAR(30), MAIL VARCHAR(40))
BEGIN
  DECLARE exit handler FOR 1062
    SELECT "error occurred" AS message;
  BEGIN
    INSERT INTO Emp_EH VALUES(id, NAME, MAIL);
  END;
END$$

DELIMITER ;

CALL INSERT_EMP(1, "ashish", "ashish@gmail.com");
CALL INSERT_EMP(2, "mahe", "mahendra@gmail.com");
CALL INSERT_EMP(2, "rohit", "rohit@gmail.com");

-- Day 15
CREATE TABLE Emp_BIT (
  Name VARCHAR(20),
  Occupation VARCHAR(20),
  Working_date DATE,
  Working_hours INT
);

DELIMITER $$

CREATE TRIGGER `Working_hours` BEFORE INSERT ON Emp_BIT FOR EACH ROW
BEGIN
  IF NEW.Working_hours < 0 THEN
    SET NEW.Working_hours = ABS(NEW.Working_hours);
  END IF;
END$$

DELIMITER ;

INSERT INTO Emp_BIT VALUES
  ('Robin', 'Scientist', '2020-10-04', -12),
  ('Warner', 'Engineer', '2020-10-04', -10),
  ('Peter', 'Actor', '2020-10-04', 13),
  ('Marco', 'Doctor', '2020-10-04', 14),
  ('Brayden', 'Teacher', '2020-10-04', 12),
  ('Antonio', 'Business', '2020-10-04', 11);

SELECT * FROM emp_bit;

-- ok end --