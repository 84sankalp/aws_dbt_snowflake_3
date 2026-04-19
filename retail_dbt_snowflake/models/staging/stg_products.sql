with source as (
 
    select * from {{ source('landing', 'products') }}
 
),
 
final as (
 
    select
        product_id,
        upper(product_name) as product_name,
        upper(category) as category,
 
        cast(price as number) as price,
        cast(created_at as timestamp) as created_at,
 
        _file_name,
        _load_time
 
    from source
 
)
 
select * from final