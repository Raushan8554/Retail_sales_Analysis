-- Day 20: Retail Sales Mini Project (PostgreSQL)
-- 1. Create table
CREATE TABLE retail_sales (
    order_id VARCHAR(20) PRIMARY KEY,
    order_date DATE,
    region VARCHAR(30),
    category VARCHAR(50),
    product VARCHAR(50),
    quantity INTEGER,
    unit_price NUMERIC(10,2),
    discount NUMERIC(4,2),
    sales NUMERIC(12,2),
    profit NUMERIC(12,2)
);

-- Import retail_sales.csv into this table using pgAdmin Import/Export.
-- 2. Preview data
SELECT * FROM retail_sales LIMIT 10;

-- 3. Total sales, profit and orders
SELECT SUM(sales) AS total_sales,
       SUM(profit) AS total_profit,
       COUNT(*) AS total_orders
FROM retail_sales;

-- 4. Sales by region
SELECT region, SUM(sales) AS total_sales
FROM retail_sales
GROUP BY region
ORDER BY total_sales DESC;

-- 5. Profit by category
SELECT category, SUM(profit) AS total_profit
FROM retail_sales
GROUP BY category
ORDER BY total_profit DESC;

-- 6. Monthly sales
SELECT DATE_TRUNC('month', order_date) AS sales_month,
       SUM(sales) AS monthly_sales
FROM retail_sales
GROUP BY sales_month
ORDER BY sales_month;

-- 7. Top 5 products by sales
SELECT product, SUM(sales) AS total_sales
FROM retail_sales
GROUP BY product
ORDER BY total_sales DESC
LIMIT 5;

-- 8. Average discount by category
SELECT category, ROUND(AVG(discount), 3) AS average_discount
FROM retail_sales
GROUP BY category;

-- 9. Orders with negative profit
SELECT order_id, product, category, sales, profit
FROM retail_sales
WHERE profit < 0
ORDER BY profit;

-- 10. Profit margin by region
SELECT region,
       ROUND(100.0 * SUM(profit) / NULLIF(SUM(sales),0), 2) AS profit_margin_pct
FROM retail_sales
GROUP BY region
ORDER BY profit_margin_pct DESC;