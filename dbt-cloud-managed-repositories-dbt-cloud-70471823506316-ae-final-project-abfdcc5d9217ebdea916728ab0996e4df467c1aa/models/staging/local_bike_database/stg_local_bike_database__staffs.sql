SELECT
  CAST(staff_id AS STRING) AS staff_id,
  first_name,
  last_name,
  SAFE_CAST(active AS BOOL) AS is_active,
  CAST(store_id AS STRING) AS store_id,
  CAST(manager_id AS STRING) AS manager_id
FROM {{ source('local_bike_database', 'staffs')}}