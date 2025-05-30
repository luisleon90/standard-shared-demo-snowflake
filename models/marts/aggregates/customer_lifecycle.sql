with customer as (
    select * from {{ ref('dim_customers') }}
),

orders as (
    select * from {{ ref('fct_orders') }}
),

lifetime_value as (
    select
        customer.customer_key,
        sum(orders.gross_item_sales_amount) as lifetime_value
    from customer
    inner join orders
        on customer.customer_key = orders.customer_key
    group by customer.customer_key
)

select * from lifetime_value
order by customer_key;