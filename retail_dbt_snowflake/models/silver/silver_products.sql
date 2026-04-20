{{ 
    config(
    materialized='incremental',
    unique_key='product_id'
    ) 
}}
 
with ranked as (
 
    select
        *,
        row_number() over (
            partition by product_id
            order by created_at desc
        ) as rn
 
    from {{ ref('bronze_products') }}
 
),
 
latest as (
 
    select *
    from ranked
    where rn = 1
 
)
 
select * from latest