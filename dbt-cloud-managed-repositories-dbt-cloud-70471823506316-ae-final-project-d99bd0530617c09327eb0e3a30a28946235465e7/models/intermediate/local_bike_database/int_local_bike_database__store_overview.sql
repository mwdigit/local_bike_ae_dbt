SELECT
  s.store_id,
  s.store_name,
  s.city,
  s.state,
  COUNT(DISTINCT o.order_id) AS total_orders,
  COUNT(DISTINCT o.customer_id) AS total_customers,
  ROUND(SUM(oi.total_item_order_amount), 2) AS total_revenue,
  ROUND(AVG(sto.quantity), 2) AS avg_stock_level
FROM {{ ref('stg_local_bike_database__orders') }} AS o
JOIN {{ ref('stg_local_bike_database__order_items') }} AS oi 
  ON o.order_id = oi.order_id
LEFT JOIN {{ ref('stg_local_bike_database__stores') }} AS s 
  ON o.store_id = s.store_id
LEFT JOIN {{ ref('stg_local_bike_database__stocks') }} AS sto 
  ON s.store_id = sto.store_id
GROUP BY 1, 2, 3, 4