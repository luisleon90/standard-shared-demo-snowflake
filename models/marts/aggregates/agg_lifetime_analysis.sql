{{
    config(
        materialized='incremental',
        unique_key = 'customer_key',
        strategy = 'delete+insert'
    )
}}

-- This model calculates customer segments based on their total sales amount and the duration of their relationship.
-- It is materialized incrementally, meaning it will only process new or changed data since the last run.
-- The unique key for this model is 'customer_key', and it uses a 'delete+insert' strategy for updates.

with customer_sales as (
    -- This CTE calculates the total sales amount and the lifetime duration in days for each customer.
    select
        o.customer_key,
        sum(o.net_item_sales_amount) as total_sales_amount,
        datediff('day', min(o.order_date), current_date) as lifetime_duration_days
    from
        {{ ref('fct_orders') }} as o
    group by
        o.customer_key
),

customer_lifetime as (
    -- This CTE assigns a customer segment based on the total sales amount and lifetime duration.
    select
        c.customer_key,
        cs.total_sales_amount,
        cs.lifetime_duration_days,
        case
            when cs.total_sales_amount > 1000 and cs.lifetime_duration_days > 365 then 'high_value_long_term'
            when cs.total_sales_amount > 1000 then 'high_value'
            when cs.lifetime_duration_days > 365 then 'long_term'
            else 'standard'
        end as customer_segment
    from
        {{ ref('dim_customers') }} as c
    inner join
        customer_sales as cs
    on
        c.customer_key = cs.customer_key
)

-- The final select statement retrieves all columns from the customer_lifetime CTE.
select
    *
from
    customer_lifetime