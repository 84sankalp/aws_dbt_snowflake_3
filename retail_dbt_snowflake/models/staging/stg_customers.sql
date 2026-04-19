with source as (
 
    select * from {{ source('landing', 'customers') }}
 
),
 
final as (
 
    select
        -- Rename (pattern)
        customer_id,
 
        -- Standardization
        trim(upper(customer_name)) as customer_name,
        lower(email) as email,
 
        -- Null handling
        coalesce(city, 'UNKNOWN') as city,
        coalesce(state, 'UNKNOWN') as state,
        coalesce(country, 'UNKNOWN') as country,
 
        -- Casting
        cast(customer_since as date) as customer_since,
        cast(created_at as timestamp) as created_at,
        cast(updated_at as timestamp) as updated_at,
 
        -- Derived
        datediff(year, customer_since, current_date) as customer_tenure,
 
        case
            when datediff(year, customer_since, current_date) >= 3 then 'LOYAL'
            else 'NEW'
        end as customer_segment,
 
        -- Metadata
        _file_name,
        _load_time
 
    from source
 
)
 
select * from final