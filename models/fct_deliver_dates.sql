with order_data as (
    select
        order_key,
        order_date,
        priority_code,
        order_count,
        net_item_sales_amount
    from
        {{ ref('fct_orders') }}
)

select
    order_key,
    order_date,
    case
        when
            priority_code = '1-URGENT'
            then to_char(dateadd(day, 1, order_date), 'yyyy-MM-dd')
        when
            priority_code = '2-HIGH'
            then to_char(dateadd(day, 2, order_date), 'yyyy-MM-dd')
        when
            priority_code = '3-MEDIUM'
            then to_char(dateadd(day, 3, order_date), 'yyyy-MM-dd')
        else to_char(dateadd(day, 7, order_date), 'yyyy-MM-dd')
    end as estimated_delivery_date,
    to_char(order_count * net_item_sales_amount, 'FM999,999,999.00')
        as formatted_total_price
from
    order_data
