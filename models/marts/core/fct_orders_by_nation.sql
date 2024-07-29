select
    orders.*,
    customers.market_segment,
    customers.nation,
    customers.region
from {{ ref('fct_orders') }} orders
    left join {{ ref('dim_customers') }} customers
    on orders.customer_key = customers.customer_key