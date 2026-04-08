-- ============================================================
-- ANALYTICS VIEWS — olist_analytics
-- Stefano Yibirin Cervi · Data Consultancy Pipeline
-- ============================================================

-- VW RENTABILIDAD CLIENTE
CREATE OR REPLACE VIEW `olist_analytics.vw_rentabilidad_cliente` AS
SELECT
  c.customer_unique_id,
  c.customer_city,
  c.customer_state,
  COUNT(DISTINCT f.order_id) AS total_ordenes,
  ROUND(SUM(f.price), 2) AS revenue_total,
  ROUND(SUM(f.price) / COUNT(DISTINCT f.order_id), 2) AS ticket_promedio,
  ROUND(SUM(f.freight_value), 2) AS costo_flete_total,
  ROUND(AVG(SAFE_CAST(f.review_score AS FLOAT64)), 2) AS satisfaccion_promedio
FROM `olist_staging.fact_orders` f
LEFT JOIN `olist_staging.dim_customers` c
  ON f.customer_id = c.customer_id
WHERE c.is_deleted = FALSE
GROUP BY 1, 2, 3;

-- VW EMBUDO VENTAS
CREATE OR REPLACE VIEW `olist_analytics.vw_embudo_ventas` AS
SELECT
  order_status,
  COUNT(DISTINCT order_id) AS total_ordenes,
  ROUND(COUNT(DISTINCT order_id) * 100.0 / SUM(COUNT(DISTINCT order_id)) OVER(), 2) AS porcentaje
FROM `olist_staging.fact_orders`
GROUP BY order_status
ORDER BY total_ordenes DESC;

-- VW VENTAS POR TIEMPO
CREATE OR REPLACE VIEW `olist_analytics.vw_ventas_por_tiempo` AS
SELECT
  d.year,
  d.month,
  d.month_name,
  FORMAT_DATE('%Y-%m', f.order_date) AS year_month,
  COUNT(DISTINCT f.order_id) AS total_ordenes,
  ROUND(SUM(f.price), 2) AS revenue_total,
  ROUND(AVG(f.price), 2) AS ticket_promedio,
  COUNT(DISTINCT f.customer_id) AS clientes_unicos
FROM `olist_staging.fact_orders` f
LEFT JOIN `olist_staging.dim_dates` d
  ON f.order_date = d.date_id
GROUP BY 1, 2, 3, 4
ORDER BY year_month;
