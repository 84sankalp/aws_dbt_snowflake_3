{{ config(
    materialized='incremental'
) }}
 
with source as (
 
    select * from {{ ref('stg_orders') }}
 
),
 
final as (
 
    select
        *,
        current_timestamp() as _bronze_loaded_at,
        md5(order_id || updated_at) as _record_hash
 
    from source
 
)
 
select * from final
 
{% if is_incremental() %}
 
where updated_at > (
    select coalesce(max(updated_at), '1900-01-01') from {{ this }}
)
 
{% endif %}