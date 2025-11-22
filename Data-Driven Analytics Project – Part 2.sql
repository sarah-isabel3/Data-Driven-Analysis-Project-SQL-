-- Data-Driven Analytics Project - Part 2

USE `modelcarsdb`;

-- Task 1: Task 1: Employee Data Analysis
-- Task 1.1

SELECT COUNT(employeeNumber) AS total_number_of_employees
FROM employees;

-- Task 1.2

SELECT * FROM employees;

-- Task 1.3

SELECT jobTitle, COUNT(employeeNumber) AS number_of_employees
FROM employees
GROUP BY jobTitle
ORDER BY number_of_employees DESC;

-- Task 1.4

SELECT employeeNumber, firstName, lastName, jobTitle, officeCode
FROM employees
WHERE reportsTo IS NULL;

-- Task 1.5

SELECT c.salesRepEmployeeNumber, CONCAT(e.firstName, ' ', e.lastName) AS sales_representative_name,
ROUND(SUM(od.quantityOrdered * od.priceEach), 2) AS total_sales
FROM employees e
JOIN customers c ON e.employeeNumber = c.salesRepEmployeeNumber
JOIN orders oe ON c.customerNumber = oe.customerNumber
JOIN orderdetails od ON oe.orderNumber = od.orderNumber
GROUP BY c.salesRepEmployeeNumber, sales_representative_name
ORDER BY total_sales DESC;

-- Task 1.6

SELECT c.salesRepEmployeeNumber, CONCAT(e.firstName, ' ', e.lastName) AS sales_representative_name,
ROUND(SUM(od.quantityOrdered * od.priceEach), 2) AS total_sales
FROM employees e
JOIN customers c ON e.employeeNumber = c.salesRepEmployeeNumber
JOIN orders oe ON c.customerNumber = oe.customerNumber
JOIN orderdetails od ON oe.orderNumber = od.orderNumber
GROUP BY c.salesRepEmployeeNumber, sales_representative_name
ORDER BY total_sales DESC
LIMIT 1;

-- Task 1.7

WITH employee_sales AS (SELECT e.employeeNumber, CONCAT(e.firstName, ' ', e.lastName) AS employee_name,
e.officeCode, ROUND(SUM(od.quantityOrdered * od.priceEach), 2) AS total_sales
FROM employees e
JOIN customers c ON e.employeeNumber = c.salesRepEmployeeNumber
JOIN orders oe ON c.customerNumber = oe.customerNumber
JOIN orderdetails od ON oe.orderNumber = od.orderNumber
GROUP BY e.employeeNumber, e.firstName, e.lastName, officeCode
),

office_avg_sales AS (SELECT officeCode, ROUND(AVG(total_sales), 2) AS avg_sales
FROM employee_sales
GROUP BY officeCode)

SELECT es.employee_name, es.officeCode, es.total_sales, oas.avg_sales
FROM employee_sales es
JOIN office_avg_sales oas ON es.officeCode = oas.officeCode
WHERE es.total_sales > oas.avg_sales
ORDER BY es. officeCode, es.total_sales DESC;

-- Task 2: Order Analysis
-- Task 2.1

SELECT c.customerNumber, c.customerName, ROUND(AVG(total_sales), 2) AS avg_order_amount
FROM customers c
JOIN orders o ON c.customerNumber = o.customerNumber
JOIN (SELECT orderNumber, SUM(quantityOrdered * priceEach) AS total_sales
FROM orderdetails
GROUP BY orderNumber)
AS order_total_sales ON o.orderNumber = order_total_sales.orderNumber
GROUP BY c.customerNumber, c.customerName
ORDER BY avg_order_amount DESC;

-- Task 2.2

SELECT YEAR(orderDate) AS order_year, MONTH(orderDate) AS order_month, COUNT(orderNumber) AS number_of_orders
FROM orders
GROUP BY order_year, order_month
ORDER BY order_year, order_month;

-- Task 2.3

SELECT orderNumber, orderDate, requiredDate, customerNumber, status
FROM orders
WHERE status = 'Pending';

-- Task 2.4

SELECT * FROM orders o
JOIN customers c ON o.customerNumber = c.customerNumber;

-- Task 2.5

