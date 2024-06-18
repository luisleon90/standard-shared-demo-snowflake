{{
    config(
        materialized='view'
    )
}}

select a.part_key, b.part_key as part_keys 
from {{ ref('dim_parts') }} a
left join {{ ref('fct_order_items') }} b on a.part_key = b.part_key 