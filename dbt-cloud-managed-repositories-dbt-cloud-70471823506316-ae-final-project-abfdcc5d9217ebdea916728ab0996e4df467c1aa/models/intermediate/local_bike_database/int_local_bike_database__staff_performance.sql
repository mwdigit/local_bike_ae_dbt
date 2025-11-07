SELECT
  st.staff_id,
  st.first_name,
  st.last_name,
  s.store_id,
  s.store_name,
  COUNT(DISTINCT o.order_id) AS total_orders,
  ROUND(SUM(oi.total_item_order_amount), 2) AS total_sales,
  ROUND(AVG(oi.total_item_order_amount), 2) AS avg_order_value
FROM {{ ref('stg_local_bike_database__orders') }} AS o
JOIN {{ ref('stg_local_bike_database__order_items') }} AS oi 
  ON o.order_id = oi.order_id
LEFT JOIN {{ ref('stg_local_bike_database__staffs') }} AS st 
  ON o.staff_id = st.staff_id
LEFT JOIN {{ ref('stg_local_bike_database__stores') }} AS s 
  ON o.store_id = s.store_id
GROUP BY 1, 2, 3, 4, 5