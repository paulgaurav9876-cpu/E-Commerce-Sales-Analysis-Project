create database E_Commerce_Sales_Analysis;
use E_Commerce_Sales_Analysis;

CREATE TABLE Customers(
	customer_id VARCHAR(100),
    customer_unique_id VARCHAR(100),
    customer_zip_code_prefix VARCHAR(5),
    customer_city VARCHAR(50),
    customer_state VARCHAR (2)
);

SHOW VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 1;

-- LOAD DATA LOCAL INFILE "C:/Users/paulg/OneDrive/Desktop/Portfolio Projects/E-Commerce Sales Analysis Material/olist_customers_dataset.csv"
-- INTO TABLE customers
-- FIELDS TERMINATED BY ','
-- ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS;

SELECT customer_id, 
COUNT(*) FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT customer_id
FROM customers
WHERE customer_id IS NULL;

ALTER TABLE customers
ADD PRIMARY KEY (customer_id);

SELECT COUNT(*)
FROM customers
WHERE customer_city <> TRIM(customer_city);

--- ------------------------------------XXXXXXXXXXXXXXXXXXXX------------------------------------------------------------

CREATE TABLE Orders(
	order_id VARCHAR(32),
	customer_id VARCHAR(32),
	order_status VARCHAR(10),
	order_purchase_timestamp VARCHAR(30),
	order_approved_at VARCHAR(30),
	order_delivered_carrier_date VARCHAR(30),
	order_delivered_customer_date VARCHAR(30),
	order_estimated_delivery_date VARCHAR(30)
);

-- LOAD DATA LOCAL INFILE "C:/Users/paulg/OneDrive/Desktop/Portfolio Projects/E-Commerce Sales Analysis Material/olist_orders_dataset.csv"
-- INTO TABLE orders
-- FIELDS TERMINATED BY ','
-- ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS;

SELECT COUNT(*) FROM orders;

SELECT order_id,
count(*)
FROM orders
GROUP BY order_id
HAVING COUNT(*)>1;

ALTER TABLE orders
ADD PRIMARY KEY (order_id);

--- ------------------------------------XXXXXXXXXXXXXXXXXXXX------------------------------------------------------------

CREATE TABLE Order_Items (
	order_id VARCHAR(32),
    order_item_id INT,
    product_id VARCHAR(32),
    seller_id VARCHAR(32),
	shipping_limit_date DATETIME,
    price DECIMAL(10, 2),
    freight_value DECIMAL(10, 2)
);

-- LOAD DATA LOCAL INFILE "C:/Users/paulg/OneDrive/Desktop/Portfolio Projects/E-Commerce Sales Analysis Material/olist_order_items_dataset.csv"
-- INTO TABLE order_items
-- FIELDS TERMINATED BY ','
-- ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS;

SELECT order_id,
COUNT(order_item_id)
FROM order_items
GROUP BY order_id
HAVING COUNT(order_item_id)>10;

ALTER TABLE order_items
ADD PRIMARY KEY (order_id, order_item_id);

SELECT order_id, order_item_id, COUNT(*)
FROM order_items
GROUP BY order_id, order_item_id
HAVING COUNT(*) > 1;

--- ------------------------------------XXXXXXXXXXXXXXXXXXXX------------------------------------------------------------

CREATE TABLE Order_Payment (
	order_id VARCHAR(32),
    payment_sequential INT,
    payment_type VARCHAR(11),
    payment_installments INT,
    payment_value DECIMAL(10, 2)
);

-- LOAD DATA LOCAL INFILE "C:/Users/paulg/OneDrive/Desktop/Portfolio Projects/E-Commerce Sales Analysis Material/olist_order_payments_dataset.csv"
-- INTO TABLE order_payment
-- FIELDS TERMINATED BY ','
-- ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS;

SELECT order_id, payment_sequential, COUNT(*)
FROM order_payment
GROUP BY order_id, payment_sequential
HAVING COUNT(*) > 1;

ALTER TABLE order_payment
ADD PRIMARY KEY (order_id, payment_sequential);

--- ------------------------------------XXXXXXXXXXXXXXXXXXXX------------------------------------------------------------

CREATE TABLE Order_Reviews(
	review_id VARCHAR(32),
    order_id VARCHAR(32),
    review_score INT,
    review_comment_title VARCHAR(100),
    review_comment_message TEXT,
    review_creation_date VARCHAR(30),
    review_answer_timestamp VARCHAR(30)
);

-- LOAD DATA LOCAL INFILE "C:/Users/paulg/OneDrive/Desktop/Portfolio Projects/E-Commerce Sales Analysis Material/olist_order_reviews_dataset.csv"
-- INTO TABLE order_reviews
-- FIELDS TERMINATED BY ','
-- ENCLOSED BY '"'
-- ESCAPED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS;

SELECT order_id, review_id, COUNT(*) FROM order_reviews
GROUP BY order_id, review_id
HAVING COUNT(*)>1;

ALTER TABLE order_reviews
ADD PRIMARY KEY(order_id, review_id);

SELECT MAX(char_length(review_comment_message)) FROM order_reviews;

SELECT COUNT(*)
FROM order_reviews
WHERE review_comment_message <> TRIM(review_comment_message);

SELECT COUNT(*)
FROM order_reviews
WHERE review_comment_title <> TRIM(review_comment_title);

--- ------------------------------------XXXXXXXXXXXXXXXXXXXX------------------------------------------------------------

