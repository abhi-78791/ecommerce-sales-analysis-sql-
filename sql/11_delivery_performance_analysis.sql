-- ============================================================
-- 11. DELIVERY PERFORMANCE ANALYSIS
-- ------------------------------------------------------------
-- Average delivery time overall and by state, fastest states,
-- count and % of delayed orders vs. estimated delivery date.
-- ============================================================

-- DELIVERY PERFORMANCE
-- average delivery time 
SELECT ROUND(
       AVG(
       DATEDIFF(order_delivered_customer_date,
                order_purchase_timestamp)
       ),2) AS avg_delivery_days
FROM orders
WHERE order_delivered_customer_date IS NOT NULL; 

-- delivery time by state 
SELECT c.customer_state,
       ROUND(
       AVG(
       DATEDIFF(
       o.order_delivered_customer_date,
       o.order_purchase_timestamp)
       ),2) AS avg_delivery_days
FROM orders o
INNER JOIN olist_customers c
ON o.customer_id = c.customer_id
WHERE o.order_delivered_customer_date IS NOT NULL
GROUP BY c.customer_state
ORDER BY avg_delivery_days DESC; 

-- fastest states 
SELECT c.customer_state,
       ROUND(
       AVG(
       DATEDIFF(
       o.order_delivered_customer_date,
       o.order_purchase_timestamp)
       ),2) AS avg_delivery_days
FROM orders o
INNER JOIN olist_customers c
ON o.customer_id = c.customer_id
WHERE o.order_delivered_customer_date IS NOT NULL
GROUP BY c.customer_state
ORDER BY avg_delivery_days ASC
LIMIT 10;

-- delayed orders 
SELECT COUNT(*) AS delayed_orders
FROM orders
WHERE order_delivered_customer_date >
      order_estimated_delivery_date; 

-- percentage of delayed orders 
SELECT ROUND(
       COUNT(
       CASE
           WHEN order_delivered_customer_date >
                order_estimated_delivery_date
           THEN 1
       END
       ) * 100.0 / COUNT(*),2)
       AS delayed_order_pct
FROM orders
WHERE order_delivered_customer_date IS NOT NULL;
