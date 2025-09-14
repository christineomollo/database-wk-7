--Question 1 1NF
USE salesDB;
SELECT 
    o.orderNumber,
    c.customerName,
    p.productName
FROM orders o
JOIN customers c 
    ON o.customerNumber = c.customerNumber
JOIN orderDetails od 
    ON o.orderNumber = od.orderNumber
JOIN products p 
    ON od.productCode = p.productCode
ORDER BY o.orderNumber, p.productName;

-- Question 2 2NF
USE salesDB;
-- Split into two tables
-- table with order number as primary key
SELECT DISTINCT 
    o.orderNumber AS OrderID,
    c.customerName
FROM orders o
JOIN customers c 
    ON o.customerNumber = c.customerNumber;
    -- table with composite 'key OrderID, ProductName' as the primary key
SELECT 
    o.orderNumber AS OrderID,
    p.productName
FROM orders o
JOIN orderDetails od 
    ON o.orderNumber = od.orderNumber
JOIN products p 
    ON od.productCode = p.productCode;