CREATE TABLE Products(
	product_id VARCHAR(32),
    product_category_name VARCHAR(100),
    product_name_lenght INT,
    product_description_lenght INT,
    product_photos_qty INT,
    product_weight_g INT,
    product_length_cm DECIMAL(10,2),
    product_height_cm DECIMAL(10, 2),
    product_width_cm DECIMAL(10, 2)
);

-- LOAD DATA LOCAL INFILE "C:/Users/paulg/OneDrive/Desktop/Portfolio Projects/E-Commerce Sales Analysis Material/olist_products_dataset.csv"
-- INTO TABLE products
-- FIELDS TERMINATED BY ','
-- ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS;

SELECT product_id, COUNT(*) FROM products
GROUP BY product_id
HAVING COUNT(*)>1;

ALTER TABLE products
ADD PRIMARY KEY(product_id);

--- ------------------------------------XXXXXXXXXXXXXXXXXXXX------------------------------------------------------------

CREATE TABLE translated_product_category_name(
	product_category_name VARCHAR(100),
	product_category_name_english VARCHAR(100)
);

-- LOAD DATA LOCAL INFILE "C:/Users/paulg/OneDrive/Desktop/Portfolio Projects/E-Commerce Sales Analysis Material/product_category_name_translation.csv"
-- INTO TABLE translated_product_category_name
-- FIELDS TERMINATED BY ','
-- ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS;

SELECT product_category_name, COUNT(*)
FROM translated_product_category_name
GROUP BY product_category_name
HAVING COUNT(*)>1;

ALTER TABLE translated_product_category_name
ADD PRIMARY KEY(product_category_name);

--- ------------------------------------XXXXXXXXXXXXXXXXXXXX------------------------------------------------------------

CREATE TABLE seller_details(
	seller_id VARCHAR(32),
    seller_zip_code_prefix VARCHAR(5),
    seller_city VARCHAR(50),
    seller_state VARCHAR(2)
);

-- LOAD DATA LOCAL INFILE "C:/Users/paulg/OneDrive/Desktop/Portfolio Projects/E-Commerce Sales Analysis Material/olist_sellers_dataset.csv"
-- INTO TABLE seller_details
-- FIELDS TERMINATED BY ','
-- ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS;

SELECT seller_id, COUNT(*)
FROM seller_details
GROUP BY seller_id
HAVING COUNT(*)>1;

ALTER TABLE seller_details
ADD PRIMARY KEY(seller_id);

--- ------------------------------------XXXXXXXXXXXXXXXXXXXX------------------------------------------------------------

CREATE TABLE seller_geolocation (
    geolocation_zip_code_prefix VARCHAR(5),
    geolocation_lat DECIMAL(10,6),
    geolocation_lng DECIMAL(10,6),
    geolocation_city VARCHAR(50),
    geolocation_state VARCHAR(2)
);

-- LOAD DATA LOCAL INFILE "C:/Users/paulg/OneDrive/Desktop/Portfolio Projects/E-Commerce Sales Analysis Material/olist_geolocation_dataset.csv"
-- INTO TABLE seller_geolocation
-- FIELDS TERMINATED BY ','
-- ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS;

--- ------------------------------------XXXXXXXXXXXXXXXXXXXX------------------------------------------------------------

SELECT o.customer_id
	   from orders o
       left join customers c
       on o.customer_id = c.customer_id
       where c.customer_id IS NULL;
       
SELECT COUNT(*)
FROM orders
WHERE order_delivered_carrier_date IS NULL;

SELECT COUNT(*) FROM ORDERS;

UPDATE orders
SET order_approved_at = NULL
WHERE order_approved_at = '';



SHOW COLUMNS FROM orders;
ALTER TABLE orders
MODIFY order_purchase_timestamp DATETIME NULL,
MODIFY order_delivered_carrier_date DATETIME NULL,
MODIFY order_delivered_customer_date DATETIME NULL,
MODIFY order_estimated_delivery_date DATETIME NULL,
MODIFY order_approved_at DATETIME NULL;
;
DESCRIBE orders;

ALTER TABLE orders
ADD CONSTRAINT fk_orders_customer
FOREIGN KEY (customer_id)
REFERENCES customers(customer_id);

SELECT oi.order_id
FROM order_items oi
LEFT JOIN orders o
ON o.order_id = oi.order_id
WHERE o.order_id IS NULL;

ALTER TABLE order_items
ADD CONSTRAINT fk_order_items_order
FOREIGN KEY (order_id)
REFERENCES orders(order_id);

SHOW CREATE TABLE order_items;

SELECT * FROM order_payment LIMIT 20;

SELECT op.order_id
FROM order_payment op
LEFT JOIN orders o
ON op.order_id = o.order_id
WHERE o.order_id IS NULL;

ALTER TABLE order_payment
ADD CONSTRAINT fk_payment_order
FOREIGN KEY (order_id)
REFERENCES orders(order_id);

SHOW CREATE TABLE order_payment;

SELECT * FROM order_reviews LIMIT 10;

SELECT ore.order_id
FROM order_reviews ore
LEFT JOIN orders o
ON ore.order_id = o.order_id
WHERE o.order_id IS NULL;

ALTER TABLE order_reviews
ADD CONSTRAINT fk_order_reviews
FOREIGN KEY (order_id)
REFERENCES orders(order_id);

ALTER TABLE order_reviews
MODIFY review_creation_date DATETIME NULL,
MODIFY review_answer_timestamp DATETIME NULL;
DESCRIBE order_reviews;

