with core_data as (
    select * from  {{ ref('fct_orders') }} 
)

select
    fct_orders.*
    , dim_customers.nation
    , dim_customers.region
    , market_segment
from
    core_data fct_orders
left join  
    {{ ref('dim_customers') }} dim_customers
    on dim_customers.customer_key = fct_orders.customer_key