with customer_orders as (
    select
        customer_id,
        order_id,
        order_date,
        total_amount
    from {{ ref('fct_orders') }}
),

first_order as (
    select
        customer_id,
        min(order_date) as first_order_date
    from customer_orders
    group by 1
),

last_order as (
    select
        customer_id,
        max(order_date) as last_order_date
    from customer_orders
    group by 1
),

lifetime_analysis as (
    select
        co.customer_id,
        fo.first_order_date,
        lo.last_order_date,
        datediff('day', fo.first_order_date, lo.last_order_date) as customer_lifetime_days,
        sum(co.total_amount) as total_spent
    from customer_orders co
    inner join first_order fo on co.customer_id = fo.customer_id
    inner join last_order lo on co.customer_id = lo.customer_id
    group by 1, 2, 3
)

select
    *
from lifetime_analysis