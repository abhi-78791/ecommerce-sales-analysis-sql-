-- ============================================================
-- 02. DATA CLEANING & TRANSFORMATION
-- ------------------------------------------------------------
-- Fixes column names/types, builds clean 'orders' and
-- 'products' tables from the raw staging tables using NULLIF
-- to convert empty strings to proper NULLs.
-- ============================================================

ALTER TABLE olist_customers
CHANGE customer_zip_code_prefiex customer_zip_code_prefix VARCHAR(5);

ALTER TABLE sellers
CHANGE sellar_state seller_state CHAR(2);

ALTER TABLE geolocation_dataset
ADD COLUMN geo_id INT AUTO_INCREMENT PRIMARY KEY FIRST;

-- create clean orders table 

CREATE TABLE orders (
    order_id VARCHAR(50),
    customer_id VARCHAR(50),
    order_status VARCHAR(20),
    order_purchase_timestamp DATETIME,
    order_approved_at DATETIME,
    order_delivered_carrier_date DATETIME,
    order_delivered_customer_date DATETIME,
    order_estimated_delivery_date DATETIME
);

-- load data from stage table 
INSERT INTO orders
SELECT
    order_id,
    customer_id,
    order_status,

    NULLIF(order_purchase_timestamp,''),

    NULLIF(order_approved_at,''),

    NULLIF(order_delivered_carrier_date,''),

    NULLIF(order_delivered_customer_date,''),

    NULLIF(order_estimated_delivery_date,'')
FROM orders_stage; 

SELECT COUNT(*)
FROM orders; 

SELECT COUNT(*)
FROM orders_stage;

-- create clean products table 
CREATE TABLE products (
    product_id VARCHAR(50),
    product_category_name VARCHAR(100),
    product_name_length INT,
    product_description_length INT,
    product_photos_qty INT,
    product_weight_g INT,
    product_length_cm INT,
    product_height_cm INT,
    product_width_cm INT
); 

-- load data from stage table 
INSERT INTO products
SELECT
    product_id,

    NULLIF(product_category_name,''),

    NULLIF(product_name_length,''),

    NULLIF(product_description_length,''),

    NULLIF(product_photos_qty,''),

    NULLIF(product_weight_g,''),

    NULLIF(product_length_cm,''),

    NULLIF(product_height_cm,''),

    NULLIF(product_width_cm,'')
FROM products_stage; 

SELECT COUNT(*)
FROM products; 

SELECT COUNT(*) 
FROM products_stage; 
