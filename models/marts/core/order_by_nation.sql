
select
    orders.*,
    customers.nation,
    customers.region,
    customers.market_segment
    from {{ ref('fct_orders') }} orders 
    left join {{ ref('dim_customers') }} customers
    on orders.customer_key = customers.customer_key
