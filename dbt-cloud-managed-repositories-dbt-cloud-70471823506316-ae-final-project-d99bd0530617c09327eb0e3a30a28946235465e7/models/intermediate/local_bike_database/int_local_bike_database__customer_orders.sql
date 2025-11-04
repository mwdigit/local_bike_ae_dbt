SELECT
  cu.customer_id,
  cu.state AS customer_state,
  cu.customer_city,
  COUNT(DISTINCT o.order_id) AS total_orders,
  ROUND(SUM(oi.total_item_order_amount), 2) AS total_spent,
  ROUND(AVG(oi.total_item_order_amount), 2) AS avg_order_value,
  MAX(o.order_created_at) AS last_order_date
FROM {{ ref('stg_local_bike_database__orders') }} AS o
JOIN {{ ref('stg_local_bike_database__order_items') }} AS oi 
  ON o.order_id = oi.order_id
LEFT JOIN {{ ref('stg_local_bike_database__customers') }} AS cu 
  ON o.customer_id = cu.customer_id
GROUP BY 1, 2, 3