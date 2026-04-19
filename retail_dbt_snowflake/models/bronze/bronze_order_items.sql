{{ config(
    materialized='incremental'
) }}
 
with source as (
 
    select * from {{ ref('stg_order_items') }}
 
),
 
final as (
 
    select
        *,
        current_timestamp() as _bronze_loaded_at
    from source
 
)
 
select * from final
 
{% if is_incremental() %}
 
where created_at > (
    select coalesce(max(created_at), '1900-01-01') from {{ this }}
)
 
{% endif %}