SELECT oi.product_id
FROM order_items oi
LEFT JOIN products p
ON oi.product_id = p.product_id
WHERE p.product_id IS NULL;

ALTER TABLE order_items
ADD CONSTRAINT fk_order_items_products
FOREIGN KEY (product_id)
REFERENCES products(product_id);

SELECT tp.product_category_name
FROM translated_product_category_name tp
LEFT JOIN products p
ON tp.product_category_name = p.product_category_name
WHERE p.product_category_name IS NULL;
  
SELECT p.product_category_name, COUNT(*) AS product_count
FROM products p
LEFT JOIN translated_product_category_name tp
    ON p.product_category_name = tp.product_category_name
WHERE p.product_category_name IS NOT NULL
  AND tp.product_category_name IS NULL
GROUP BY p.product_category_name
ORDER BY product_count DESC;

SELECT p.product_category_name, tp.product_category_name_english
FROM products p
LEFT JOIN translated_product_category_name tp
ON P.product_category_name = tp.product_category_name
WHERE p.product_category_name IN (
    'pc_gamer',
    'portateis_cozinha_e_preparadores_de_alimentos'
)
;

UPDATE products
SET product_category_name = NULL
WHERE product_category_name = '';

SELECT sg.geolocation_zip_code_prefix, sd.seller_zip_code_prefix,  COUNT(*)
FROM seller_geolocation sg
JOIN seller_details sd
ON sg.geolocation_zip_code_prefix=sd.seller_zip_code_prefix
GROUP BY sg.geolocation_zip_code_prefix, sd.seller_zip_code_prefix
HAVING COUNT(*) > 1;

SELECT * FROM seller_details LIMIT 10;

SELECT oi.seller_id
FROM order_items oi
LEFT JOIN seller_details sd
ON oi.seller_id = sd.seller_id
WHERE sd.seller_id IS NULL;
SHOW CREATE TABLE order_items;

ALTER TABLE order_items
ADD CONSTRAINT fk_order_items_seller
FOREIGN KEY (seller_id)
REFERENCES seller_details(seller_id);

-- ================================================================ 
-- DATA CLEANING (Customers Table)
-- ================================================================ 

SELECT *
FROM customers
WHERE LENGTH(customer_id) <> LENGTH(TRIM(customer_id)) OR
	  LENGTH(customer_unique_id) <> LENGTH(TRIM(customer_unique_id)) OR
      LENGTH(customer_zip_code_prefix) <> LENGTH(TRIM(customer_zip_code_prefix)) OR
      LENGTH(customer_city) <> LENGTH(TRIM(customer_city)) OR
      LENGTH(customer_state) <> LENGTH(TRIM(customer_state));
      
SELECT 
* FROM customers
WHERE customer_id IS NULL
OR customer_city IS NULL
OR customer_state IS NULL
OR customer_unique_id IS NULL
OR customer_zip_code_prefix IS NULL;

SELECT customer_id, COUNT(*)
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT *
FROM customers
WHERE customer_unique_id IN
	(
	SELECT customer_unique_id
	FROM customers
	GROUP BY customer_unique_id
	HAVING COUNT(customer_unique_id) > 15
	);

-- ================================================================ 
-- DATA CLEANING (Orders Table)
-- ================================================================ 

SELECT customer_id, COUNT(*)
FROM orders
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT *
FROM orders
WHERE customer_id <> TRIM(customer_id)
OR order_status <> TRIM(order_status)
;

SELECT *
FROM orders
WHERE order_id IS NULL 
OR customer_id IS NULL
OR order_status IS NULL
OR order_purchase_timestamp IS NULL
OR order_approved_at  IS NULL
OR order_delivered_carrier_date IS NULL
OR order_delivered_customer_date IS NULL
OR order_estimated_delivery_date IS NULL;

SELECT order_status, COUNT(*) AS Total_Orders
FROM orders
GROUP BY order_status;

SELECT * FROM orders
WHERE order_status = 'delivered';

-- Orders that were delivered

SELECT *
FROM orders
WHERE order_status = 'unavailabl';

ALTER TABLE orders
MODIFY order_status VARCHAR(20);

UPDATE orders
SET order_status = 'unavailable'
WHERE order_status = 'unavailabl';

SELECT *
FROM orders
	WHERE order_status = 'unavailable';

SELECT *
FROM orders
	WHERE order_status = 'unavailable'
	AND(order_delivered_carrier_date IS NOT NULL
	OR order_delivered_customer_date IS NOT NULL) ;
    
-- Data Quality Check:
-- Unavailable orders have no actual delivery timestamps,
-- which is consistent with their order status.


SELECT * FROM orders 
WHERE order_status = 'shipped' 
LIMIT 2000;

-- Orders that reached the shipped stage


UPDATE orders
SET order_status = 'cancelled'
WHERE order_status = 'canceled';

-- Orders that were marked as cancelled 

-- Data Quality Finding :-
-- 	During data validation, some orders marked as CANCELED were found to contain delivery timestamps. 
-- 	These records were retained because the underlying reason for the inconsistency could not be established from the available data. 
-- 	They were flagged as potential data-quality anomalies rather than removed.


SELECT * FROM  orders
WHERE order_status = 'cancelled' 
AND order_delivered_customer_date IS NULL;

-- Orders that were cancelled without a delivery timestamp


SELECT * FROM  orders
WHERE order_status = 'cancelled' 
AND order_delivered_customer_date IS NOT NULL;

-- Canceled Orders containing a delivery timestamp

