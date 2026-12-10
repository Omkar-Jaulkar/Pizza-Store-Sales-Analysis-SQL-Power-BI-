/*
PROJECT: Pizza Store Sales Analysis 
DATA : 4 CSV Files (order_details , orders , pizzas , pizza_types)
*/

CREATE DATABASE IF NOT EXISTS pizza_db;
USE pizza_db;

-- Import tables using "Table Data Import Wizard" option

SHOW TABLES;
DESCRIBE orders;
DESCRIBE order_details;
DESCRIBE pizzas;
DESCRIBE pizza_types;

-- Data Exploration and Data Cleaning

SELECT * FROM order_details;
SELECT * FROM orders;
SELECT * FROM pizzas;
SELECT * FROM pizza_types;


-- Checking Duplicates 

SELECT 
    COUNT(*) AS TOTAL_ORDER_DETAILS_ID
FROM order_details
GROUP BY order_details_id
HAVING TOTAL_ORDER_DETAILS_ID > 1;

SELECT 
    COUNT(*) AS TOTAL_ORDER_ID
FROM orders
GROUP BY order_id
HAVING TOTAL_ORDER_ID > 1;


SELECT 
    COUNT(*) AS TOTAL_PIZZA_ID
FROM pizzas
GROUP BY pizza_id
HAVING TOTAL_PIZZA_ID > 1;

SELECT 
    COUNT(*) AS TOTAL_PIZZA_TYPE_ID
FROM pizza_types
GROUP BY pizza_type_id
HAVING TOTAL_PIZZA_TYPE_ID > 1;

-- Checking NULL Values 

SELECT 
	*
FROM order_details
WHERE order_details_id IS NULL OR
	  order_id IS NULL OR
      pizza_id IS NULL OR
      quantity IS NULL;
      
SELECT 
	* 
FROM orders
WHERE order_id IS NULL OR
	  `date` IS NULL OR
	 `time` IS NULL;
 
 -- ================================================================================================================
 

-- Total Number of Orders

SELECT 
	COUNT(DISTINCT order_id) AS total_orders
FROM order_details;

-- ==>  '21350'

-- Total Quantity of Pizza Sold 

SELECT
	SUM(quantity) AS total_pizza_sold
FROM order_details;

-- ==> '49574'

-- Types of Pizza

SELECT 
	COUNT(DISTINCT pizza_type_id) AS TOTAL_PIZZA_TYPES
FROM pizza_types;

-- ==> '32' types of pizza available

-- Sizes of Pizza

SELECT DISTINCT
	SIZE
FROM pizzas;

-- ==> ('S' , 'M' , 'L' , 'XL' , 'XXL')

-- Category of Pizzas

SELECT DISTINCT
	CATEGORY
FROM pizza_types;

-- ==>  'Chicken' 'Classic' 'Supreme' 'Veggie'

-- Pizza Price Range

SELECT 
	MIN(PRICE),
    MAX(PRICE)
FROM pizzas;

-- ==> '9.75' to '35.95'

-- Date Range and Time Range
SELECT 
	MIN(DATE),
    MAX(DATE)
FROM orders;

SELECT
	MAX(TIME),
    MIN(TIME)
FROM orders;


-- =================================================================================================
    
-- Q1.  What is the total revenue and total number of orders?

SELECT
	p.PIZZA_ID,
    ROUND(SUM(p.PRICE * od.QUANTITY)) AS TOTAL_REVENUE,
    COUNT(p.PIZZA_ID)
FROM order_details od
LEFT JOIN pizzas p
ON od.pizza_id = p.pizza_id
GROUP BY pizza_id
ORDER BY TOTAL_REVENUE DESC;


-- Q2. What is the total revenue and total number of orders across the entire dataset?

SELECT
    ROUND(SUM(p.price * od.quantity), 2) AS TOTAL_REVENUE,
    COUNT(DISTINCT o.order_id) AS TOTAL_ORDERS
FROM orders o
JOIN order_details od
ON o.order_id = od.order_id
JOIN pizzas p
ON od.pizza_id = p.pizza_id;



-- Q3. What is the average order value (AOV) and average number of pizzas per order?


SELECT
    ROUND(SUM(od.quantity * p.price) / COUNT(DISTINCT od.order_id), 2) AS avg_order_value,
    ROUND(SUM(od.quantity) / COUNT(DISTINCT od.order_id), 2) AS avg_pizzas_per_order
FROM order_details od
JOIN pizzas p
ON od.pizza_id = p.pizza_id;

-- Q4. What is the average number of orders placed per day?

SELECT
	ROUND(SUM(p.price * od.quantity) / COUNT(DISTINCT `DATE`) ,2) AS avg_order_value_perday
FROM order_details od
JOIN orders o
ON od.order_id = o.order_id
JOIN pizzas p
ON od.pizza_id = p.pizza_id;

-- Q5. Which date generated the highest revenue?

SELECT
	`date`,
	ROUND(SUM(p.price * od.quantity) , 2) AS total_revenue
