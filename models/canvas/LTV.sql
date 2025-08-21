with input as (
    select *
    from {{ ref('analytics', 'fct_orders') }}
),

aggregation as (
    select
        customer_key,
        SUM(net_item_sales_amount) as sum_net_item_sales_amount,
        COUNT(order_key) as count_order_key
    from input
    group by
        customer_key
),

ltv as (
    select *
    from aggregation
)

select *
from ltv
