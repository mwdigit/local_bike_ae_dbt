SELECT
  st.store_id,
  sto.store_name,
  sto.city AS store_city,
  sto.state AS store_state,
  st.product_id,
  p.product_name,
  p.model_year,
  p.unit_price,
  p.brand_id,
  b.brand_name,
  p.category_id,
  c.category_name,
  st.quantity AS stock_quantity
FROM {{ ref('stg_local_bike_database__stocks') }} AS st
LEFT JOIN {{ ref('stg_local_bike_database__products') }} AS p 
  ON st.product_id = p.product_id
LEFT JOIN {{ ref('stg_local_bike_database__brands') }} AS b 
  ON p.brand_id = b.brand_id
LEFT JOIN {{ ref('stg_local_bike_database__categories') }} AS c 
  ON p.category_id = c.category_id
LEFT JOIN {{ ref('stg_local_bike_database__stores') }} AS sto 
  ON st.store_id = sto.store_id