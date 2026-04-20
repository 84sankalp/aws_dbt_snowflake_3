select
    oi.order_item_id,
    oi.order_id,
    o.customer_id,
    oi.product_id,
 
    o.order_date,
    o.order_status,
 
    oi.quantity,
    oi.price,
    oi.item_total
 
from {{ ref('silver_order_items') }} oi
 
join {{ ref('silver_orders') }} o
    on oi.order_id = o.order_id