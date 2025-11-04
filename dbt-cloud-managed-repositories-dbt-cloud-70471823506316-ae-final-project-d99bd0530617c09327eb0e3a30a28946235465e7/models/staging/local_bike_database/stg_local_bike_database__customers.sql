SELECT
  CAST(customer_id AS STRING) AS customer_id,
  city AS customer_city,
  state,
  CAST(zip_code AS STRING) AS zip_code
FROM {{ source('local_bike_database', 'customers') }}