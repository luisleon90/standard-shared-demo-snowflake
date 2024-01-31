select * from {{ ref('orders_by_nation') }}
    where order_count < 1