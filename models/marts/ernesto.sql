select
    fct_orders.customer_key,
    count(distinct order_key) as lifetime_orders,
    sum(gross_item_sales_amount) as lifetime_value

from {{ ref('fct_orders') }} as fct_orders
    left join {{ ref('dim_customers', v=2) }} as dim_customers
        on fct_orders.customer_key = dim_customers.customer_key
group by 1
