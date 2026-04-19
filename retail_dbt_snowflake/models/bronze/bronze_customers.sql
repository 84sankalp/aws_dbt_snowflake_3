{{
  config(
    materialized = 'incremental'
    )
}}
with source as (
 
    select * from {{ ref('stg_customers') }}
 
),
 
final as (
 
    select
        *,
        
        -- Audit columns
        current_timestamp() as _bronze_loaded_at,
        
        -- Hash for change tracking (optional but powerful)
        md5(customer_id || updated_at) as _record_hash
 
    from source
 
)
 
select * from final
 
{% if is_incremental() %}
 
where updated_at > (
    select coalesce(max(updated_at), '1900-01-01') from {{ this }}
)
 
{% endif %}