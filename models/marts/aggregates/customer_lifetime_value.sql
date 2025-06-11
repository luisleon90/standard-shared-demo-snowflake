with customer_sales as (
    select 
        customer_key,
        sum(net_item_sales_amount) as total_sales
    from {{ ref('fct_orders') }}
    group by customer_key
),

customer_lifetime_value as (
    select 
        customer_key,
        total_sales / count(distinct order_id) as average_order_value,
        count(distinct order_id) as total_orders,
        total_sales as lifetime_value
    from customer_sales
    join {{ ref('fct_orders') }} using (customer_key)
    group by customer_key, total_sales
)

select * from customer_lifetime_value