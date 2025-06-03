{{
    config(
        materialized='table'
    )
}}

with order_lifetime as (
    select
        customer_key,
        min(order_date) as first_order_date,
        max(order_date) as last_order_date,
        datediff('day', min(order_date), max(order_date)) as lifetime_days
    from {{ ref('fct_orders') }}
    group by 1
),

customer_sales as (
    select
        customer_key,
        sum(net_item_sales_amount) as total_sales
    from {{ ref('fct_orders') }}
    group by 1
)

select
    ol.customer_key,
    ol.first_order_date,
    ol.last_order_date,
    ol.lifetime_days,
    cs.total_sales
from order_lifetime ol
inner join customer_sales cs
    on ol.customer_key = cs.customer_key