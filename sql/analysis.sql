-- =========================
-- 1. Total Revenue
-- =========================
SELECT 
    SUM(Sales) AS total_revenue
FROM superstore;


-- =========================
-- 2. Monthly Revenue
-- =========================
SELECT 
    MONTH(`Order Date`) AS month,
    SUM(Sales) AS total_sales
FROM superstore
GROUP BY MONTH(`Order Date`)
ORDER BY month;


-- =========================
-- 3. Top 10 Customers by Revenue
-- =========================
SELECT 
    `Customer Name`,
    SUM(Sales) AS total_sales
FROM superstore
GROUP BY `Customer Name`
ORDER BY total_sales DESC
LIMIT 10;


-- =========================
-- 4. Top 10 Products by Sales
-- =========================
SELECT 
    `Product Name`,
    SUM(Sales) AS total_sales
FROM superstore
GROUP BY `Product Name`
ORDER BY total_sales DESC
LIMIT 10;


-- =========================
-- 5. Profit by Category
-- =========================
SELECT 
    Category,
    SUM(Profit) AS total_profit
FROM superstore
GROUP BY Category
ORDER BY total_profit DESC;


-- =========================
-- 6. Sales by Region
-- =========================
SELECT 
    Region,
    SUM(Sales) AS total_sales
FROM superstore
GROUP BY Region
ORDER BY total_sales DESC;


-- =========================
-- 7. Profit by Region
-- =========================
SELECT 
    Region,
    SUM(Profit) AS total_profit
FROM superstore
GROUP BY Region
ORDER BY total_profit DESC;


-- =========================
-- 8. Sales by Segment
-- =========================
SELECT 
    Segment,
    SUM(Sales) AS total_sales
FROM superstore
GROUP BY Segment
ORDER BY total_sales DESC;


-- =========================
-- 9. Average Order Value
-- =========================
SELECT 
    SUM(Sales) / COUNT(DISTINCT `Order ID`) AS avg_order_value
FROM superstore;


-- =========================
-- 10. Monthly Profit
-- =========================
SELECT 
    MONTH(`Order Date`) AS month,
    SUM(Profit) AS total_profit
FROM superstore
GROUP BY MONTH(`Order Date`)
ORDER BY month;


-- =========================
-- 11. Top Categories by Sales
-- =========================
SELECT 
    Category,
    SUM(Sales) AS total_sales
FROM superstore
GROUP BY Category
ORDER BY total_sales DESC;


-- =========================
-- 12. Discount Impact on Profit
-- =========================
SELECT 
    Discount,
    SUM(Profit) AS total_profit
FROM superstore
GROUP BY Discount
ORDER BY Discount;