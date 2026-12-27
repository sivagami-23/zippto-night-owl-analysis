-- ZIPPTO NIGHT OWL – DATA ANALYSIS
-- SQL analysis for the 12 business questions.
-- Dataset: orders.csv

-- 1. Total delivered orders
SELECT COUNT(DISTINCT order_id) AS delivered_orders
FROM orders
WHERE UPPER(status) = 'DELIVERED'
  AND LOWER(CAST(is_test AS VARCHAR)) = 'false';

-- 2. Net GMV by city
SELECT city, SUM(gmv) AS net_gmv
FROM orders
GROUP BY city
ORDER BY net_gmv DESC;

-- 3. Night vs day order count
SELECT
    CASE
        WHEN EXTRACT(HOUR FROM CAST(created_at AS TIMESTAMP)) BETWEEN 0 AND 3
        THEN 'Night'
        ELSE 'Day'
    END AS period,
    COUNT(*) AS total_orders
FROM orders
GROUP BY period;

-- 4. Average order value
SELECT
    CASE
        WHEN EXTRACT(HOUR FROM CAST(created_at AS TIMESTAMP)) BETWEEN 0 AND 3
        THEN 'Night'
        ELSE 'Day'
    END AS period,
    AVG(gmv) AS average_order_value
FROM orders
GROUP BY period;
