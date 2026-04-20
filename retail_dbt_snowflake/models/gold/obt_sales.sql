select
    c.customer_id,
    c.customer_name,
    c.city,
    c.state,
    c.country,
 
    o.order_id,
    o.order_date,
    o.order_status,
 
    p.product_id,
    p.product_name,
    p.category,
 
    oi.quantity,
    oi.price,
    oi.item_total
 
from {{ ref('silver_order_items') }} oi
 
join {{ ref('silver_orders') }} o
    on oi.order_id = o.order_id
 
join {{ ref('silver_customers') }} c
    on o.customer_id = c.customer_id
 
join {{ ref('silver_products') }} p
    on oi.product_id = p.product_id