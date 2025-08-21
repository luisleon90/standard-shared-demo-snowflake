with customer_orders as (
    select 
        fct_orders.customer_key,
        fct_orders.order_date,
        fct_orders.net_item_sales_amount
    from 
        {{ ref('fct_orders') }}
),

rfm_analysis as (
    select 
        customer_key,
        max(order_date) as last_order_date,
        count(order_key) as frequency,
        sum(net_item_sales_amount) as monetary_value
    from 
        customer_orders
    group by 
        customer_key
)

select 
    dim_customers.customer_key,
    dim_customers.name,
    dim_customers.region,
    dim_customers.market_segment,
    rfm_analysis.last_order_date,
    datediff('day', rfm_analysis.last_order_date, current_date) as recency,
    rfm_analysis.frequency,
    rfm_analysis.monetary_value
from 
    rfm_analysis
inner join 
    {{ ref('dim_customers') }} as dim_customers
    on rfm_analysis.customer_key = dim_customers.customer_key
order by 
    recency, frequency desc, monetary_value desc;