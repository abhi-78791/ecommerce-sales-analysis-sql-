-- ============================================================
-- 01. DATABASE SETUP & DATA LOADING
-- E-Commerce Sales Analysis Project (Olist Brazilian Dataset)
-- ------------------------------------------------------------
-- Creates staging tables and bulk-loads the raw Olist CSVs
-- (customers, geolocation, order items, payments, reviews,
-- orders, products, sellers, product category translations).
-- ============================================================

-- =====================================================
-- E-COMMERCE SALES ANALYSIS PROJECT 
-- Dataset: Olist Brazilian E-Commerce
-- Author: Preetham Puli
-- =====================================================
USE e_commerce ; 

SELECT count(*) 
FROM olist_customers; 

SELECT * FROM olist_customers;  

DESCRIBE olist_customers;

-- creating tables and data loading 

CREATE TABLE geolocation_dataset (
	geolocation_zip_code_prefiX VARCHAR(5) NOT NULL , 
    geolocation_lat DECIMAL(15,10) NOT NULL, 
    geolocation_lng DECIMAL(15,10) NOT NULL, 
    geolocation_city VARCHAR(100), 
    geolocation_state CHAR(2));  
 
SET GLOBAL wait_timeout = 3600;
SET GLOBAL interactive_timeout = 3600;
SET GLOBAL net_read_timeout = 3600;
SET GLOBAL net_write_timeout = 3600;
SET GLOBAL max_allowed_packet = 1024 * 1024 * 1024;  -- 1 GB

SHOW VARIABLES LIKE 'secure_file_priv'; 

LOAD DATA INFILE 
    'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_geolocation_dataset.csv'
INTO TABLE geolocation_dataset 
FIELDS TERMINATED BY  ',' 
enclosed by '"' 
LINES terminated by '\n' 
ignore 1 rows;  

SELECT * 
FROM geolocation_dataset;

-- ORDER_ITEMS_TABLE 

CREATE TABLE order_items (
    order_id VARCHAR(50),
    order_item_id INT,
    product_id VARCHAR(50),
    seller_id VARCHAR(50),
    shipping_limit_date DATETIME,
    price DECIMAL(10,2),
    freight_value DECIMAL(10,2),
    PRIMARY KEY (order_id, order_item_id)
);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_order_items_dataset.csv'  
INTO TABLE order_items 
FIELDS TERMINATED BY ','   
enclosed by '"' 
LINES terminated by '\n' 
ignore 1 rows;  

SELECT COUNT(*) 
FROM order_items; 

SELECT * FROM order_items;


-- order_payments_dataset 

CREATE TABLE order_payments (
	order_id VARCHAR(50) NOT NULL, 
    payment_sequential INT not null, 
    payment_type varchar(20) not null, 
    payment_installments INT not null, 
    payment_value DECIMAL(10,2) NOT NULL);
 

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_order_payments_dataset.CSV'
INTO TABLE order_payments 
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"' 
LINES TERMINATED BY '\n' 
ignore 1 rows; 

SELECT COUNT(*) FROM order_payments;

SELECT * FROM order_payments;

-- olist_order_reviews_dataset 

CREATE TABLE order_reviews (
	review_id TEXT, 
    order_id TEXT, 
    review_score int, 
    review_comment_title LONGTEXT, 
    review_comment_message LONGTEXT,
    review_creation_date TEXT, 
    review_answer_timestamp TEXT );  
    
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/reviews dataset.csv' 
INTO TABLE order_reviews 
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"' 
LINES terminated by '\n' 
ignore 1 rows; 

SELECT * FROM order_reviews;

SELECT count(*) 
FROM order_reviews; 

-- orders table 
CREATE TABLE orders_stage (
    order_id VARCHAR(50),
    customer_id VARCHAR(50),
    order_status VARCHAR(20),
    order_purchase_timestamp VARCHAR(50),
    order_approved_at VARCHAR(50),
    order_delivered_carrier_date VARCHAR(50),
    order_delivered_customer_date VARCHAR(50),
    order_estimated_delivery_date VARCHAR(50)
);
    
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_orders_dataset.CSV' 
INTO TABLE orders_stage
fields terminated by ',' 
enclosed by '"' 
lines terminated by '\n'
ignore 1 rows; 

SELECT * FROM orders_stage; 

-- products table 

CREATE TABLE products_stage (
    product_id VARCHAR(100),
    product_category_name VARCHAR(100),
    product_name_length VARCHAR(50),
    product_description_length VARCHAR(50),
    product_photos_qty VARCHAR(50),
    product_weight_g VARCHAR(50),
    product_length_cm VARCHAR(50),
    product_height_cm VARCHAR(50),
    product_width_cm VARCHAR(50)
);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_products_dataset.csv'
INTO TABLE products_stage 
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"' 
LINES TERMINATED BY '\n' 
IGNORE 1 ROWS;  

-- sellers table 
CREATE TABLE sellers (
	seller_id varchar(50), 
    seller_zip_code_prefix varchar(50), 
    seller_city varchar(50), 
    sellar_state char(2));

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_sellers_dataset.csv'
INTO TABLE sellers 
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"' 
LINES TERMINATED BY '\n' 
IGNORE 1 ROWS; 

-- product_category table 

CREATE TABLE product_category (
	product_category_name  varchar(50), 
    product_category_name_english varchar(50) ); 
    
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/product_category_name_translation.csv' 
INTO TABLE product_category 
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"' 
LINES TERMINATED BY '\n' 
IGNORE 1 ROWS;  

