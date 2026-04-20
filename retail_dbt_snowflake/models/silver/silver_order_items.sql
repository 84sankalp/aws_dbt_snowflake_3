{{
  config(
    materialized = 'incremental',
    unique_key='order_item_id'
    )
}}
 
select *
from {{ ref('bronze_order_items') }}