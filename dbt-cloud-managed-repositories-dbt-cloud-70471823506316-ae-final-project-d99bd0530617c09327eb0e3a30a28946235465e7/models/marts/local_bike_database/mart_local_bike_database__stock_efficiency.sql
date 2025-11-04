SELECT
  i.store_id,
  i.store_city,
  i.category_name,
  ROUND(SUM(i.stock_quantity), 2) AS total_stock,
  SUM(s.quantity) AS total_sold,
  ROUND(SAFE_DIVIDE(SUM(s.quantity), NULLIF(SUM(i.stock_quantity), 0)), 2) AS stock_turnover_ratio
FROM {{ ref('int_local_bike_database__inventory') }} AS i
LEFT JOIN {{ ref('int_local_bike_database__sales') }} AS s
  ON i.product_id = s.product_id
  AND i.store_id = s.store_id
GROUP BY 1, 2, 3
ORDER BY stock_turnover_ratio DESC