-- Data Quality Observation: 
-- 	A subset of cancelled orders contains delivery information, 
--  indicating a potential inconsistency between order status and delivery timestamps.


SELECT order_status, COUNT(*) AS Order_Count
FROM orders
GROUP BY order_status;

-- ================================================================
-- DATA CLEANING (Order Items)
-- ================================================================

SELECT order_id, COUNT(*)
FROM order_items
GROUP BY order_id
HAVING COUNT(*)>10;

SELECT *
FROM order_items
WHERE order_id = '1b15974a0141d54e36626dca3fdc731a';

SELECT *
FROM order_items
WHERE order_id IS NULL
OR order_item_id IS NULL
OR product_id IS NULL
OR seller_id IS NULL
OR shipping_limit_date IS NULL
OR price IS NULL
OR freight_value IS NULL;

SELECT * 
FROM order_items
WHERE price<0
OR freight_value<0;

DESCRIBE order_items;

SELECT 
    order_id,
    order_item_id,
    price,
    freight_value,
    (price + freight_value) AS total_item_cost
FROM order_items;

-- Data Validation:
-- Checked for NULL values, duplicate order-item combinations,
-- invalid prices/freight values, and date inconsistencies.
-- No significant data-quality issues were identified.

select 
o.order_status,
oi.freight_value
from order_items oi
join orders o
on oi.order_id = o.order_id
where oi.freight_value <= 0;

select 
*
from order_items oi
join orders o
on oi.order_id = o.order_id
where oi.freight_value <= 0
AND o.order_status <> 'delivered';

-- Data Quality Finding:

-- 381 delivered orders and 2 shipped orders have freight_value = 0. The records were retained because
-- 0 freight may represent a valid business scenario such as free shipping.

-- ================================================================ 
-- DATA CLEANING (Order Payment)
-- ================================================================ 

SELECT * FROM order_payment LIMIT 10;

SELECT *
FROM order_payment
WHERE order_id IS NULL
	OR payment_sequential IS NULL
	OR payment_type IS NULL
	OR payment_installments IS NULL
	OR payment_value IS NULL;

SELECT
    order_id,
    payment_sequential,
    payment_type,
    payment_installments,
    payment_value,
    COUNT(*) AS duplicate_count
FROM order_payment
GROUP BY
    order_id,
    payment_sequential,
    payment_type,
    payment_installments,
    payment_value
HAVING COUNT(*) > 1;

SELECT payment_type, COUNT(*) AS Total
FROM order_payment
GROUP BY payment_type
ORDER BY Total DESC;

SELECT *
FROM order_payment
WHERE order_id IN(
		SELECT order_id
		FROM order_payment
		WHERE payment_value = 0
        )
ORDER BY order_id ;

-- Data Quality Finding:
-- 9 payment records were found with payment_value = 0.
-- Zero-value records were observed primarily for voucher and
-- not_defined payment types. These records were retained because
-- the dataset does not provide sufficient business context to
-- classify them as invalid.


SELECT 
    op.order_id,
    op.payment_sequential,
    op.payment_type,
    op.payment_installments,
    op.payment_value
FROM order_payment op
WHERE op.order_id IN (
    '1a5710839469cb047d8f876acc9ba2d',
    '744bade1fc9ff3f31d860ace076d422'
)
ORDER BY op.order_id, op.payment_sequential;

SELECT *
FROM order_payment
WHERE payment_installments <= 0;

SELECT 
    op.order_id,
    op.payment_sequential,
    op.payment_type,
    op.payment_installments,
    op.payment_value,
    o.order_status
FROM order_payment op
LEFT JOIN orders o
    ON op.order_id = o.order_id
WHERE op.payment_installments = 0;

-- Data Quality Finding:
-- Two delivered orders were found with credit-card payments
-- having payment_installments = 0.
-- Both records have payment_sequential = 2 and valid payment values.
-- The records were retained and flagged as potential data-quality anomalies.


SELECT
    payment_installments,
    COUNT(*) AS Total
FROM order_payment
GROUP BY payment_installments
ORDER BY payment_installments;

SELECT payment_sequential, COUNT(*) AS Total
FROM order_payment
GROUP BY payment_sequential
ORDER BY Total DESC;

SELECT payment_type, COUNT(*)
FROM order_payment
GROUP BY payment_type
;

SELECT *
FROM order_payment
WHERE payment_type = 'not_defined';

SELECT 
op.order_id,
o.order_id,
o.order_purchase_timestamp,
o.order_approved_at,
o.order_status,
op.payment_type,
op.payment_value
FROM order_payment op
LEFT JOIN orders o
ON op.order_id = o.order_id
WHERE op.payment_type = 'not_defined'
GROUP BY 
op.order_id,
o.order_id,
o.order_status,
op.payment_type,
op.payment_value;

-- Data Validation Observation:
-- Three orders with an undefined payment type and zero payment value
-- were found to have a canceled order status.
-- These records were retained as they may represent orders cancelled
-- before any payment was recorded.
    
    
SELECT order_id
FROM order_payment
GROUP BY order_id
HAVING MIN(payment_sequential) > 1;

-- Data Quality Finding:

-- 80 orders were identified where the minimum payment_sequential was greater than 1,
-- indicating that payment_squential = 1 was missing from the available records .

-- These records were retained and flagged as potential data-quality anomalies.
-- The dataset doesn't provide enough information to determine why the first 
-- payment sequence is missing.

