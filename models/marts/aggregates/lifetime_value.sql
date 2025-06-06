with customer_orders as (
    select 
        fct_orders.customer_key,
        sum(fct_orders.net_item_sales_amount) as total_net_sales,
        sum(fct_orders.gross_item_sales_amount) as total_gross_sales
    from {{ ref('fct_orders') }}
    group by fct_orders.customer_key
)

select 
    customer_key,
    coalesce(total_net_sales, 0) as lifetime_net_value,
    coalesce(total_gross_sales, 0) as lifetime_gross_value
from customer_orders