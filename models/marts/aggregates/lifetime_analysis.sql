-- Generate documentation in French


{{
    config(
        materialized='table'
    )
}}

with customer_orders as (
    select
        c.customer_key,
        o.order_date,
        o.net_item_sales_amount
    from {{ ref('fct_orders') }} as o
        inner join {{ ref('dim_customers') }} as c
            on o.customer_key = c.customer_key
),

customer_lifetime_sales as (
    select
        customer_key,
        sum(net_item_sales_amount) as total_sales,
        min(order_date) as first_order_date,
        max(order_date) as last_order_date,
        datediff('day', min(order_date), max(order_date))
            as customer_lifetime_days,
        case
            when
                datediff('day', min(order_date), max(order_date)) < 365
                then 'New'
            when
                datediff(
                    'day', min(order_date), max(order_date)
                ) between 365 and 1095
                then 'Established'
            else 'Loyal'
        end as customer_segment
    from customer_orders
    group by customer_key
)

select * from customer_lifetime_sales
