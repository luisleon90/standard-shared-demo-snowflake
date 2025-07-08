with orders as (
    select * from {{ ref('fct_orders') }}
),
order_items as (
    select * from {{ ref('stg_tpch_line_items') }}
),
order_summary as (
    select 
        orders.order_date,
        orders.customer_key,
        sum(order_items.extended_price) as total_sales_amount,
        sum(order_items.extended_price * order_items.discount_percentage) as total_discount_amount,
        sum(order_items.extended_price * order_items.tax_rate) as total_tax_amount,
        sum(order_items.extended_price * (1 - order_items.discount_percentage) * (1 + order_items.tax_rate)) as net_sales_amount,
        sum(case when order_items.is_return then order_items.extended_price else 0 end) as total_return_amount,
        count(distinct orders.order_key) as order_count,
        sum(order_items.is_return::int) as return_count
    from orders
    inner join order_items on orders.order_key = order_items.order_key
    group by orders.order_date, orders.customer_key
)
select * from order_summary
order by order_date, customer_key;