SELECT CONCAT(order_id, '_', item_id) AS order_item_id,
 CAST(order_id AS STRING) AS order_id,
 CAST(product_id AS STRING) AS product_id,
 item_id,
 quantity,
 list_price AS unit_price,
 discount,
 ROUND(list_price * quantity * (1 - discount), 2) AS total_item_order_amount
from {{ source('local_bike_database', 'order_items') }}