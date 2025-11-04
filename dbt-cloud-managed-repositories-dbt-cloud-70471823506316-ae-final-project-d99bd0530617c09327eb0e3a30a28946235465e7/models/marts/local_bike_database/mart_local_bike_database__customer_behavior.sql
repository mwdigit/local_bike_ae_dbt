SELECT
  customer_state,
  COUNT(DISTINCT customer_id) AS nb_customers,
  SUM(total_orders) AS nb_orders,
  ROUND(SUM(total_spent), 2) AS total_revenue,
  ROUND(SAFE_DIVIDE(SUM(total_spent), COUNT(DISTINCT customer_id)), 2) AS avg_revenue_per_customer,
  ROUND(SAFE_DIVIDE(SUM(total_orders), COUNT(DISTINCT customer_id)), 2) AS avg_orders_per_customer
FROM {{ ref('int_local_bike_database__customer_orders') }}
GROUP BY 1
ORDER BY total_revenue DESC