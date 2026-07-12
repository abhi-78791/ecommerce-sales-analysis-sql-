-- ============================================================
-- 09. ORDER PATTERN ANALYSIS
-- ------------------------------------------------------------
-- Order volume by weekday, by hour of day, by month, and
-- by order status.
-- ============================================================

-- ORDER PATTERN ANALYSIS
-- order patterns 
SELECT DAYNAME(order_purchase_timestamp) as weekday,
	   count(*) as total_orders
FROM orders
GROUP BY weekday
ORDER BY FIELD(
    weekday,
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday');

SELECT HOUR(order_purchase_timestamp) AS order_hour,
       COUNT(*) AS total_orders
FROM orders
GROUP BY order_hour
ORDER BY order_hour;

SELECT DATE_FORMAT(order_purchase_timestamp,'%Y-%m') AS order_month,
       COUNT(*) AS total_orders
FROM orders
GROUP BY order_month
ORDER BY order_month;

SELECT order_status,
       COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;
