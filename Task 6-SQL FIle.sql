-- Show the list of all the databases present in the laptop 
SHOW DATABASES

-- Create database named sales_order
CREATE DATABASE sales_order

--  Use the database named sales_order 
USE sales_order

--  Show all the tables present in the sales_order database
SHOW TABLES

-- Show all the content from the table
Select * FROM sales

-- Summarizes monthly sales by extracting year and month from Order Date, summing turnover for total revenue, counting unique Order IDs for total orders, grouping by year/month, and sorting chronologically.
 
SELECT
	EXTRACT(YEAR FROM sales.`Order Date`) AS order_year,
	EXTRACT(MONTH FROM sales.`Order Date`) AS order_month,
	SUM(sales.turnover) AS total_revenue,
	COUNT(DISTINCT sales.`Order ID`) AS total_orders
FROM sales
GROUP BY order_year,order_month
ORDER BY order_year,order_month; 

-- Top 10 best selling items
SELECT
    Product,
    SUM(`Quantity Ordered`) AS total_quantity,
    SUM(turnover) AS total_revenue
FROM sales
GROUP BY Product
ORDER BY total_quantity DESC
LIMIT 10; 

-- Sales by category
SELECT
    catégorie,
    SUM(turnover) AS total_revenue,
    SUM(margin) AS total_margin
FROM sales
GROUP BY catégorie
ORDER BY total_revenue DESC; 

-- Highest revenue cities
SELECT
    SUBSTRING_INDEX(`Purchase Address`, ',', -2) AS city_state,
    SUM(turnover) AS total_revenue
FROM sales
GROUP BY city_state
ORDER BY total_revenue DESC; 

-- Monthly profit trend
SELECT
    EXTRACT(YEAR FROM `Order Date`) AS order_year,
    EXTRACT(MONTH FROM `Order Date`) AS order_month,
    SUM(margin) AS total_margin
FROM sales
GROUP BY order_year, order_month
ORDER BY order_year, order_month; 

-- Top 10 most profitable product
SELECT
    Product,
    SUM(margin) AS total_margin
FROM sales
GROUP BY Product
ORDER BY total_margin DESC
LIMIT 10; 