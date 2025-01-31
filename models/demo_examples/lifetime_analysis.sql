with customer_orders as (
    select 
        o.customer_key,
        o.order_date,
        o.net_item_sales_amount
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
        sum(net_item_sales_amount) as total_sales, --- en CFA
        min(order_date) as first_order_date,
        max(order_date) as last_order_date,
        datediff('day', min(order_date), max(order_date)) as lifetime_days,
        case 
            when datediff('day', min(order_date), max(order_date)) < 365 then 'New'
            when datediff('day', min(order_date), max(order_date)) between 365 and 1095 then 'Established'
            else 'Loyal'
        end as customer_segment
    from 
        customer_orders
    group by 
        customer_key
)

select 
    customer_key,
    total_sales,
    first_order_date,
    last_order_date,
    lifetime_days,
    customer_segment
from 
    customer_lifetime_sales

