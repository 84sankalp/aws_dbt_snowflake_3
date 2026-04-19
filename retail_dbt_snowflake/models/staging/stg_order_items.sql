with source as (
 
    select * from {{ source('landing', 'order_items') }}
 
),
 
final as (
 
    select
        order_item_id,
        order_id,
        product_id,
 
        cast(quantity as number) as quantity,
        cast(price as number) as price,
 
        -- Derived
        quantity * price as item_total,
 
        cast(created_at as timestamp) as created_at,
 
        _file_name,
        _load_time
 
    from source
 
)
 
select * from final