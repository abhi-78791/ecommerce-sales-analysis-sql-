-- ============================================================
-- 06. SELLER ANALYSIS
-- ------------------------------------------------------------
-- Top 3 sellers by revenue in each product category, and the
-- top-performing seller in each state.
-- ============================================================

-- SELLER ANALYSIS
-- top 3 sellers in each product category 
WITH RankedSellers AS (
    SELECT 
        pc.product_category_name_english, 
        oi.seller_id, 
        SUM(oi.price) AS total_sales,
        DENSE_RANK() OVER (
            PARTITION BY pc.product_category_name_english 
            ORDER BY SUM(oi.price) DESC
        ) AS seller_rank
    FROM order_items oi
    INNER JOIN products p 
        ON oi.product_id = p.product_id
    INNER JOIN product_category pc 
        ON p.product_category_name = pc.product_category_name
    GROUP BY 
        pc.product_category_name_english, 
        oi.seller_id
)
SELECT 
    product_category_name_english,
    seller_id,
    total_sales,
    seller_rank
FROM RankedSellers
WHERE seller_rank <= 3
ORDER BY 
    product_category_name_english, 
    seller_rank;

-- 12. SELLER GEOGRAPHY
-- top seller in each state 
WITH seller_sales AS (
    SELECT s.seller_state,
           s.seller_id,
           SUM(oi.price) AS total_revenue,
           DENSE_RANK() OVER(
               PARTITION BY s.seller_state
               ORDER BY SUM(oi.price) DESC
           ) AS seller_rank
    FROM sellers s
    INNER JOIN order_items oi
    ON s.seller_id = oi.seller_id
    GROUP BY s.seller_state,s.seller_id
)
SELECT *
FROM seller_sales
WHERE seller_rank = 1; 
