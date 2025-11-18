-- SQL Operations Script for Walmart Sales Dataset

-- 1. SELECT basic columns
SELECT Store, Date, Weekly_Sales
FROM walmart_sales
LIMIT 10;

-- 2. WHERE filter holiday weeks
SELECT *
FROM walmart_sales
WHERE Holiday_Flag = 1;

-- 3. ORDER BY highest weekly sales
SELECT *
FROM walmart_sales
ORDER BY Weekly_Sales DESC
LIMIT 20;

-- 4. GROUP BY total sales per store
SELECT Store, SUM(Weekly_Sales) AS Total_Weekly_Sales
FROM walmart_sales
GROUP BY Store;

-- 5. JOIN with region mapping
SELECT w.*, r.Region
FROM walmart_sales w
INNER JOIN region_map r
ON w.Store = r.Store;
