
select
    {{ dbt_utils.generate_surrogate_key(['nation','region','order_date','order_key']) }} as orders_by_nation_sk, 
    orders.*,
    customer.nation,
    customer.region,
    customer.market_segment
from
    {{ ref('fct_orders') }} as orders
    left join
        {{ ref('dim_customers') }} as customer
        on orders.customer_key = customer.customer_key



