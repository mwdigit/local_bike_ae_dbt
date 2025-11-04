SELECT
  CAST(store_id AS STRING) AS store_id,
  store_name,
  phone,
  email,
  street,
  city,
  state AS state,
  CAST(zip_code AS STRING) AS zip_code
FROM {{source ('local_bike_database', 'stores')}}