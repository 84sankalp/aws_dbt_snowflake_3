select
    customer_id,
    count(distinct order_id) as total_orders,
    sum(item_total) as total_spent,
    avg(item_total) as avg_order_value
from {{ ref('obt_sales') }}
group by customer_id