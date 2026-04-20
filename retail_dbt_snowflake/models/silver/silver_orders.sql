{{ 
    config(
    materialized='incremental',
    unique_key='order_id'
    ) 
}}
 
with ranked as (
 
    select
        *,
        row_number() over (
            partition by order_id
            order by updated_at desc
        ) as rn
 
    from {{ ref('bronze_orders') }}
 
),
 
latest as (
 
    select *
    from ranked
    where rn = 1
 
)
 
select * from latest