SELECT *
FROM users
LIMIT 10;

-- =====================================================
-- 01. Total Business KPIs
-- Purpose:
-- High-level business performance metrics
-- =====================================================

-- TOTAL REVENUE
SELECT
    ROUND(SUM(total_amount),2) AS total_revenue
FROM purchases;

-- TOTAL CUSTOMERS
SELECT
    COUNT(DISTINCT user_id) AS total_customers
FROM users;

-- =====================================================
-- 02. Revenue Analysis
-- Purpose:
-- Understand what generates revenue
-- =====================================================

--Revenue by Category
SELECT
    pr.category,
    ROUND(SUM(p.total_amount),2) AS revenue
FROM purchases p
JOIN products pr
    ON p.product_id = pr.product_id
GROUP BY pr.category
ORDER BY revenue DESC;

--Revenue by Brand
SELECT
    pr.brand,
    ROUND(SUM(p.total_amount),2) AS revenue
FROM purchases p
JOIN products pr
    ON p.product_id = pr.product_id
GROUP BY pr.brand
ORDER BY revenue DESC
LIMIT 10;

--Top Revenue Products
SELECT
    pr.product_name,
    ROUND(SUM(p.total_amount),2) AS revenue
FROM purchases p
JOIN products pr
    ON p.product_id = pr.product_id
GROUP BY pr.product_name
ORDER BY revenue DESC
LIMIT 10;

-- =====================================================
-- 03. Customer Analysis
-- Purpose:
-- Understand customer segments
-- =====================================================

--Revenue by Loyalty Tier
SELECT
    u.loyalty_tier,
    ROUND(SUM(p.total_amount),2) AS revenue
FROM purchases p
JOIN users u
    ON p.user_id = u.user_id
GROUP BY u.loyalty_tier
ORDER BY revenue DESC;

--Revenue by Income Level
SELECT
    u.income_level,
    ROUND(SUM(p.total_amount),2) AS revenue
FROM purchases p
JOIN users u
    ON p.user_id = u.user_id
GROUP BY u.income_level
ORDER BY revenue DESC;

--Revenue by Age Group
SELECT
    u.age_group,
    ROUND(SUM(p.total_amount),2) AS revenue
FROM purchases p
JOIN users u
    ON p.user_id = u.user_id
GROUP BY u.age_group
ORDER BY revenue DESC;

-- Customer Lifetime Value
SELECT
    p.user_id,
    COUNT(DISTINCT order_id) AS orders,
    ROUND(SUM(total_amount),2) AS lifetime_value
FROM purchases p
GROUP BY p.user_id
ORDER BY lifetime_value DESC;

-- =====================================================
-- 04. Product Analysis
-- Purpose:
-- Understand product performance
-- =====================================================

--Most Viewed Products
SELECT
    pr.product_name,
    COUNT(*) AS views
FROM interactions i
JOIN products pr
    ON i.product_id = pr.product_id
GROUP BY pr.product_name
ORDER BY views DESC
LIMIT 10;

--Average Rating by Category
SELECT
    category,
    ROUND(AVG(rating_avg),2) AS avg_rating
FROM products
WHERE review_count > 0
GROUP BY category
ORDER BY avg_rating DESC;

-- =====================================================
-- 05. Marketing Analysis
-- Purpose:
-- Evaluate acquisition channels
-- =====================================================

--Conversion Rate by Device
SELECT
    device_type,
    ROUND(AVG(conversion_flag)*100,2) AS conversion_rate
FROM sessions
GROUP BY device_type
ORDER BY conversion_rate DESC;

--Conversion Rate by Traffic Source
SELECT
    referrer_source,
    ROUND(AVG(conversion_flag)*100,2) AS conversion_rate
FROM sessions
GROUP BY referrer_source
ORDER BY conversion_rate DESC;

-- =====================================================
-- 06.  CUSTOMER FUNNEL ANALYSIS
-- Purpose:
-- Track progression from visit to purchase
-- =====================================================

--Funnel Overview
SELECT
    'Sessions' AS stage,
    COUNT(*) AS count
FROM sessions

UNION ALL

SELECT
    'Interactions',
    COUNT(*)
FROM interactions

UNION ALL

SELECT
    'Purchases',
    COUNT(*)
FROM purchases;

-- =====================================================
-- SECTION 7: ADVANCED SQL
-- =====================================================

--Ranking Products
SELECT
    product_name,
    revenue,
    RANK() OVER (
        ORDER BY revenue DESC
    ) AS revenue_rank
FROM ...

--Top Product Per Category
ROW_NUMBER()
PARTITION BY category

--Running Revenue
SUM(revenue) OVER(...)