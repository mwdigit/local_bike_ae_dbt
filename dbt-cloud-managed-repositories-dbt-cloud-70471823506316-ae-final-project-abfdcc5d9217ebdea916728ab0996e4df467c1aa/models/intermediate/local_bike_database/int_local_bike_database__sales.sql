SELECT
  o.order_id,
  o.order_created_at,
  o.store_id,
  o.staff_id,
  o.customer_id,
  oi.order_item_id,
  oi.product_id,
  p.brand_id,
  p.category_id,
  b.brand_name,
  c.category_name,
  sto.store_name,
  sto.city AS store_city,
  sto.state AS store_state,
  cu.state AS customer_state,
  sta.first_name AS staff_first_name,
  sta.last_name AS staff_last_name,
  oi.quantity,
  oi.unit_price,
  oi.discount,
  oi.total_item_order_amount
FROM {{ ref('stg_local_bike_database__orders') }} o
JOIN {{ ref('stg_local_bike_database__order_items') }} oi ON o.order_id = oi.order_id
JOIN {{ ref('stg_local_bike_database__products') }} p ON oi.product_id = p.product_id
LEFT JOIN {{ ref('stg_local_bike_database__brands') }} b ON p.brand_id = b.brand_id
LEFT JOIN {{ ref('stg_local_bike_database__categories') }} c ON p.category_id = c.category_id
LEFT JOIN {{ ref('stg_local_bike_database__customers') }} cu ON o.customer_id = cu.customer_id
LEFT JOIN {{ ref('stg_local_bike_database__stores') }} sto ON o.store_id = sto.store_id
LEFT JOIN {{ ref('stg_local_bike_database__staffs') }} sta ON o.staff_id = sta.staff_id