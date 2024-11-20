select
    orders.*,
    customers.nation,
    customers.region,
    customers.market_segment
from
    {{ ref('fct_orders') }} as orders
    left join {{ ref("dim_customers") }} as customers
        on orders.customer_key = customers.customer_key
