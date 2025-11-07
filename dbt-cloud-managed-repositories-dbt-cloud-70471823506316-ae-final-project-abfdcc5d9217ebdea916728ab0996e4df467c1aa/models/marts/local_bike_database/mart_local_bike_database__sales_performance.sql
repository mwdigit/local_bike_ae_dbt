SELECT
  DATE(order_created_at) AS order_date,
  store_city,
  category_name,
  ROUND(SUM(total_item_order_amount), 2) AS total_sales,
  SUM(quantity) AS total_units_sold,
  ROUND(SAFE_DIVIDE(SUM(total_item_order_amount), SUM(quantity)), 2) AS avg_unit_price,
  COUNT(DISTINCT order_id) AS total_orders
FROM {{ ref('int_local_bike_database__sales') }}
GROUP BY 1, 2, 3
ORDER BY order_date, store_city