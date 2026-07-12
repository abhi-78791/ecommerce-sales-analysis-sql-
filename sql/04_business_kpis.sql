-- ============================================================
-- 04. CORE BUSINESS KPIs
-- ------------------------------------------------------------
-- Headline metrics: total customers, orders, products,
-- sellers, total revenue, and average transaction value.
-- ============================================================

-- KPI ANALYSIS 
-- total customers 
SELECT count(DISTINCT customer_unique_id) AS Total_customers
FROM olist_customers;

SELECT sum(count) AS duplicates
FROM (SELECT order_id, count(*) AS count
	  FROM orders
      GROUP BY order_id
      HAVING count(*) > 1 ) AS c; 
	
-- total orders 
SELECT count(order_id) AS Total_orders
FROM orders; 

-- total products 
SELECT count(product_id) AS Total_products
FROM products; 

-- total sellers 
SELECT count(seller_id) AS Total_sellers
FROM sellers; 

-- total revenue 
SELECT sum(payment_value) AS Total_revenue
FROM order_payments;

SELECT COUNT(*) AS order_payments
FROM order_payments; 

SELECT COUNT(DISTINCT order_id)
FROM order_payments;

-- average transaction value 
SELECT sum(payment_value) / 
	   count(DISTINCT order_id) 
as average_transaction_value 
FROM order_payments;
