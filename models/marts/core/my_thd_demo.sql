with monthly_revenue as (
    select
        date_trunc('month', order_date) as order_month,
        sum(gross_item_sales_amount) as total_gross_revenue
    from
        {{ ref('fct_order_items') }}
    group by
        1
)

select
    order_month,
    total_gross_revenue
from
    monthly_revenue
order by
    order_month

    