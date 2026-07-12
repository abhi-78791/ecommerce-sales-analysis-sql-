-- ============================================================
-- 05. SALES & PRODUCT ANALYSIS
-- ------------------------------------------------------------
-- Best-selling product categories, monthly revenue trend with
-- month-over-month growth %, and products bought per customer.
-- ============================================================

-- Product Analysis
-- most bought product category 

SELECT COALESCE(p.product_category_name, 'unknown') AS product_categoty,
	   count(p.product_id) as purchase_count,
       COALESCE(pc.product_category_name_english,'Unknown') AS product_category_name_english
FROM order_items o
LEFT JOIN products p 
ON p.product_id = o.product_id 
LEFT JOIN product_category pc 
ON p.product_category_name = pc.product_category_name
GROUP BY p.product_category_name, product_category_name_english
ORDER BY count(product_id) DESC 
LIMIT 5;

-- SALES TREND ANALYSIS
-- monthly sales
with monthly_revenue as (
	SELECT date_format(o.order_purchase_timestamp, '%Y-%m') AS monthly_sales, 
	   sum(op.payment_value) AS revenue_generated
	FROM orders o
	INNER JOIN order_payments op 
	ON o.order_id = op.order_id
	WHERE o.order_status = 'delivered'
    GROUP BY monthly_sales 
	ORDER BY monthly_sales asc), 
lagged_revenue AS (
		SELECT monthly_sales,
			revenue_generated,
			LAG(revenue_generated) OVER(ORDER BY monthly_sales)
			AS previous_revenue
		FROM monthly_revenue)
SELECT monthly_sales, 
	   revenue_generated,
       previous_revenue, 
       ROUND(( (revenue_generated - previous_revenue) 
		  / 
          previous_revenue ) * 100,2) AS monthly_growth_pct
FROM lagged_revenue;

-- Number of products bought by each customer
SELECT c.customer_unique_id, 
	   count(product_id) AS products_bought
FROM olist_customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id 
INNER JOIN order_items oi
ON oi.order_id = o.order_id
GROUP BY c.customer_unique_id
ORDER BY products_bought DESC;
