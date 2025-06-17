with customer_sales as (
    select
        customer_key,
        sum(net_item_sales_amount) as total_net_sales,
        sum(gross_item_sales_amount) as total_gross_sales
    from {{ ref('fct_orders') }}
    group by customer_key
)

select
    customer_key,
    total_net_sales as lifetime_value_net,
    total_gross_sales as lifetime_value_gross
from customer_sales