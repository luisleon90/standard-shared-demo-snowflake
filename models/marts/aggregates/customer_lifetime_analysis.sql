-- Generate Documentation in French

{{
    config(
        materialized='table'
    )
}}


with customer_orders as (
    select 
        o.customer_key,
        o.NET_ITEM_SALES_AMOUNT
    from 
        {{ ref('fct_orders') }} o
    join 
        {{ ref('dim_customers') }} c
    on 
        o.customer_key = c.customer_key
),
customer_lifetime_sales as (
    select 
        customer_key,
        sum(NET_ITEM_SALES_AMOUNT) as total_sales
    , case 
        when total_sales < 1000 then 'Low Value'
        when total_sales between 1000 and 5000 then 'Medium Value'
        else 'High Value'
      end as customer_segment
    from 
        customer_orders
    group by 
        customer_key
)

select 
    customer_key,
    total_sales
from 
    customer_lifetime_sales