-- ============================================================
-- 07. CUSTOMER ANALYSIS
-- ------------------------------------------------------------
-- Top customers by revenue with VIP/High-Value/Standard
-- segmentation, repeat purchase behavior, repeat customer
-- rate, and top 10 customers by lifetime value (LTV).
-- ============================================================

-- CUSTOMER ANALYSIS
-- top 10 customrs by revenue 
WITH customer_metrics AS (
		SELECT customer_unique_id,
			count(DISTINCT o.order_id) AS total_orders,
            sum(payment_value) AS purchase_value
		FROM olist_customers c
		INNER JOIN orders o 
		ON c.customer_id = o.customer_id 
		INNER JOIN order_payments p 
		ON p.order_id = o.order_id
		GROUP BY customer_unique_id )
SELECT customer_unique_id,
	   total_orders, 
       purchase_value,
       ROUND(purchase_value / total_orders, 2) AS revenue_per_order,
       DENSE_RANK() OVER(ORDER BY purchase_value DESC) AS customer_rank_by_value,
	   CASE
          WHEN purchase_value > 5000 THEN 'VIP'
          WHEN purchase_value between 2000 and 5000 THEN 'High Value'
          ELSE 'Standard'
       END AS customer_segment
FROM customer_metrics
ORDER BY purchase_value DESC
LIMIT 10; 

-- CUSTOMER RETENTION
-- repeat customers 
SELECT customer_unique_id,
       COUNT(DISTINCT o.order_id) AS total_orders
FROM olist_customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY customer_unique_id
HAVING COUNT(DISTINCT o.order_id) > 1
ORDER BY total_orders DESC;

-- repeat customer rate 
SELECT ROUND(
(
COUNT(DISTINCT CASE
       WHEN total_orders > 1
       THEN customer_unique_id
       END)
/
COUNT(DISTINCT customer_unique_id)
) * 100,2) AS repeat_customer_rate
FROM (
    SELECT customer_unique_id,
           COUNT(DISTINCT o.order_id) AS total_orders
    FROM olist_customers c
    INNER JOIN orders o
    ON c.customer_id = o.customer_id
    GROUP BY customer_unique_id
) t; 

-- top 10 customer by lifetime value 
SELECT c.customer_unique_id,
       ROUND(SUM(op.payment_value),2) AS customer_ltv
FROM olist_customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
INNER JOIN order_payments op
ON o.order_id = op.order_id
GROUP BY c.customer_unique_id
ORDER BY customer_ltv DESC
LIMIT 10;