SELECT orderNumber, orderDate, requiredDate, shippedDate, status, customerNumber
FROM orders
ORDER BY orderDate DESC
LIMIT 10;

-- Task 2.6

SELECT orderNumber, ROUND(SUM(quantityOrdered * priceEach), 2) AS total_sales
FROM orderdetails
GROUP BY orderNumber;

-- Task 2.7

SELECT orderNumber, ROUND(SUM(quantityOrdered * priceEach), 2) AS total_sales
FROM orderdetails
GROUP BY orderNumber
ORDER BY total_sales DESC
LIMIT 1;

-- Task 2.8

SELECT o.orderNumber, o.orderDate, o.status, od.productCode, od.quantityOrdered, od.priceEach, od.orderLineNumber, ROUND(od.quantityOrdered * od.priceEach, 2) AS order_total_sales
FROM orders o
JOIN orderdetails od ON o.orderNumber = od.orderNumber
ORDER BY o.orderNumber;

-- Task 2.9

SELECT p.productCode, p.productName, SUM(od.quantityOrdered) AS total_quantity_ordered
FROM products p
JOIN orderdetails od ON  p.productCode = od.productCode
GROUP BY p.productCode, p.productName
ORDER BY total_quantity_ordered DESC
LIMIT 10;

-- Task 2.10

SELECT orderNumber, ROUND(SUM(quantityOrdered * priceEach), 2) AS total_revenue
FROM orderdetails
GROUP BY orderNumber
ORDER BY total_revenue DESC;

-- Task 2.11

SELECT orderNumber, ROUND(SUM(quantityOrdered * priceEach), 2) AS total_revenue
FROM orderdetails
GROUP BY orderNumber
ORDER BY total_revenue DESC;

-- Task 2.12

SELECT o.orderNumber, o.orderDate, o.status,
p.productCode, p.productName, p.productLine, p.productScale, p.productVendor,
od.quantityOrdered, od.priceEach, ROUND(od.quantityOrdered * od.priceEach, 2) AS total_sales
FROM products p
JOIN orderdetails od ON  p.productCode = od.productCode
JOIN orders o ON o.orderNumber = od.orderNumber;

-- Task 2.13

SELECT orderNumber, shippedDate, requiredDate, DATEDIFF(shippedDate, requiredDate) AS delayed_number_of_days
FROM orders
WHERE shippedDate > requiredDate;

-- Task 2.14

SELECT LEAST(od1.productCode, od2.productCode) AS product1,
GREATEST(od1.productCode, od2.productCode) AS product2,
COUNT(DISTINCT od1.orderNumber) AS order_count
FROM orderdetails od1
JOIN orderdetails od2 ON od1.orderNumber = od2.orderNumber 
AND od1.productCode < od2.productCode
GROUP BY product1, product2
ORDER BY order_count DESC
LIMIT 10;

-- Task 2.15

SELECT orderNumber, ROUND(SUM(quantityOrdered * priceEach), 2) AS total_revenue
FROM orderdetails
GROUP BY orderNumber
ORDER BY total_revenue DESC
LIMIT 10;

-- Task 2.16

DELIMITER //

CREATE TRIGGER reduce_credit_limit
AFTER INSERT ON orders
FOR EACH ROW
BEGIN
DECLARE order_total DECIMAL(10,2);
SELECT SUM(quantityOrdered * priceEach)
INTO order_total
FROM orderdetails
WHERE orderNumber = NEW.orderNumber;

UPDATE customers
SET creditLimit = creditLimit - order_total
WHERE customerNumber = NEW.customerNumber;

END //

DELIMITER ;

-- Task 2.17

-- Trigger for insert
DELIMITER //

CREATE TRIGGER product_quantity_changes_after_insert
AFTER INSERT ON orderdetails
FOR EACH ROW
BEGIN
UPDATE products
SET quantityInStock = quantityInStock - NEW.quantityOrdered
WHERE productCode = NEW.productCode;
END //

DELIMITER ;

-- Trigger for update
DELIMITER //

CREATE TRIGGER product_quantity_changes_after_update
AFTER UPDATE ON orderdetails
FOR EACH ROW BEGIN
UPDATE products
SET quantityInStock = quantityInStock + OLD.quantityOrdered - NEW.quantityOrdered
WHERE productCode = NEW.productCode;
END //

DELIMITER ;