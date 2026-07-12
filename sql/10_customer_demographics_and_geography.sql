-- ============================================================
-- 10. CUSTOMER DEMOGRAPHICS & GEOGRAPHY
-- ------------------------------------------------------------
-- Customer counts by state and top 10 cities, plus revenue
-- and average revenue per customer by state.
-- ============================================================

-- CUSTOMER DEMOGRAPHICS
SELECT customer_state,
       COUNT(DISTINCT customer_unique_id) AS total_customers
FROM olist_customers
GROUP BY customer_state
ORDER BY total_customers DESC; 

-- top 10 cities by customers 
SELECT customer_city,
       COUNT(DISTINCT customer_unique_id) AS total_customers
FROM olist_customers
GROUP BY customer_city
ORDER BY total_customers DESC
LIMIT 10;

-- revenue by state 
SELECT c.customer_state,
       ROUND(SUM(op.payment_value),2) AS total_revenue
FROM olist_customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
INNER JOIN order_payments op
ON o.order_id = op.order_id
GROUP BY c.customer_state
ORDER BY total_revenue DESC; 
 
 -- average revenue per customer state 
 SELECT c.customer_state,
       ROUND(SUM(op.payment_value) /
             COUNT(DISTINCT c.customer_unique_id),2)
             AS revenue_per_customer
FROM olist_customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
INNER JOIN order_payments op
ON o.order_id = op.order_id
GROUP BY c.customer_state
ORDER BY revenue_per_customer DESC; 
