select
    customer_id,
    customer_name,
    email,
    city,
    state,
    country,
    customer_since,
    customer_tenure,
    customer_segment
from {{ ref('silver_customers') }}