-- ================================================================ 
-- DATA CLEANING (Order Reviews)
-- ================================================================ 

SELECT 
    review_id,
    order_id,
    review_score,
    review_comment_title,
    review_comment_message
FROM order_reviews
WHERE review_comment_title IS NULL
  ;

SELECT 
review_id,
order_id,
review_score,
review_comment_title,
review_comment_message,
review_creation_date,
review_answer_timestamp,
COUNT(*) AS Duplicate_Count
FROM order_reviews
GROUP BY 
review_id,
order_id,
review_score,
review_comment_title,
review_comment_message,
review_creation_date,
review_answer_timestamp
HAVING COUNT(*) > 1;

SELECT *
FROM order_reviews
WHERE review_id IN (
    SELECT review_id
    FROM order_reviews
    GROUP BY review_id
    HAVING COUNT(*) > 1
)
ORDER BY review_id;

SELECT
    review_id,
    review_score,
    review_comment_title,
    review_comment_message,
    review_creation_date,
    review_answer_timestamp,
    COUNT(*) AS occurrence_count,
    COUNT(DISTINCT order_id) AS different_orders
FROM order_reviews
GROUP BY
    review_id,
    review_score,
    review_comment_title,
    review_comment_message,
    review_creation_date,
    review_answer_timestamp
HAVING COUNT(*) > 1
ORDER BY review_id;

-- Data Quality Finding:

-- 789 review records were identified where the same review information 
-- (review_id, review_score, review_comment_title, review_comment_message,review_creation_date, and review_answer_timestamp)
-- is associated with different order_id values. 
-- These records were retained because there insufficient evidence to determine which order association is incorrect.
-- The records were flagged as potential data-quality anomalies.

SELECT *
FROM order_reviews
WHERE review_id IS NULL 
OR  review_score IS NULL
OR review_comment_title IS NULL
OR review_comment_message IS NULL
OR review_creation_date IS NULL
OR review_answer_timestamp IS NULL;

SELECT review_comment_title, COUNT(*)
FROM order_reviews
WHERE review_comment_title = ''
GROUP BY review_comment_title;

SELECT review_comment_message, COUNT(*)
FROM order_reviews
WHERE review_comment_message = ''
GROUP BY review_comment_message;

SELECT *
FROM order_reviews
WHERE TRIM(review_comment_title) = ''
AND review_comment_title <> '';

UPDATE order_reviews
SET review_comment_title = NULL
WHERE TRIM(review_comment_title) = ''
AND review_comment_title <> '';

SELECT *
FROM order_reviews
WHERE review_comment_title IS NULL;

SELECT *
FROM order_reviews
WHERE TRIM(review_comment_message) = ''
AND review_comment_message <> '';

UPDATE order_reviews
SET review_comment_message = NULL
WHERE TRIM(review_comment_message) = ''
AND review_comment_message <> '';

SELECT *
FROM order_reviews
WHERE review_comment_message IS NULL;

SELECT * FROM order_reviews
WHERE review_score NOT BETWEEN 1 AND 5;

SELECT review_score, COUNT(*)
FROM order_reviews
GROUP BY review_score
ORDER BY review_score DESC
;

-- ================================================================ 
-- DATA CLEANING (Products)
-- ================================================================ 

ALTER TABLE products
RENAME COLUMN product_name_lenght TO product_name_length,
RENAME COLUMN product_description_lenght TO product_description_length,
RENAME COLUMN product_weight_g TO product_weight_gm;

SELECT *
FROM products
WHERE product_category_name IS NULL
OR product_description_length IS NULL
OR product_height_cm IS NULL
OR product_id IS NULL
OR product_length_cm IS NULL
OR product_name_length IS NULL
OR product_photos_qty IS NULL
OR product_weight_gm IS NULL
OR product_width_cm IS NULL;

SELECT COUNT(DISTINCT p.product_id) AS Products_With_NULL_Category
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
WHERE p.product_category_name IS NULL;

-- Data Quality Finding:
-- 610 products have NULL product_category_name values.
-- All 610 products are referenced in order_items.
-- The records were retained because they are associated with actual orders.
-- Product category was left NULL because the actual category could not 
-- be determined from the available data.


SELECT product_id, COUNT(*)
FROM products
GROUP BY product_id
HAVING COUNT(*) > 1;

SELECT 
	product_category_name,
	product_description_length,
	product_height_cm ,
	product_id ,
	product_length_cm ,
	product_name_length ,
	product_photos_qty ,
	product_weight_g ,
	product_width_cm,
	COUNT(*)
FROM products
GROUP BY 
	product_category_name,
	product_description_length,
	product_height_cm ,
	product_id ,
	product_length_cm ,
	product_name_length ,
	product_photos_qty ,
	product_weight_g ,
	product_width_cm
HAVING COUNT(*) > 1;

SELECT *
FROM products
WHERE LENGTH(product_category_name) <> LENGTH(TRIM(product_category_name));

SELECT *
FROM products
WHERE product_category_name IS NOT NULL
AND(product_length_cm <= 0
OR product_description_length <= 0
OR product_photos_qty <= 0
OR product_name_length <= 0
OR product_weight_gm <= 0
OR product_height_cm <= 0
OR product_width_cm <= 0);


SELECT COUNT(DISTINCT P.product_id) AS Problematic_Products
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
WHERE product_category_name IS NOT NULL
AND(p.product_length_cm <= 0
OR p.product_description_length <= 0
OR p.product_photos_qty <= 0
OR p.product_name_length <= 0
OR p.product_weight_gm <= 0
OR p.product_height_cm <= 0
OR p.product_width_cm <= 0);


