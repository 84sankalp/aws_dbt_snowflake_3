{{ 
    config(
    materialized='incremental',
    unique_key='customer_id'
    ) 
}}
 
with ranked as (
 
    select
        *,
        row_number() over (
            partition by customer_id
            order by updated_at desc
        ) as rn
 
    from {{ ref('bronze_customers') }}
 
),
 
latest as (
 
    select *
    from ranked
    where rn = 1
 
)
 
select * from latest