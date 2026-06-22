-- ============================================================
-- Maison Noir Fragrance Co. — Analytical Queries
-- Progression: Beginner → Intermediate → Advanced
-- ============================================================


-- ============================================================
-- SECTION 1: BEGINNER
-- Basic SELECT, filtering, JOIN, ORDER BY, GROUP BY
-- ============================================================

-- Q1. What products do we sell and what are their prices?
SELECT
    product_name,
    category,
    sale_price
FROM products
ORDER BY category, sale_price DESC;


-- Q2. Which customers are based in the UK?
SELECT
    first_name,
    last_name,
    city
FROM customers
WHERE country = 'UK'
ORDER BY last_name;


-- Q3. What is the total quantity sold per product?
SELECT
    p.product_name,
    p.category,
    SUM(oi.quantity) AS total_units_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY total_units_sold DESC;


-- Q4. What is the gross revenue per product (before returns)?
SELECT
    p.product_name,
    p.category,
    SUM(oi.quantity * p.sale_price) AS gross_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY gross_revenue DESC;


-- Q5. How many orders came from each region?
SELECT
    region,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY region
ORDER BY total_orders DESC;


-- Q6. Which customers have placed more than one order?
SELECT
    c.first_name,
    c.last_name,
    c.country,
    COUNT(o.order_id) AS number_of_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id
HAVING COUNT(o.order_id) > 1
ORDER BY number_of_orders DESC;


-- ============================================================
-- SECTION 2: INTERMEDIATE
-- Subqueries, CTEs, profit margin, monthly trends
-- ============================================================

-- Q7. What is the profit margin per product category?
--     Profit = (sale_price - cost_price) / sale_price * 100
SELECT
    category,
    ROUND(AVG(sale_price), 2)                                    AS avg_sale_price,
    ROUND(AVG(cost_price), 2)                                    AS avg_cost_price,
    ROUND(AVG((sale_price - cost_price) / sale_price * 100), 1) AS avg_margin_pct
FROM products
GROUP BY category
ORDER BY avg_margin_pct DESC;


-- Q8. What is the actual profit per product after accounting for returns?
--     Net units sold = units sold - units returned
WITH sold AS (
    SELECT
        oi.product_id,
        SUM(oi.quantity) AS units_sold
    FROM order_items oi
    GROUP BY oi.product_id
),
returned AS (
    SELECT
        r.product_id,
        SUM(r.quantity) AS units_returned
    FROM returns r
    GROUP BY r.product_id
)
SELECT
    p.product_name,
    p.category,
    s.units_sold,
    COALESCE(r.units_returned, 0)                                          AS units_returned,
    s.units_sold - COALESCE(r.units_returned, 0)                           AS net_units_sold,
    ROUND((s.units_sold - COALESCE(r.units_returned, 0))
          * (p.sale_price - p.cost_price), 2)                              AS net_profit
FROM products p
JOIN sold s ON p.product_id = s.product_id
LEFT JOIN returned r ON p.product_id = r.product_id
ORDER BY net_profit DESC;


-- Q9. What is the monthly revenue trend across 2024?
SELECT
    STRFTIME('%Y-%m', o.order_date)          AS month,
    ROUND(SUM(oi.quantity * p.sale_price), 2) AS monthly_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p     ON oi.product_id = p.product_id
GROUP BY month
ORDER BY month;


-- Q10. How did candle sales compare to other categories by quarter?
SELECT
    CASE
        WHEN STRFTIME('%m', o.order_date) IN ('01','02','03') THEN 'Q1'
        WHEN STRFTIME('%m', o.order_date) IN ('04','05','06') THEN 'Q2'
        WHEN STRFTIME('%m', o.order_date) IN ('07','08','09') THEN 'Q3'
        ELSE 'Q4'
    END                                          AS quarter,
    p.category,
    SUM(oi.quantity)                             AS units_sold,
    ROUND(SUM(oi.quantity * p.sale_price), 2)    AS revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p     ON oi.product_id = p.product_id
