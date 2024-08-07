-- Total Expense
SELECT sum(supplier_cost) AS total_expense
FROM {{ ref('fct_order_items') }}

SELECT sum(gross_item_sales_amount) AS total_revenue
FROM {{ ref('fct_orders') }}


-- Total Profit
WITH total_revenue AS (
    SELECT SUM(gross_item_sales_amount) AS total_revenue
    FROM {{ ref('fct_orders') }}
),
total_expense AS (
    SELECT SUM(supplier_cost) AS total_expense
    FROM {{ ref('fct_order_items') }}
)
SELECT 
    total_revenue.total_revenue - total_expense.total_expense AS total_profit
FROM 
    total_revenue,
    total_expense


-- Total Profit split by Nation, Region and Market Segment
WITH total_revenue AS (
    SELECT 
        customers.nation, 
        customers.region,
        customers.market_segment,
        SUM(orders.gross_item_sales_amount) AS total_revenue
    FROM 
        {{ ref('fct_orders') }} orders
    LEFT JOIN 
        {{ ref('dim_customers') }} customers
    ON 
        customers.customer_key = orders.customer_key
    GROUP BY 
        customers.nation, 
        customers.region,
        customers.market_segment
),
total_expense AS (
    SELECT 
        customers.nation, 
        customers.region,
        customers.market_segment,
        SUM(order_items.supplier_cost) AS total_expense
    FROM 
        {{ ref('fct_order_items') }} order_items
    LEFT JOIN 
        {{ ref('fct_orders') }} orders
    ON 
        orders.order_key = order_items.order_key
    LEFT JOIN 
        {{ ref('dim_customers') }} customers
    ON 
        customers.customer_key = orders.customer_key
    GROUP BY 
        customers.nation, 
        customers.region,
        customers.market_segment
)
SELECT 
    tr.nation, 
    tr.region,
    tr.market_segment,
    tr.total_revenue - te.total_expense AS total_profit
FROM 
    total_revenue tr
LEFT JOIN 
    total_expense te
ON 
    tr.nation = te.nation
    AND tr.region = te.region
    AND tr.market_segment = te.market_segment
ORDER BY 
    total_profit DESC
