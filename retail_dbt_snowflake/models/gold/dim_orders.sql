select
    order_id,
    customer_id,
    order_date,
    order_status,
    is_delivered
from {{ ref('silver_orders') }}