-- DATA-QUALITY FINDING :

-- 5 products contain zero values in one or more product attributes.
-- These are treated as potential data-quality anomalies.
-- The products are retained in this project because they are associated with actual orders.

-- ================================================================ 
-- DATA CLEANING (Seller Details)
-- ================================================================

SELECT *
FROM seller_details
WHERE seller_id IS NULL
	OR seller_city IS NULL
    OR seller_state IS NULL
    OR seller_zip_code_prefix IS NULL;
    
SELECT 
	seller_id,
    seller_city,
    seller_state,
    seller_zip_code_prefix,
    COUNT(*)
FROM seller_details
GROUP BY
	seller_id,
    seller_city,
    seller_state,
    seller_zip_code_prefix
HAVING COUNT(*) > 1;

SELECT seller_id, COUNT(*)
FROM seller_details
GROUP BY seller_id
HAVING COUNT(*) > 1;

SELECT *
FROM seller_details
WHERE LENGTH(seller_zip_code_prefix) <> 5
	OR seller_zip_code_prefix NOT REGEXP '^[0-9]+$';

SELECT *
FROM seller_details
WHERE LENGTH(seller_city) <> LENGTH(TRIM(seller_city));

SELECT *
FROM seller_details
WHERE LENGTH(seller_state) <> 2
OR seller_state NOT REGEXP '^[A-Z]+$';

-- ================================================================ 
-- DATA CLEANING (Seller Geolocation)
-- ================================================================

SELECT * FROM seller_geolocation limit 10;

SELECT *
FROM seller_geolocation
WHERE geolocation_city IS NULL
OR geolocation_lat IS NULL
OR geolocation_lng IS NULL
OR geolocation_state IS NULL
OR geolocation_zip_code_prefix IS NULL;

SELECT geolocation_city, COUNT(*) AS City_Count
FROM seller_geolocation
GROUP BY geolocation_city
ORDER BY geolocation_city;

SELECT *
FROM seller_geolocation
WHERE geolocation_city IS NULL
   OR TRIM(geolocation_city) = '';
   
SELECT geolocation_city, COUNT(*) AS City_Count
FROM seller_geolocation
WHERE geolocation_city <> TRIM(geolocation_city)
GROUP BY geolocation_city
ORDER BY City_Count DESC;

UPDATE seller_geolocation
SET geolocation_city = TRIM(geolocation_city)
WHERE geolocation_city <> TRIM(geolocation_city);

SELECT geolocation_city, COUNT(*)
FROM seller_geolocation
GROUP BY geolocation_city
HAVING COUNT(*) > 1;

SELECT geolocation_city, COUNT(*) AS City_Count
FROM seller_geolocation
WHERE geolocation_city NOT REGEXP '^[a-zA-Z]'
GROUP BY geolocation_city
ORDER BY City_Count DESC;

SELECT geolocation_city, COUNT(*) AS City_Count
FROM seller_geolocation
WHERE geolocation_city REGEXP '^[[:punct:]]'
GROUP BY geolocation_city
ORDER BY City_Count DESC;

SELECT *
FROM seller_geolocation
WHERE geolocation_city IN ('...arraial do cabo', '* cidade');

SELECT *
FROM seller_geolocation
WHERE geolocation_zip_code_prefix = 81470;

SELECT *
FROM seller_geolocation
WHERE geolocation_zip_code_prefix = 28930;

UPDATE seller_geolocation
SET geolocation_city = 'arraial do cabo'
WHERE geolocation_city = '...arraial do cabo'
AND geolocation_zip_code_prefix = '28930';

UPDATE seller_geolocation
SET geolocation_city = 'curitiba'
WHERE geolocation_city = '* cidade'
AND geolocation_zip_code_prefix = '81470';

SELECT *
FROM seller_geolocation
WHERE geolocation_lat NOT BETWEEN -90 AND 90;

SELECT *
FROM seller_geolocation
WHERE geolocation_lng NOT BETWEEN -180 AND 180;

SELECT *
FROM seller_geolocation
WHERE geolocation_zip_code_prefix < 0;

-- ================================================================ 
-- DATA CLEANING (TRANSLATED_PRODUCT_CATEGORY_NAME)
-- ================================================================

SELECT * FROM translated_product_category_name;

SELECT 
product_category_name, 
product_category_name_english, 
COUNT(*) AS Duplicate_Count
FROM translated_product_category_name
GROUP BY 
	 product_category_name, 
	 product_category_name_english
HAVING COUNT(*) > 1;

SELECT *
FROM translated_product_category_name
WHERE product_category_name <> TRIM(product_category_name);

SELECT *
FROM translated_product_category_name
WHERE product_category_name_english <> TRIM(product_category_name_english);

SELECT product_category_name, COUNT(DISTINCT product_category_name_english) AS English_Variations
FROM translated_product_category_name
GROUP BY product_category_name
HAVING COUNT(DISTINCT product_category_name_english) > 1;

SELECT product_category_name_english, COUNT(DISTINCT product_category_name) AS Portugese_Variations
FROM translated_product_category_name
GROUP BY product_category_name_english
HAVING COUNT(DISTINCT product_category_name) > 1;

--- ============================================================
------ KPI ANALYSIS
--- ============================================================

------------------------- 💰 SALES ANALYSIS -------------------------


-- 💰 Total Sales revenue generated from successfully delivered orders

