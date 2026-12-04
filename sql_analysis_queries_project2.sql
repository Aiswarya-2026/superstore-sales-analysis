create database superstore_db;
use superstore_db;
SELECT COUNT(*) FROM orders;
DESCRIBE orders;
ALTER TABLE orders MODIFY Order_Date DATE;
ALTER TABLE orders MODIFY Ship_Date DATE;
select * from orders;

#Query1-Profit by category
SELECT Category,
       ROUND(SUM(Sales), 2) AS total_sales,
       ROUND(SUM(Profit), 2) AS total_profit,
       ROUND(SUM(Profit) * 100 / SUM(Sales), 2) AS margin_pct
FROM orders
GROUP BY Category
ORDER BY total_profit DESC;

#Query2-Disount impact
SELECT CASE
         WHEN Discount = 0 THEN 'No discount'
         WHEN Discount <= 0.2 THEN '1-20%'
         WHEN Discount <= 0.4 THEN '21-40%'
         ELSE 'Above 40%'
       END AS discount_band,
       COUNT(*) AS orders,
       ROUND(SUM(Profit), 2) AS total_profit
FROM orders
GROUP BY discount_band
ORDER BY total_profit DESC;

-- Sub-categories losing money
SELECT Sub_Category, ROUND(SUM(Profit), 2) AS total_profit
FROM orders
GROUP BY Sub_Category
HAVING SUM(Profit) < 0
ORDER BY total_profit;

-- Does heavy discounting explain Furniture's low margin?
SELECT Category,
       ROUND(AVG(Discount) * 100, 1) AS avg_discount_pct,
       ROUND(SUM(Profit), 2) AS total_profit
FROM orders
GROUP BY Category;

-- Region performance
SELECT Region,
       ROUND(SUM(Sales), 2) AS total_sales,
       ROUND(SUM(Profit), 2) AS total_profit
FROM orders
GROUP BY Region
ORDER BY total_profit DESC;

-- Why do Tables and Bookcases lose money?
SELECT Sub_Category,
       ROUND(AVG(Discount) * 100, 1) AS avg_discount_pct,
       ROUND(SUM(Sales), 2) AS total_sales,
       ROUND(SUM(Profit), 2) AS total_profit
FROM orders
WHERE Category = 'Furniture'
GROUP BY Sub_Category
ORDER BY total_profit;

-- Monthly sales trend
SELECT DATE_FORMAT(Order_Date, '%Y-%m') AS month,
       ROUND(SUM(Sales), 2) AS total_sales,
       ROUND(SUM(Profit), 2) AS total_profit
FROM orders
GROUP BY month
ORDER BY month;

-- Strongest calendar months (seasonality)
SELECT MONTHNAME(Order_Date) AS month_name,
       ROUND(SUM(Sales), 2) AS total_sales
FROM orders
GROUP BY month_name, MONTH(Order_Date)
ORDER BY MONTH(Order_Date);

-- Top 10 customers
SELECT Customer_Name,
       ROUND(SUM(Sales), 2) AS total_sales,
       ROUND(SUM(Profit), 2) AS total_profit
FROM orders
GROUP BY Customer_Name
ORDER BY total_sales DESC
LIMIT 10;

-- Why is Central weak?
SELECT Region,
       ROUND(AVG(Discount) * 100, 1) AS avg_discount_pct,
       ROUND(SUM(Profit) * 100 / SUM(Sales), 2) AS margin_pct
FROM orders
GROUP BY Region
ORDER BY margin_pct;

SELECT ROUND(AVG(Discount) * 100, 1) AS avg_discount_pct,
       ROUND(SUM(Sales), 2) AS total_sales,
       ROUND(SUM(Profit), 2) AS total_profit
FROM orders
WHERE Customer_Name = 'Sean Miller';