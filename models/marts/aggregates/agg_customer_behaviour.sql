
with customer_purchase_behavior as (
    select 
        customer_key,
        count(distinct order_key) as total_orders,
        sum(net_item_sales_amount) as total_spent,
        sum(return_count) as total_returns,
        avg(net_item_sales_amount) as avg_order_value
    from {{ ref('fct_orders') }}
    group by customer_key
),
customer_segmentation as (
    select
        customer_key,
        total_orders,
        total_spent,
        total_returns,
        avg_order_value,
        case
            when total_spent > 1000 then 'high_value'
            when total_spent between 500 and 1000 then 'medium_value'
            else 'low_value'
        end as customer_segment
    from customer_purchase_behavior
)
select * 
from customer_segmentation 
order by total_spent desc;