SELECT 
SUM(oi.price) AS Total_Revenue
FROM order_items oi
JOIN orders o
ON oi.order_id = o.order_id
WHERE o.order_status = "delivered" ;

-- 💰 Average order values of the customers from successfully delivered orders

SELECT 
ROUND(AVG(Order_Value), 2) AS Average_Order_Value
FROM ( 
	SELECT
	oi.order_id,
	SUM(oi.price) AS Order_Value
	FROM order_items oi
	JOIN orders o
	ON oi.order_id = o.order_id
	WHERE o.order_status = 'delivered'
	GROUP BY o.order_id ) AS order_totals ;

-- Total Products Sold

SELECT 
COUNT(oi.product_id) AS Total_Products_Sold 
FROM order_items oi
JOIN orders o
ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
;

-- Total Unique Products Sold

SELECT 
COUNT(DISTINCT oi.product_id) AS Total_Unique_Products_Sold
FROM order_items oi
JOIN orders o
ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
;

-- 💰 Overall Freight Cost

SELECT SUM(oi.freight_value) AS Freight_Cost
FROM order_items oi
JOIN orders o
ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered';

-- 💰 Overall freight cost as a percentage of Total Revenue

SELECT 
    ROUND(
        SUM(oi.freight_value) / SUM(oi.price) * 100,
        2
    ) AS Freight_Cost_Percentage
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered';

WITH order_freight AS (
    SELECT
        order_id,
        SUM(freight_value) AS Total_Freight_Cost
    FROM order_items
    GROUP BY order_id
),
order_payments AS (
    SELECT
        order_id,
        SUM(payment_value) AS Total_Payment_Value
    FROM order_payment
    GROUP BY order_id
)
SELECT
    o.order_id,
    ofe.Total_Freight_Cost,
    op.Total_Payment_Value,
    ROUND(
        ofe.Total_Freight_Cost * 100.0 /
        NULLIF(op.Total_Payment_Value, 0),
        2
    ) AS Freight_Cost_Percentage
FROM orders o
JOIN order_freight ofe
    ON o.order_id = ofe.order_id
JOIN order_payments op
    ON o.order_id = op.order_id
WHERE o.order_status = 'delivered'
ORDER BY Freight_Cost_Percentage DESC;


---------------------- 👥 CUSTOMERS ANALYSIS ----------------------


-- 👥 Total Customers

SELECT COUNT(DISTINCT customer_unique_id) AS Total_Customers
FROM customers;

-- 👥 Repeat Customers

SELECT COUNT(*) AS Repeat_Customers
	FROM(
		SELECT COUNT(c.customer_unique_id) AS Repeat_Customers
		FROM customers c
		JOIN orders o
		ON c.customer_id = o.customer_id
		GROUP BY c.customer_unique_id
		HAVING COUNT(c.customer_unique_id) > 1
        ) AS repeat_customers
;

-- 👥 Average Orders per (AOV) Customer

SELECT 
		ROUND(AVG(Total_Orders), 2) AS Average_Orders_Per_Customer
FROM (
		SELECT
			c.customer_unique_id,
			COUNT(o.order_id) AS Total_Orders
        FROM customers c
        JOIN orders o
			ON c.customer_id = o.customer_id
        WHERE o.order_status = 'delivered'
        GROUP BY c.customer_unique_id
) AS customer_orders ;


---------------------- 📦 ORDERS ANALYSIS ----------------------


-- 📦 Orders by Status

SELECT order_status, COUNT(order_id) AS COUNT
FROM orders
GROUP BY order_status
ORDER BY COUNT DESC;

-- 📦 Delivered Orders
 
SELECT COUNT(*) AS Delivered_Orders
FROM orders
WHERE order_status = 'delivered';

-- 📦 Cancelled Orders

SELECT COUNT(*) AS Cancelled_Orders
FROM orders
WHERE order_status = 'cancelled';

-- 🚚 Average Delivery Time in days

SELECT ROUND(AVG(Delivery_Time), 2) AS Average_Delivery_Time_Days
FROM (
		SELECT TIMESTAMPDIFF(DAY, order_purchase_timestamp, order_delivered_customer_date) AS Delivery_Time
        FROM orders
        WHERE order_status = 'delivered'
) AS delivery_time ;

-- 🚚 Delivery Perfomance Classification

SELECT
	order_id,
	order_delivered_customer_date,
	order_estimated_delivery_date,
    CASE 
		WHEN order_delivered_customer_date <= order_estimated_delivery_date
			THEN 'On Time Delivery'
		WHEN order_delivered_customer_date > order_estimated_delivery_date
			THEN 'Late Delivery'
	END AS Delivery_Perfomance
FROM orders
WHERE order_status = 'delivered'
	AND order_delivered_customer_date IS NOT NULL
    AND order_estimated_delivery_date IS NOT NULL ;

-- 🚚 Delivery Performance: On-Time Delivery vs Late Delivery Summary

SELECT
    CASE 
		WHEN order_delivered_customer_date <= order_estimated_delivery_date
			THEN 'On Time Delivery'
		WHEN order_delivered_customer_date > order_estimated_delivery_date
			THEN 'Late Delivery'
	END AS Delivery_Perfomance,
		COUNT(*) AS Order_Count
FROM orders
WHERE order_status = 'delivered'
	AND order_delivered_customer_date IS NOT NULL
    AND order_estimated_delivery_date IS NOT NULL 
    GROUP BY Delivery_Perfomance ;

