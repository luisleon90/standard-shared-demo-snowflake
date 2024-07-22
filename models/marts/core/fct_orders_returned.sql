{{
    config(
        materialized='table'
    )
}}


select
    count(part_key) as returnedcount,
    ship_mode,
    is_return
from {{ ref('fct_order_items') }}
group by 2, 3
having is_return = true
