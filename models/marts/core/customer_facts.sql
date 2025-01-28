select
    customer_key,
    sum(gross_item_sales_amount) as lifetime_amount,
    count(order_key) as lifetime_orders
from {{ ref('fct_orders') }}
group by customer_key