---------------------- 🛍️ PRODUCTS ANALYSIS ----------------------

-- 	🛍️ Top Product Categories by Revenue

WITH Category_Revenue AS 
	(
	SELECT p.product_category_name, 
    SUM(oi.price) AS Revenue
	FROM products p
	JOIN order_items oi
		ON p.product_id = oi.product_id
	JOIN orders o
		ON o.order_id = oi.order_id
	WHERE o.order_status = 'delivered'
	GROUP BY p.product_category_name
) 
SELECT 
	product_category_name,
    Revenue,
    ROUND(
		Revenue / SUM(Revenue) OVER() * 100,
        2
	) AS Revenue_Percentage
FROM Category_Revenue
ORDER BY Revenue_Percentage DESC ;
    
    ;

-- 🛍️ Top Product Categories by Orders

SELECT p.product_category_name, COUNT(DISTINCT o.order_id) AS Category_Orders
FROM products p
JOIN order_items oi
	ON oi.product_id = p.product_id
JOIN orders o
	ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY p.product_category_name
ORDER BY Category_Orders DESC
LIMIT 10;

-- 🛍️ Top Products by Revenue

SELECT p.product_id, SUM(oi.price) AS Revenue_Generated
FROM orders o
JOIN order_items oi
	ON oi.order_id = o.order_id
JOIN products p
	ON oi.product_id = p.product_id
WHERE o.order_status = 'delivered'
GROUP BY p.product_id
ORDER BY Revenue_Generated DESC
LIMIT 10 ;


--------------------------- 🏪 SELLERS ANALYSIS ----------------------


-- 🏪 Total Sellers

SELECT COUNT(seller_id) AS Total_Sellers
FROM seller_details;

-- 🏪 Top Sellers by Revenue

WITH Seller_Revenue AS
		(
	SELECT 
		oi.seller_id, 
		SUM(oi.price) AS Revenue
	FROM orders o
	JOIN order_items oi
		ON o.order_id = oi.order_id
	WHERE o.order_status = 'delivered'
	GROUP BY oi.seller_id
),
Ranked_Seller AS (
	SELECT 
		seller_id,
		Revenue,
		DENSE_RANK() OVER(ORDER BY Revenue DESC) AS Revenue_Rank
	FROM Seller_Revenue
)
SELECT *
FROM Ranked_Seller
WHERE Revenue_Rank <= 10
;

-- Top Sellers by Orders

WITH Seller_Orders AS
	(
	SELECT 
		s.seller_id, 
		COUNT(DISTINCT o.order_id) AS Total_Orders
	FROM orders o
	JOIN order_items oi
		ON o.order_id = oi.order_id
	JOIN seller_details s
		ON oi.seller_id = s.seller_id
	WHERE o.order_status = 'delivered'
	GROUP BY s.seller_id
),
Ranked_Orders AS 
	(
    SELECT 
		seller_id,
		Total_Orders,
    DENSE_RANK() OVER(ORDER BY Total_Orders DESC) AS Order_Rank
	FROM Seller_Orders
    )
SELECT *
FROM Ranked_Orders
WHERE Order_Rank <= 10
;


------------------------------ 💳 Payments Analysis -------------------------------


-- 💳 Revenue by Payment Type

SELECT op.payment_type, SUM(op.payment_value) AS Revenue_Generated
FROM order_payment op
JOIN orders o
	ON o.order_id = op.order_id
WHERE o.order_status = 'delivered'
GROUP BY op.payment_type
ORDER BY Revenue_Generated DESC
LIMIT 10;

-- 💳 Orders by Payment Type

SELECT op.payment_type, 
	   COUNT(DISTINCT o.order_id) AS Total_Orders
FROM order_payment op
JOIN orders o
	ON o.order_id = op.order_id
WHERE o.order_status = 'delivered'
GROUP BY op.payment_type
ORDER BY Total_Orders DESC
LIMIT 10;

-- 💳 Installment Distribution

SELECT op.payment_installments, COUNT(*) AS Total_Installments
FROM order_payment op
JOIN orders o
	ON o.order_id = op.order_id
WHERE o.order_status = 'delivered'
GROUP BY op.payment_installments
ORDER BY Total_Installments DESC ;


------------------------------------ 📍 GEOGRAPHICAL ANALYSIS --------------------------------------------


-- Revenue by Customer State 

SELECT c.customer_state, SUM(oi.price) AS Customer_State_Revenue
FROM customers c
JOIN orders o
	ON c.customer_id = o.customer_id
JOIN order_items oi
	ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY Customer_State_Revenue DESC ;


-- Revenue by Seller State

SELECT s.seller_state, SUM(oi.price) AS Seller_State_Revenue
FROM seller_details s
JOIN order_items oi
	ON oi.seller_id = s.seller_id
JOIN orders o
	ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY s.seller_state
ORDER BY Seller_State_Revenue DESC ;

-- Orders by State

SELECT c.customer_state, 
COUNT(o.order_id) AS Total_Orders_by_State
FROM customers c
JOIN orders o
	ON c.customer_id = o.customer_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY Total_Orders_by_State DESC ;

-- Customer/Seller geographical distribution

SELECT customer_state, COUNT(DISTINCT customer_unique_id) AS Total_Customers
FROM customers
GROUP BY customer_state 
ORDER BY Total_Customers DESC ;

SELECT seller_state, COUNT(seller_id) AS Total_Sellers
FROM seller_details
GROUP BY seller_state 
ORDER BY Total_Sellers DESC ;


