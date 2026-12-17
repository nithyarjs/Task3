USE `e-commerce sales data analysis`;
DESCRIBE orders;
SELECT * FROM Orders;
DESCRIBE Order_Items;
USE `e-commerce sales data analysis`;
INSERT INTO Order_Items
(Order_Items_id, Order_id, product_id, quantity)
VALUES
(1, 201, 101, 1),(2, 201, 103, 2),(3, 202, 102, 1),
(4, 202, 105, 2),(5, 203, 104, 1),(6, 203, 106, 1),
(7, 204, 108, 2),(8, 205, 107, 1),(9, 206, 103, 3),
(10, 206, 105, 2),(11, 207, 101, 1),(12, 208, 102, 2);
SELECT * FROM Order_Items;
SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT *FROM Customers WHERE city = 'Bangalore';
SELECT *FROM Products ORDER BY price DESC;
SELECT *FROM Products WHERE price > 5000;
SELECT city, COUNT(*) AS total_customers FROM Customers GROUP BY city;
SELECT category, COUNT(*) AS total_products FROM Products GROUP BY category;
SELECT SUM(p.price * oi.quantity) AS total_revenue
FROM Products p INNER JOIN Order_Items oi ON p.product_id = oi.product_id;
SELECT AVG(price) AS average_product_price FROM Products;
SELECT SUM(quantity) AS total_quantity_sold FROM Order_Items;
SELECT p.product_name,SUM(p.price * oi.quantity) AS product_revenue
FROM Products p INNER JOIN Order_Items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name ORDER BY product_revenue DESC;
SELECT COUNT(*) AS total_orders FROM Orders;
SELECT c.customer_name,o.Order_id,o.order_date
FROM Customers c INNER JOIN Orders o ON c.customer_id = o.customer_id;
SELECT c.customer_name,o.Order_id,o.order_date
FROM Customers c LEFT JOIN Orders o ON c.customer_id = o.customer_id;
SELECT p.product_name,oi.Order_id,oi.quantity
FROM Order_Items oi RIGHT JOIN Products p ON oi.product_id = p.product_id;
SELECT o.Order_id,c.customer_name,p.product_name,p.category,p.price,oi.quantity,
(p.price * oi.quantity) AS total_amount FROM Orders o INNER JOIN Customers c
ON o.customer_id = c.customer_id INNER JOIN Order_Items oi ON o.Order_id = oi.Order_id
INNER JOIN Products p ON oi.product_id = p.product_id;
SELECT *FROM Products WHERE price>(SELECT AVG(price)FROM Products);
SELECT *FROM Customers WHERE customer_id IN(SELECT customer_id FROM Orders);
SELECT *FROM Products WHERE product_id IN(SELECT product_id FROM Order_Items);
SELECT order_id, SUM(quantity) AS total_quantity FROM Order_Items
GROUP BY order_id HAVING SUM(quantity)>(SELECT AVG(total_quantity)
FROM(SELECT SUM(quantity) AS total_quantity FROM Order_Items
GROUP BY order_id) AS order_summary);
DESCRIBE Products;
USE `e-commerce sales data analysis`;
CREATE OR REPLACE VIEW Sales_Analysis AS
SELECT o.Order_id,c.customer_name,p.product_name,p.category,p.price,oi.quantity,
(p.price * oi.quantity) AS revenue FROM Orders o INNER JOIN Customers c
ON o.customer_id = c.customer_id INNER JOIN Order_Items oi
ON o.Order_id = oi.Order_id INNER JOIN Products p ON oi.product_id = p.product_id;
USE `e-commerce sales data analysis`;
SHOW TABLES;
CREATE VIEW Sales_Analysis AS
SELECT o.Order_id,c.customer_name,p.product_name,p.category,p.price,oi.quantity,(p.price * oi.quantity) AS revenue
FROM Orders o INNER JOIN Customers c ON o.customer_id = c.customer_id
INNER JOIN Order_Items oi ON o.Order_id = oi.Order_id
INNER JOIN Products p ON oi.product_id = p.product_id;
SELECT * FROM Sales_Analysis;
CREATE INDEX idx_customer_city ON Customers(city);
CREATE INDEX idx_orders_customer ON Orders(customer_id);
CREATE INDEX idx_orderitems_product ON Order_Items(product_id);
SHOW INDEX FROM Customers;
SHOW INDEX FROM Orders;
SHOW INDEX FROM Order_Items;

