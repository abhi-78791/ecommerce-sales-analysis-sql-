-- ============================================================
-- 03. DATA QUALITY & INTEGRITY CHECKS
-- ------------------------------------------------------------
-- Audits for missing values, duplicate keys, orphaned foreign
-- keys, invalid review scores, negative prices, and
-- delivery-date inconsistencies before analysis begins.
-- ============================================================

-- Data quality audit 
-- products table 

SELECT * from products;

SELECT count(*) as total_products, 
	SUM(case 
		when product_category_name IS null then 1
        ELSE 0
	end )as product_category_missing_count 
FROM products;

SELECT 
    SUM(duplicate_count) AS total_duplicates
FROM (
    SELECT customer_id, COUNT(*) - 1 AS duplicate_count
    FROM olist_customers
    GROUP BY customer_id
    HAVING COUNT(*) > 1
) AS sub;

SELECT count(customer_id) 
FROM olist_customers
GROUP BY customer_id
HAVING count(*) > 1; 

-- checking the duplicate values in order table 
SELECT order_id, count(*) as duplicate_order_id_count
FROM orders
GROUP BY order_id 
HAVING count(*) > 1;

-- checking duplicate values in products table 

SELECT product_id, count(*) AS duplicate_product_id_count
FROM products
GROUP BY product_id 
HAVING count(*) > 1;

-- checking duplicate values in sellers table 
SELECT seller_id, count(*) AS duplicate_seller_id_count
FROM sellers
GROUP BY seller_id 
HAVING count(*) > 1;

-- checking duplicate values in order_items table
SELECT order_id, 
	   order_item_id, 
       count(*) as duplicate_orders_item
FROM order_items
GROUP BY order_id, order_item_id
HAVING count(*) > 1;

-- orders and customers join 
SELECT * 
FROM orders o
LEFT JOIN olist_customers c
ON o.customer_id = c.customer_id
WHERE c.customer_id is null;

-- order_items and products join
SELECT *
FROM order_items o 
LEFT JOIN products p 
ON o.product_id = p.product_id 
WHERE p.product_id IS NULL;

-- order_items and sellers join 
SELECT * 
FROM order_items o 
LEFT JOIN sellers s 
ON o.seller_id = s.seller_id 
WHERE s.seller_id IS NULL; 

-- checking review score 
SELECT review_score 
FROM order_reviews
WHERE review_score <1 or 
	  review_score >5; 

-- checking the price validity 
SELECT price 
FROM order_items 
WHERE price < 0; 

-- checking the freight value 
SELECT freight_value 
FROM order_items 
WHERE freight_value < 0; 

DESCRIBE orders;

-- checking the order delivary date
SELECT order_id 
FROM orders 
WHERE order_purchase_timestamp > order_delivered_customer_date;

SELECT *
FROM products;

SELECT product_id,count(*) AS dupicate_values 
FROM products 
GROUP BY  product_id 
HAVING count(*) > 1;

-- how many missing products category are sold 

SELECT count(*)
FROM products p 
LEFT JOIN order_items o 
ON p.product_id = o.product_id
WHERE product_category_name IS NULL AND
	  o.order_id IS NULL; 

SELECT * FROM olist_customers; 

SELECT sum(occurrence_count) AS total_duplicate_rows	
FROM (SELECT customer_id, count(*) AS occurrence_count
	  FROM olist_customers 
	  GROUP BY customer_id
	  HAVING count(*) > 1) AS duplicates
;

SELECT sum(occurrence_count) AS total_duplicate_rows	
FROM    (SELECT customer_unique_id, count(*) AS occurrence_count
	    FROM olist_customers 
	    GROUP BY customer_unique_id
	    HAVING count(*) > 1) AS duplicates
;
