-- Data-Driven Analytics Project - Part 1

USE `modelcarsdb`;

-- Task 1: Customer Data Analysis
-- Task 1.1

SELECT customerNumber, customerName, creditLimit FROM customers
ORDER BY creditLimit DESC
LIMIT 10;

-- Task 1.2

SELECT country, AVG(creditLimit) AS avg_credit_limit
FROM customers
GROUP BY country
ORDER BY avg_credit_limit DESC;

-- Task 1.3

SELECT state, COUNT(state) AS count_customers_in_state
FROM customers
GROUP BY state
ORDER BY count_customers_in_state DESC;

-- Task 1.4

SELECT c.customerNumber, c.customerName
FROM customers c
LEFT JOIN orders o ON c.customerNumber = o.customerNumber
WHERE o.orderNumber IS NULL;

-- Task 1.5

SELECT c.customerNumber, c.customerName, ROUND(SUM(od.quantityOrdered * od.priceEach), 2) AS total_sales
FROM customers c
JOIN orders o ON c.customerNumber = o.customerNumber
JOIN orderdetails od ON o.orderNumber = od.orderNumber
GROUP BY c.customerNumber, c.customerName
ORDER BY total_sales DESC;

-- Task 1.6

SELECT c.customerNumber, c.customerName, CONCAT(e.firstName, ' ', e.lastName) AS sales_representative
FROM customers c
JOIN employees e ON c.salesRepEmployeeNumber = e.employeeNumber
ORDER BY c.customerNumber;

-- Task 1.7

SELECT c.customerNumber, c.customerName, p.paymentDate, p.amount, p.checkNumber
FROM customers c
JOIN payments p ON c.customerNumber = p.customerNumber
WHERE p.paymentDate = (SELECT MAX(p2.paymentDate) FROM payments p2 WHERE p2.customerNumber = c.customerNumber);

-- Task 1.8

SELECT c.customerNumber, c.customerName, c.creditLimit, ROUND(SUM(p.amount),2) AS total_paid
FROM customers c
JOIN payments p ON c.customerNumber = p.customerNumber
GROUP BY c.customerNumber, c.customerName, c.creditLimit
HAVING total_paid > c.creditLimit;

-- Task 1.9

SELECT DISTINCT c.customerName, p.productLine
FROM customers c
JOIN orders o ON c.customerNumber = o.customerNumber
JOIN orderdetails od ON o.orderNumber = od.orderNumber
JOIN products p ON od.productCode = p.productCode
WHERE p.productLine = 'Classic Cars';

SELECT DISTINCT c.customerName, p.productLine
FROM customers c
JOIN orders o ON c.customerNumber = o.customerNumber
JOIN orderdetails od ON o.orderNumber = od.orderNumber
JOIN products p ON od.productCode = p.productCode
WHERE p.productLine = 'Motorcycles';

SELECT DISTINCT c.customerName, p.productLine
FROM customers c
JOIN orders o ON c.customerNumber = o.customerNumber
JOIN orderdetails od ON o.orderNumber = od.orderNumber
JOIN products p ON od.productCode = p.productCode
WHERE p.productLine = 'Planes';

SELECT DISTINCT c.customerName, p.productLine
FROM customers c
JOIN orders o ON c.customerNumber = o.customerNumber
JOIN orderdetails od ON o.orderNumber = od.orderNumber
JOIN products p ON od.productCode = p.productCode
WHERE p.productLine = 'Ships';

SELECT DISTINCT c.customerName, p.productLine
FROM customers c
JOIN orders o ON c.customerNumber = o.customerNumber
JOIN orderdetails od ON o.orderNumber = od.orderNumber
JOIN products p ON od.productCode = p.productCode
WHERE p.productLine = 'Trucks and Buses';

SELECT DISTINCT c.customerName, p.productLine
FROM customers c
JOIN orders o ON c.customerNumber = o.customerNumber
JOIN orderdetails od ON o.orderNumber = od.orderNumber
JOIN products p ON od.productCode = p.productCode
WHERE p.productLine = 'Vintage Cars';

-- Task 1.10

SELECT DISTINCT c.customerName
FROM customers c
JOIN orders o ON c.customerNumber = o.customerNumber
JOIN orderdetails od ON o.orderNumber = od.orderNumber
JOIN products p ON od.productCode = p.productCode
WHERE p.buyPrice = (SELECT MAX(buyPrice) FROM products p);

-- Task 2: Office Data Analysis
-- Task 2.1

SELECT o.officeCode, o.city, COUNT(employeeNumber) AS number_of_employees
FROM offices o
JOIN employees e ON o.officeCode = e.officeCode
GROUP BY o.officeCode, o.city
ORDER BY number_of_employees DESC;

-- Task 2.2

SELECT o.officeCode, o.city, COUNT(employeeNumber) AS number_of_employees
FROM offices o
JOIN employees e ON o.officeCode = e.officeCode
GROUP BY o.officeCode, o.city
HAVING number_of_employees < 5;

-- Task 2.3

