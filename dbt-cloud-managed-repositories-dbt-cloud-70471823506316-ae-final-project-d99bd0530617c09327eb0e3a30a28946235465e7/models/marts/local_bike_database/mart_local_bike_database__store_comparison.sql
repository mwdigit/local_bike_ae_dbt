SELECT
  store_name,
  store_city,
  ROUND(SUM(total_item_order_amount), 2) AS total_revenue,
  COUNT(DISTINCT order_id) AS total_orders,
  COUNT(DISTINCT customer_id) AS total_customers,
  ROUND(SAFE_DIVIDE(SUM(total_item_order_amount), COUNT(DISTINCT customer_id)), 2) AS avg_sales_per_customer
FROM {{ ref('int_local_bike_database__sales') }}
GROUP BY 1, 2
ORDER BY total_revenue DESC