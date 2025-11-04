SELECT
  st.store_name,
  s.store_city,
  COUNT(DISTINCT s.order_id) AS total_orders,
  ROUND(SUM(s.total_item_order_amount), 2) AS total_sales,
  COUNT(DISTINCT s.customer_id) AS total_customers,
  ROUND(AVG(sp.total_sales), 2) AS avg_sales_per_staff,
  ROUND(AVG(iv.stock_quantity), 2) AS avg_stock_level
FROM {{ ref('int_local_bike_database__sales') }} AS s
LEFT JOIN {{ ref('int_local_bike_database__staff_performance') }} AS sp USING (store_id)
LEFT JOIN {{ ref('int_local_bike_database__inventory') }} AS iv USING (store_id)
LEFT JOIN {{ ref('int_local_bike_database__store_overview') }} AS st USING (store_id)
GROUP BY 1, 2
ORDER BY total_sales DESC