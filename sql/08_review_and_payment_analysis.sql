-- ============================================================
-- 08. REVIEW & PAYMENT ANALYSIS
-- ------------------------------------------------------------
-- Review score distribution, average rating, category-wise
-- ratings, and payment method popularity/installment behavior.
-- ============================================================

-- PRODUCT REVIEW ANALYSIS
SELECT review_score AS rating,
	   count(review_id) AS reviews,
       ROUND(100.0 * COUNT(review_id) / SUM(COUNT(review_id)) OVER(), 2) AS percentage
FROM order_reviews
GROUP BY review_score
ORDER BY review_score DESC; 

SELECT AVG(review_score) AS Average_review_score
FROM order_reviews;

-- category wise reviews 
SELECT p.product_category_name,
       ROUND(AVG(r.review_score),2) AS average_rating,
       COUNT(*) AS total_reviews
FROM order_reviews r
INNER JOIN order_items o
    ON r.order_id = o.order_id
INNER JOIN products p
    ON o.product_id = p.product_id
GROUP BY p.product_category_name
HAVING COUNT(*) >= 100
ORDER BY average_rating DESC 
LIMIT 10;

-- PAYMENT ANALYSIS
-- Which payment methods are most popular
SELECT payment_type, 
	   count(*) as usage_count, 
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER(), 2) AS usage_percentage,
       SUM(payment_value) as Revenue
FROM order_payments
GROUP BY payment_type 
order by usage_count desc;

SELECT * FROM order_payments;

SELECT payment_type,
       COUNT(*) AS total_transactions,
       SUM(payment_installments) AS total_installments,
       ROUND(AVG(payment_installments),2) AS avg_installments
FROM order_payments
GROUP BY payment_type
ORDER BY avg_installments DESC;
