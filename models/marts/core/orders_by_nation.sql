select 
    fct_orders.*, 
    dim_customers.nation, 
    dim_customers.region, 
    dim_customers.market_segment
from 
    {{ ref('fct_orders') }} as fct_orders
inner join 
    {{ ref('dim_customers') }} as dim_customers
    on fct_orders.customer_key = dim_customers.customer_key