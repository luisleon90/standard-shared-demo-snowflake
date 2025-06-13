with fct_order_items as (
    select * from {{ ref('fct_order_items') }}
),

order_summary as (
    select
        date_trunc(order_date, month) as order_month,
        count(case when is_return then order_item_key else null end) as returned_orders,
        count(order_item_key) as total_orders
    from fct_order_items
    group by 1
),

final as (
    select
        order_month,
        returned_orders,
        1.0 * returned_orders / nullif(total_orders, 0) as return_rate,
        total_orders as row_count
    from order_summary
    order by 1 desc
)

select * from final