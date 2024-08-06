-- Total Expense
SELECT sum(supplier_cost) AS total_expense
FROM {{ ref('fct_order_items') }}

-- Total Profit
    SELECT 
    sum(orders.gross_item_sales_amount)-sum(order_items.supplier_cost) as total_profit 
    from {{ ref('fct_orders') }} orders left join
        {{ ref('fct_order_items') }} order_items 
    on orders.order_key = order_items.order_key


-- Total Profit split by Nation, Region and Market Segment
    select 
        customers.nation, 
        customers.region,
        customers.market_segment,
        sum(orders.gross_item_sales_amount)-sum(order_items.supplier_cost) as total_profit 
    
    from {{ ref('fct_orders') }} orders 
        left join
        {{ ref('fct_order_items') }} order_items 
        on orders.order_key = order_items.order_key
        left join
        {{ ref('dim_customers') }} customers
        on customers.customer_key = orders.customer_key
    group by 1,2,3
    order by total_profit desc
