-- ============================================================
-- SQL Sales Analysis — analysis queries
-- Author: Sudhir Wagh (github.com/waghsudhir007)
--
-- Dataset: 300 sample orders (data/sales_data.csv), Jan–Dec 2026.
-- Each query starts with the business question it answers.
-- Run everything with:  python3 run_analysis.py
-- ============================================================

-- Q1. How big is the business overall?
--     Total orders, total revenue, average order value and units sold.
SELECT
    COUNT(*)                     AS total_orders,
    SUM(total_amount)            AS total_revenue_inr,
    ROUND(AVG(total_amount), 2)  AS avg_order_value_inr,
    SUM(quantity)                AS total_units_sold
FROM sales;

-- Q2. Which category earns the most, and what share of revenue is it?
--     The subquery (SELECT SUM(total_amount) FROM sales) gives the
--     grand total, so each category can be shown as a percentage.
SELECT
    category,
    COUNT(*) AS orders,
    SUM(total_amount) AS revenue_inr,
    ROUND(SUM(total_amount) * 100.0 / (SELECT SUM(total_amount) FROM sales), 2)
        AS revenue_share_pct
FROM sales
GROUP BY category
ORDER BY revenue_inr DESC;

-- Q3. What are the top 5 products by revenue?
SELECT
    product,
    category,
    SUM(quantity)     AS units_sold,
    COUNT(*)          AS orders,
    SUM(total_amount) AS revenue_inr
FROM sales
GROUP BY product, category
ORDER BY revenue_inr DESC
LIMIT 5;

-- Q4. Which city brings in the most revenue?
SELECT
    city,
    COUNT(*)          AS orders,
    SUM(total_amount) AS revenue_inr
FROM sales
GROUP BY city
ORDER BY revenue_inr DESC;

-- Q5. How does revenue move month by month?
--     substr(order_date, 1, 7) keeps only YYYY-MM from the date.
SELECT
    substr(order_date, 1, 7) AS month,
    COUNT(*)                 AS orders,
    SUM(total_amount)        AS revenue_inr
FROM sales
GROUP BY month
ORDER BY month;

-- Q6. What do our biggest single orders look like?
--     High-value orders above INR 50,000, largest first (top 10).
SELECT
    order_id,
    order_date,
    customer,
    city,
    product,
    quantity,
    total_amount AS order_value_inr
FROM sales
WHERE total_amount > 50000
ORDER BY total_amount DESC
LIMIT 10;

-- Q7. Orders per category, and what is a typical order worth there?
SELECT
    category,
    COUNT(*)                    AS orders,
    ROUND(AVG(total_amount), 2) AS avg_order_value_inr,
    SUM(quantity)               AS units_sold
FROM sales
GROUP BY category
ORDER BY orders DESC;

-- Q8. Who are our top 5 customers by total spend?
--     HAVING filters groups after GROUP BY — here it keeps only
--     customers who ordered more than once.
SELECT
    customer,
    COUNT(*)          AS orders,
    SUM(total_amount) AS total_spend_inr
FROM sales
GROUP BY customer
HAVING COUNT(*) > 1
ORDER BY total_spend_inr DESC
LIMIT 5;

-- Q9. How many customers are repeat buyers vs one-time buyers?
--     The inner query counts orders per customer; CASE labels each
--     customer, then the outer query counts the labels.
SELECT
    customer_type,
    COUNT(*) AS customers
FROM (
    SELECT
        customer,
        CASE WHEN COUNT(*) > 1 THEN 'Repeat customer'
             ELSE 'One-time customer'
        END AS customer_type
    FROM sales
    GROUP BY customer
) AS per_customer
GROUP BY customer_type
ORDER BY customers DESC;

-- Q10. In which city is the average order worth the most?
--      (Many small orders vs fewer big ones — this separates the two.)
SELECT
    city,
    COUNT(*)                    AS orders,
    ROUND(AVG(total_amount), 2) AS avg_order_value_inr,
    SUM(total_amount)           AS revenue_inr
FROM sales
GROUP BY city
ORDER BY avg_order_value_inr DESC;
