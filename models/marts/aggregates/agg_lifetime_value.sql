{{
    config(
        materialized='table'
    )
}}

select customers.customer_key, 
sum(orders.net_item_sales_amount) as lifetime_value
from {{ ref('dim_customers') }} as customers
inner join {{ ref('fct_orders') }} as orders using (customer_key)
group by 1
order by 2 desc