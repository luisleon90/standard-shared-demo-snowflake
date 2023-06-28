{{
    config(
        materialized='table'
    )
}}
select 
    dim_customers.customer_key
    , sum(fct_order_items.net_item_sales_amount) as lifetime_value 
from {{ ref('dim_customers') }}
inner join {{ ref('fct_order_items') }}
on dim_customers.customer_key = fct_order_items.customer_key
group by 1
order by 2 desc