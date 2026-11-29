-- Transportation and Customer Analysis
-- Recovered from MySQL Workbench history; formatted and deduplicated.
-- Read-only analysis. Requires existing imported tables in project.
-- Historical queries were not tested against the live database.
USE project;

-- 1. Inspect available tables and customer structure
SHOW TABLES;
DESCRIBE customers;
SELECT Customer_ID FROM customers LIMIT 10;

-- 2. Customer data quality
SELECT COUNT(*) FROM customers;
SELECT * FROM customers WHERE Customer_ID IS NULL;
SELECT Customer_ID, COUNT(*)
FROM customers
GROUP BY Customer_ID
HAVING COUNT(*) > 1;

-- 3. Inspect products, warehouse, hubs and orders
SELECT * FROM products;
SELECT Product_ID FROM products;
SELECT COUNT(*) FROM products AS total_products;
SELECT * FROM warehouse;
SELECT * FROM hubs;
SELECT * FROM orders;
SELECT COUNT(*) FROM orders;

-- 4. Reassignment data quality and transportation savings
SELECT * FROM reassignment;
SELECT COUNT(*) FROM reassignment WHERE New_Customer_ID IS NULL;
SELECT Transportation_cost_saved FROM reassignment;
SELECT SUM(Transportation_cost_saved) AS total_income FROM reassignment;
SELECT ROUND(SUM(Transportation_cost_saved), 2) AS total_income FROM reassignment;
SELECT ROUND(SUM(Transportation_cost_saved)) AS total_income FROM reassignment;
SELECT MIN(Transportation_cost_saved) AS total_income FROM reassignment;
SELECT MAX(Transportation_cost_saved) AS total_income FROM reassignment;

-- Note: the original history also attempted MEAN(); MySQL uses AVG().
-- Corrected optional query (not an exact recovered statement):
-- SELECT AVG(Transportation_cost_saved) AS average_cost_saved FROM reassignment;
