SELECT
  CAST(order_id AS STRING) AS order_id,
  CAST(customer_id AS STRING) AS customer_id,
  CAST(staff_id AS STRING) AS staff_id,
  CAST(store_id AS STRING) AS store_id,
  order_date AS order_created_at,
  required_date AS order_required_at,
  SAFE_CAST(shipped_date AS DATE) AS order_shipped_at,
  order_status AS order_status
FROM {{ source('local_bike_database', 'orders') }}
