select 
    fct_orders.*
    , dim_customers.nation
    , dim_customers.region
    , dim_customers.market_segment
from
    {{ ref('fct_orders') }} fct_orders
left join
    {{ ref('dim_customers') }} dim_customers
    on dim_customers.customer_key = fct_orders.customer_key