SELECT officeCode, city, territory
FROM offices
ORDER BY territory, city;

-- Task 2.4

SELECT o.officeCode, o.city, o.country
FROM offices o
LEFT JOIN employees e ON o.officeCode = e.officeCode
WHERE e.employeeNumber IS NULL;

-- Task 2.5

SELECT o.officeCode, o.city, o.country, ROUND(SUM(od.quantityOrdered * od.priceEach), 2) AS total_sales
FROM offices o
JOIN employees e ON o.officeCode = e.officeCode
JOIN customers c ON e.employeeNumber = c.salesRepEmployeeNumber
JOIN orders oe ON c.customerNumber = oe.customerNumber
JOIN orderdetails od ON oe.orderNumber = od.orderNumber
GROUP BY o.officeCode, o.city, o.country
ORDER BY total_sales DESC
LIMIT 1;

-- Task 2.6

SELECT o.officeCode, o.city, o.country, COUNT(e.employeeNumber) AS number_of_employees
FROM offices o
JOIN employees e ON o.officeCode = e.officeCode
GROUP BY o.officeCode, o.city, o.country
ORDER BY number_of_employees DESC
LIMIT 1;

-- Task 2.7

SELECT o.officeCode, o.city, o.country, ROUND(AVG(c.creditLimit), 2) AS avg_credit_limit
FROM customers c
JOIN employees e ON c.salesRepEmployeeNumber = e.employeeNumber
JOIN offices o ON e.officeCode = o.officeCode
GROUP BY o.officeCode, o.city, o.country
ORDER BY avg_credit_limit DESC;

-- Task 2.8

SELECT country, COUNT(officeCode) AS number_of_offices
FROM offices
GROUP BY country
ORDER BY number_of_offices DESC;

-- Task 3: Product Data Analysis
-- Task 3.1

SELECT productLine, COUNT(productLine) AS number_of_products
FROM products
GROUP BY productLine
ORDER BY number_of_products DESC;

-- Task 3.2

SELECT productLine, ROUND(AVG(buyPrice), 2) AS avg_producr_price
FROM products
GROUP BY productLine
ORDER BY avg_producr_price DESC
LIMIT 1;

-- Task 3.3

SELECT productCode, productName, MSRP
FROM products
WHERE MSRP BETWEEN 50 AND 100;

-- Task 3.4

SELECT pl.productLine, ROUND(SUM(od.quantityOrdered * od.priceEach), 2) AS total_sales
FROM orderdetails od
JOIN products p ON od.productCode = p.productCode
JOIN productlines pl ON p.productLine = pl.productLine
GROUP BY productLine
ORDER BY total_sales DESC;

-- Task 3.5

SELECT productCode, productName, quantityInStock
FROM products
WHERE quantityInStock < 10
ORDER BY quantityInStock ASC;

-- Task 3.6

SELECT productCode, productName, productLine, MSRP
FROM products
WHERE MSRP = (SELECT MAX(MSRP) FROM products
);

-- Task 3.7

SELECT od.productCode, p.productName, ROUND(SUM(od.quantityOrdered * od.priceEach), 2) AS total_sales_EachProduct
FROM orderdetails od
JOIN products p ON od.productCode = p.productCode
GROUP BY od.productCode, p.productName
ORDER BY total_sales_EachProduct DESC;

-- Task 3.8

DELIMITER //

CREATE PROCEDURE TopSellingProducts (IN topNo INT)
BEGIN
SELECT p.productCode, p.productName, SUM(od.quantityOrdered) AS total_quantitySold
FROM products p
JOIN orderdetails od ON od.productCode = p.productCode
GROUP BY p.productCode, p.productName
ORDER BY total_quantitySold DESC;
END //

DELIMITER ;

CALL TopSellingProducts (10);

-- Task 3.9

SELECT productCode, productName, productLine, quantityInStock
FROM products
WHERE quantityInStock < 10 AND productLine IN ('Classic Cars', 'Motorcycles')
ORDER BY productLine, quantityInStock ASC;

-- Task 3.10

SELECT p.productName, COUNT(DISTINCT o.customerNumber) AS customer_count
FROM products p
JOIN orderdetails od ON od.productCode = p.productCode
JOIN orders o ON od.orderNumber = o.orderNumber
GROUP BY p.productCode, p.productName
HAVING customer_count > 10
ORDER BY customer_count DESC;

-- Task 3.11

WITH product_orders AS (SELECT p.productName, p.productLine,
COUNT(od.orderNumber) AS product_order_count
FROM products p
JOIN orderdetails od ON od.productCode = p.productCode
GROUP BY p.productCode, p.productName, p.productLine),

productline_averages AS (SELECT productLine, AVG(product_order_count) AS avg_orders
FROM product_orders
GROUP BY productLine)

SELECT po.productName, po.productLine, po.product_order_count
FROM product_orders po
JOIN productline_averages pla ON po.productLine = pla.productLine
WHERE po.product_order_count > pla.avg_orders
ORDER BY po.productLine, po.product_order_count DESC;