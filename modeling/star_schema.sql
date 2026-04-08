-- ============================================================
-- STAR SCHEMA — olist_staging
-- Stefano Yibirin Cervi · Data Consultancy Pipeline
-- ============================================================

-- DIM CUSTOMERS (con SCD Type 2)
CREATE OR REPLACE TABLE `olist_staging.dim_customers` AS
SELECT
  customer_id,
  customer_unique_id,
  customer_zip_code_prefix,
  customer_city,
  customer_state,
  CURRENT_TIMESTAMP() AS valid_from,
  TIMESTAMP('9999-12-31') AS valid_to,
  FALSE AS is_deleted
FROM `olist_raw.olist_customers_dataset`;

-- STORED PROCEDURE SCD TYPE 2 — dim_customers
CREATE OR REPLACE PROCEDURE `olist_staging.upsert_dim_customers`()
BEGIN
  MERGE `olist_staging.dim_customers` AS target
  USING `olist_raw.olist_customers_dataset` AS source
  ON target.customer_id = source.customer_id
  AND target.is_deleted = FALSE
  WHEN MATCHED AND (
    target.customer_city != source.customer_city OR
    target.customer_state != source.customer_state
  ) THEN UPDATE SET
    target.valid_to = CURRENT_TIMESTAMP(),
    target.is_deleted = TRUE;

  INSERT INTO `olist_staging.dim_customers`
  SELECT
    source.customer_id,
    source.customer_unique_id,
    source.customer_zip_code_prefix,
    source.customer_city,
    source.customer_state,
    CURRENT_TIMESTAMP() AS valid_from,
    TIMESTAMP('9999-12-31') AS valid_to,
    FALSE AS is_deleted
  FROM `olist_raw.olist_customers_dataset` AS source
  WHERE NOT EXISTS (
    SELECT 1 FROM `olist_staging.dim_customers` AS target
    WHERE target.customer_id = source.customer_id
    AND target.is_deleted = FALSE
  );
END;

-- DIM SELLERS
CREATE OR REPLACE TABLE `olist_staging.dim_sellers` AS
SELECT
  seller_id,
  seller_zip_code_prefix,
  seller_city,
  seller_state,
  CURRENT_TIMESTAMP() AS valid_from,
  TIMESTAMP('9999-12-31') AS valid_to,
  FALSE AS is_deleted
FROM `olist_raw.olist_sellers_dataset`;

-- DIM PRODUCTS
CREATE OR REPLACE TABLE `olist_staging.dim_products` AS
SELECT
  p.product_id,
  COALESCE(t.product_category_name_english, p.product_category_name, 'unknown') AS product_category,
  p.product_name_lenght,
  p.product_description_lenght,
  p.product_photos_qty,
  p.product_weight_g,
  CURRENT_TIMESTAMP() AS valid_from,
  TIMESTAMP('9999-12-31') AS valid_to,
  FALSE AS is_deleted
FROM `olist_raw.olist_products_dataset` p
LEFT JOIN `olist_raw.product_category_name_translation` t
  ON p.product_category_name = t.product_category_name;

-- DIM DATES
CREATE OR REPLACE TABLE `olist_staging.dim_dates` AS
SELECT
  DATE(date) AS date_id,
  EXTRACT(YEAR FROM date) AS year,
  EXTRACT(MONTH FROM date) AS month,
  EXTRACT(DAY FROM date) AS day,
  EXTRACT(QUARTER FROM date) AS quarter,
  EXTRACT(DAYOFWEEK FROM date) AS day_of_week,
  FORMAT_DATE('%A', date) AS day_name,
  FORMAT_DATE('%B', date) AS month_name
FROM UNNEST(
  GENERATE_DATE_ARRAY('2016-01-01', '2019-12-31', INTERVAL 1 DAY)
) AS date;

-- FACT ORDERS
CREATE OR REPLACE TABLE `olist_staging.fact_orders` AS
SELECT
  oi.order_id,
  oi.order_item_id,
  oi.product_id,
  o.customer_id,
  oi.seller_id,
  DATE(o.order_purchase_timestamp) AS order_date,
  o.order_status,
  oi.price,
  oi.freight_value,
  oi.price + oi.freight_value AS total_amount,
  p.payment_type,
  p.payment_installments,
  r.review_score,
  CURRENT_TIMESTAMP() AS valid_from,
  TIMESTAMP('9999-12-31') AS valid_to,
  FALSE AS is_deleted
FROM `olist_raw.olist_order_items_dataset` oi
LEFT JOIN `olist_raw.olist_orders_dataset` o
  ON oi.order_id = o.order_id
LEFT JOIN `olist_raw.olist_order_payments_dataset` p
  ON oi.order_id = p.order_id
LEFT JOIN `olist_raw.olist_order_reviews_dataset` r
  ON oi.order_id = r.order_id;