GROUP BY quarter, p.category
ORDER BY quarter, revenue DESC;


-- Q11. Which region generates the most profit?
WITH region_profit AS (
    SELECT
        o.region,
        SUM(oi.quantity * (p.sale_price - p.cost_price)) AS gross_profit
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p     ON oi.product_id = p.product_id
    GROUP BY o.region
),
region_returns AS (
    SELECT
        o.region,
        SUM(r.quantity * (p.sale_price - p.cost_price)) AS returned_profit
    FROM returns r
    JOIN orders o   ON r.order_id = o.order_id
    JOIN products p ON r.product_id = p.product_id
    GROUP BY o.region
)
SELECT
    rp.region,
    ROUND(rp.gross_profit, 2)                                        AS gross_profit,
    ROUND(COALESCE(rr.returned_profit, 0), 2)                        AS profit_lost_to_returns,
    ROUND(rp.gross_profit - COALESCE(rr.returned_profit, 0), 2)      AS net_profit
FROM region_profit rp
LEFT JOIN region_returns rr ON rp.region = rr.region
ORDER BY net_profit DESC;


-- Q12. What are the top 5 customers by total spend?
SELECT
    c.first_name || ' ' || c.last_name  AS customer_name,
    c.country,
    ROUND(SUM(oi.quantity * p.sale_price), 2) AS total_spend
FROM customers c
JOIN orders o     ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p   ON oi.product_id = p.product_id
GROUP BY c.customer_id
ORDER BY total_spend DESC
LIMIT 5;


-- ============================================================
-- SECTION 3: ADVANCED
-- Window functions, running totals, rankings
-- ============================================================

-- Q13. Running total of revenue across 2024 (month by month)
WITH monthly AS (
    SELECT
        STRFTIME('%Y-%m', o.order_date)           AS month,
        ROUND(SUM(oi.quantity * p.sale_price), 2)  AS monthly_revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p     ON oi.product_id = p.product_id
    GROUP BY month
)
SELECT
    month,
    monthly_revenue,
    ROUND(SUM(monthly_revenue) OVER (ORDER BY month), 2) AS running_total
FROM monthly;


-- Q14. Rank products by net profit within each category
WITH product_profit AS (
    SELECT
        p.product_id,
        p.product_name,
        p.category,
        SUM(oi.quantity) AS units_sold,
        COALESCE((
            SELECT SUM(r.quantity)
            FROM returns r
            WHERE r.product_id = p.product_id
        ), 0) AS units_returned,
        ROUND(
            (SUM(oi.quantity) - COALESCE((
                SELECT SUM(r.quantity)
                FROM returns r
                WHERE r.product_id = p.product_id
            ), 0)) * (p.sale_price - p.cost_price), 2
        ) AS net_profit
    FROM products p
    JOIN order_items oi ON p.product_id = oi.product_id
    GROUP BY p.product_id
)
SELECT
    category,
    product_name,
    units_sold,
    units_returned,
    net_profit,
    RANK() OVER (PARTITION BY category ORDER BY net_profit DESC) AS rank_in_category
FROM product_profit
ORDER BY category, rank_in_category;


-- Q15. Month-on-month revenue growth rate
WITH monthly AS (
    SELECT
        STRFTIME('%Y-%m', o.order_date)           AS month,
        ROUND(SUM(oi.quantity * p.sale_price), 2)  AS revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p     ON oi.product_id = p.product_id
    GROUP BY month
)
SELECT
    month,
    revenue,
    LAG(revenue) OVER (ORDER BY month)  AS prev_month_revenue,
    ROUND(
        (revenue - LAG(revenue) OVER (ORDER BY month))
        / LAG(revenue) OVER (ORDER BY month) * 100,
    1) AS mom_growth_pct
FROM monthly;
