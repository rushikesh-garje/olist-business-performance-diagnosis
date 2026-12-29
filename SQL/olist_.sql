CREATE DATABASE olist;
USE olist;

CREATE TABLE master (
  order_id VARCHAR(40), order_item_id INT, product_id VARCHAR(40), seller_id VARCHAR(40),
  price DECIMAL(10,2), freight_value DECIMAL(10,2), customer_id VARCHAR(40),
  order_status VARCHAR(20), order_purchase_timestamp DATETIME, purchase_month CHAR(7),
  is_revenue_order VARCHAR(5), in_analysis_period VARCHAR(5), valid_delivery VARCHAR(5),
  delivery_days INT NULL, delay_days INT NULL, is_late TINYINT NULL,
  customer_unique_id VARCHAR(40), customer_city VARCHAR(60), customer_state CHAR(2),
  seller_state CHAR(2), category_english VARCHAR(60), product_weight_g DECIMAL(10,1) NULL,
  payment_total DECIMAL(10,2) NULL, max_installments INT NULL, review_score TINYINT NULL
);

SELECT * FROM master;

SET GLOBAL local_infile = 1;

LOAD DATA LOCAL INFILE 'C:/Users/RUSHIKESH/Documents/Desktop/olist-performance-diagnosis/cleaned_data/master_table.csv'
INTO TABLE master
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n' IGNORE 1 LINES
(order_id, order_item_id, product_id, seller_id, price, freight_value, customer_id,
 order_status, order_purchase_timestamp, purchase_month, is_revenue_order,
 in_analysis_period, valid_delivery, @dd, @dl, @il, customer_unique_id, customer_city,
 customer_state, seller_state, category_english, @w, @pt, @mi, @rs)
SET delivery_days = NULLIF(@dd,''), delay_days = NULLIF(@dl,''), is_late = NULLIF(@il,''),
    product_weight_g = NULLIF(@w,''), payment_total = NULLIF(@pt,''),
    max_installments = NULLIF(@mi,''),
    review_score = NULLIF(TRIM(REPLACE(@rs,'\r','')),'');

SELECT COUNT(*) FROM master;   -- expect 112650

SHOW GLOBAL VARIABLES LIKE 'local_infile';

CREATE VIEW period AS
SELECT * FROM master WHERE is_revenue_order = 'True' AND in_analysis_period = 'True';

CREATE VIEW orders_kpi AS
SELECT order_id, SUM(price) AS price, SUM(freight_value) AS freight,
       MAX(delay_days) AS delay_days, MAX(is_late) AS is_late,
       MAX(review_score) AS review_score, MAX(customer_unique_id) AS customer_unique_id,
       MAX(purchase_month) AS purchase_month, MAX(customer_state) AS customer_state
FROM period GROUP BY order_id;

select * from period 
select * from orders_kpi 

-- 1 KPIs: 13181027.13 | 96211 | 137.00
SELECT ROUND(SUM(price),2) revenue, COUNT(*) orders, ROUND(AVG(price),2) aov FROM orders_kpi;

-- 2 Monthly revenue: Nov 2017 highest (987,765), Jan 2017 lowest (111,798)
SELECT purchase_month, ROUND(SUM(price),0) revenue, COUNT(*) orders
FROM orders_kpi GROUP BY purchase_month ORDER BY purchase_month;

-- 3 Top 3 states: SP 38.36 | RJ 13.29 | MG 11.75
SELECT customer_state, ROUND(SUM(price)/(SELECT SUM(price) FROM orders_kpi)*100,2) share_pct
FROM orders_kpi GROUP BY customer_state ORDER BY share_pct DESC LIMIT 3;

-- 4 Late vs on-time review: late 2.27 | on-time 4.29
SELECT is_late, COUNT(*) orders, ROUND(AVG(review_score),2) avg_score
FROM orders_kpi WHERE is_late IS NOT NULL GROUP BY is_late;

-- 5 Repeat rate: 93104 | 2789 | 3.00
SELECT COUNT(*) customers, SUM(n >= 2) repeat_customers, ROUND(100*SUM(n >= 2)/COUNT(*),2) repeat_pct
FROM (SELECT customer_unique_id, COUNT(*) n FROM orders_kpi GROUP BY customer_unique_id) t;