FROM order_details od
JOIN orders o
ON od.order_id = o.order_id
JOIN pizzas p
ON od.pizza_id = p.pizza_id
GROUP BY `date`
ORDER BY total_revenue DESC
LIMIT 1;

-- Q6. Which are the top 5 best-selling pizzas by quantity ordered?

SELECT 
	pt.name AS pizza_name,
    SUM(od.quantity) AS total_orders
FROM order_details od
JOIN pizzas p 
ON od.pizza_id = p.pizza_id
JOIN pizza_types pt
ON p.pizza_type_id = pt.pizza_type_id
GROUP BY name
ORDER BY total_orders DESC
LIMIT 5;

-- Q7. Which are the top 5 revenue-generating pizzas?

SELECT 
	pt.name AS pizza_name,
    ROUND(SUM(p.price * od.quantity) ,2) AS total_revenue
FROM order_details od
JOIN pizzas p 
ON od.pizza_id = p.pizza_id
JOIN pizza_types pt
ON p.pizza_type_id = pt.pizza_type_id
GROUP BY name
ORDER BY total_revenue DESC
LIMIT 5;

-- Q8. Which pizza category generates the highest revenue?

SELECT
	pt.category AS category,
    ROUND(SUM(p.price * od.quantity) ,2) AS total_revenue,
    COUNT(order_details_id) AS total_orders
FROM order_details od
JOIN pizzas p
ON od.pizza_id = p.pizza_id
JOIN pizza_types pt
ON p.pizza_type_id = pt.pizza_type_id
GROUP BY category
ORDER BY total_revenue;

-- Q9. Which pizza size is the most popular based on quantity sold?

SELECT
	p.size AS pizza_size,
    SUM(od.quantity) AS total_quantity_sold
FROM order_details od
JOIN pizzas p 
ON od.pizza_id = p.pizza_id
GROUP BY size
ORDER BY total_quantity_sold DESC;

-- Q10. What is the percentage contribution of each pizza category to total revenue?

SELECT 
	category,
    total_revenue,
    ROUND((total_revenue / SUM(total_revenue) OVER())  * 100 ,2) AS revenue_percentage
FROM
(SELECT
	pt.category AS category,
    ROUND(SUM(p.price * od.quantity) ,2) AS total_revenue
FROM order_details od
JOIN pizzas p
ON od.pizza_id = p.pizza_id
JOIN pizza_types pt
ON p.pizza_type_id = pt.pizza_type_id
GROUP BY category) t;


-- Q11. Which month generates the highest revenue?

SELECT 
	MONTHNAME(`date`) AS month,
    ROUND(SUM(p.price * od.quantity) ,2) AS total_revenue
FROM order_details od
JOIN orders o
ON od.order_id = o.order_id
JOIN pizzas p 
ON od.pizza_id = p.pizza_id
GROUP BY month
ORDER BY total_revenue DESC;

-- Q12. What are the peak hours of pizza sales?

SELECT
	HOUR(`time`) AS hour,
	ROUND(SUM(p.price * od.quantity) ,2) AS total_revenue,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM order_details od
JOIN orders o
ON od.order_id = o.order_id
JOIN pizzas p
ON od.pizza_id = p.pizza_id
GROUP BY hour
ORDER BY total_revenue DESC;

-- Q13. Which day of the week has the highest number of orders?

SELECT
	DAYNAME(`date`) AS week_day,
	COUNT(DISTINCT o.order_id) AS total_orders
FROM order_details od
JOIN orders o
ON od.order_id = o.order_id
JOIN pizzas p
ON od.pizza_id = p.pizza_id
GROUP BY week_day
ORDER BY total_orders DESC;

-- Q14. Find the top 3 best-selling pizzas in each category.

WITH pizza_sales AS
(
    SELECT
        pt.category,
        pt.name AS pizza_name,
        SUM(od.quantity) AS total_quantity_sold
    FROM order_details od
	JOIN pizzas p
	ON od.pizza_id = p.pizza_id
    JOIN pizza_types pt
	ON p.pizza_type_id = pt.pizza_type_id
    GROUP BY pt.category , pt.name
),

ranked_pizzas AS
(
    SELECT
        category,
        pizza_name,
        total_quantity_sold,
        DENSE_RANK() OVER (PARTITION BY category ORDER BY total_quantity_sold DESC) AS pizza_rank
    FROM pizza_sales
)

SELECT
    category,
    pizza_name,
    total_quantity_sold,
    pizza_rank
FROM ranked_pizzas
WHERE pizza_rank <= 3
ORDER BY category, pizza_rank;

-- Q15. How does each month's revenue compare with the previous month?

SELECT
	month,
    total_revenue,
    LAG(total_revenue) OVER() AS previous_month_revenue,
    ROUND((LAG(total_revenue) OVER() - total_revenue) ,2) AS revenue_compare
FROM
(SELECT
	MONTHNAME(`date`) AS month,
    ROUND(SUM(p.price * od.quantity) ,2) AS total_revenue
FROM order_details od
JOIN orders o
ON od.order_id = o.order_id
JOIN pizzas p 
ON od.pizza_id = p.pizza_id
GROUP BY month) t
