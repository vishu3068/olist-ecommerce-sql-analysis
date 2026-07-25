-- Delivery Performance — Actual vs. Estimated Delivery Time
use olist_ecommerce;

-- ============================================================
-- Q3: Delivery Performance — Actual vs. Estimated Delivery Time
-- Business Question: Is Olist over-promising or under-promising
-- delivery times? How large is the average gap?
-- ============================================================

-- Part 1: Overall average, best, and worst day-gap
SELECT
    -- Positive = delivered early, Negative = delivered late
    AVG(DATEDIFF(order_estimated_delivery_date, order_delivered_customer_date)) 
        AS average_days_early_or_late,
    MIN(DATEDIFF(order_estimated_delivery_date, order_delivered_customer_date)) 
        AS worst_late_delivery,
    MAX(DATEDIFF(order_estimated_delivery_date, order_delivered_customer_date)) 
        AS best_early_delivery
FROM orders
WHERE order_delivered_customer_date IS NOT NULL
    -- Exclude invalid placeholder dates sometimes stored by MySQL
    AND DATE_FORMAT(order_delivered_customer_date, '%Y-%m-%d %H:%i:%s') != '0000-00-00 00:00:00';

-- Part 2: Validate the average isn't skewed by extreme outliers
SELECT
    COUNT(*) AS total_orders,
    -- Orders delivered more than 30 days late
    SUM(CASE WHEN DATEDIFF(order_estimated_delivery_date, order_delivered_customer_date) < -30 
        THEN 1 ELSE 0 END) AS extremely_late_outliers,
    -- Orders delivered more than 60 days early
    SUM(CASE WHEN DATEDIFF(order_estimated_delivery_date, order_delivered_customer_date) > 60 
        THEN 1 ELSE 0 END) AS extremely_early_outliers
FROM orders
WHERE order_delivered_customer_date IS NOT NULL
    AND DATE_FORMAT(order_delivered_customer_date, '%Y-%m-%d %H:%i:%s') != '0000-00-00 00:00:00';