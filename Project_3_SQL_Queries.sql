
-- PROJECT 3: SQL DATA ANALYSIS
-- Dataset: E-commerce Orders

-- 1. Display all records
SELECT * FROM orders;

-- 2. Display selected columns
SELECT OrderID, Product, Quantity, TotalPrice
FROM orders;

-- 3. Filter delivered orders
SELECT *
FROM orders
WHERE OrderStatus = 'Delivered';

-- 4. Sort orders by total price
SELECT *
FROM orders
ORDER BY TotalPrice DESC;

-- 5. Filter by quantity
SELECT *
FROM orders
WHERE Quantity > 2;

-- 6. Filter using multiple conditions
SELECT *
FROM orders
WHERE Quantity > 1 AND OrderStatus = 'Delivered';

-- 7. Product-wise order count
SELECT Product, COUNT(*) AS Total_Orders
FROM orders
GROUP BY Product;

-- 8. Order status analysis
SELECT OrderStatus, COUNT(*) AS Total_Orders
FROM orders
GROUP BY OrderStatus;

-- 9. Payment method analysis
SELECT PaymentMethod, COUNT(*) AS Total_Orders
FROM orders
GROUP BY PaymentMethod;

-- 10. Total number of orders
SELECT COUNT(*) AS Total_Orders
FROM orders;

-- 11. Total order value
SELECT SUM(TotalPrice) AS Total_Order_Value
FROM orders;

-- 12. Average order value
SELECT AVG(TotalPrice) AS Average_Order_Value
FROM orders;

-- 13. Product-wise sales
SELECT Product, SUM(TotalPrice) AS Total_Sales
FROM orders
GROUP BY Product
ORDER BY Total_Sales DESC;

-- 14. HAVING clause
SELECT Product, COUNT(*) AS Total_Orders
FROM orders
GROUP BY Product
HAVING COUNT(*) > 100;

-- 15. Year-wise sales
SELECT strftime('%Y', Date) AS Year,
       SUM(TotalPrice) AS Total_Sales
FROM orders
GROUP BY strftime('%Y', Date)
ORDER BY Year;
