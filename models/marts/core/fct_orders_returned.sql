{{
    config(
        materialized='table'
    )
}}

select
    order_key, order_date
from {{ ref('fct_order_items') }}