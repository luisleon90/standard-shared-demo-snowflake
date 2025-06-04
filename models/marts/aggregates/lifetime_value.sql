with customer_orders as (
    select 
        c.customer_key as customer_id,
        c.name as customer_name,
        count(o.order_key) as total_orders,
        sum(o.gross_item_sales_amount) as total_order_amount
    from {{ ref('dim_customers') }} c
    left join {{ ref('fct_orders') }} o
        on c.customer_key = o.customer_key
    group by 1, 2
)

select *
from customer_orders