with source as (
 
    select * from {{ source('landing', 'orders') }}
 
),
 
final as (
 
    select
        order_id,
        customer_id,
 
        cast(order_date as date) as order_date,
 
        upper(order_status) as order_status,
 
        cast(total_amount as number) as total_amount,
        cast(created_at as timestamp) as created_at,
        cast(updated_at as timestamp) as updated_at,
 
        -- Derived
        case
            when order_status = 'DELIVERED' then 1
            else 0
        end as is_delivered,
 
        _file_name,
        _load_time
 
    from source
 
)
 
select * from final