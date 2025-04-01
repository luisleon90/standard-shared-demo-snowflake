WITH customer_orders AS (
    -- Aggregate customer order data
    SELECT
        c.customer_key,
        c.name AS customer_name,
        c.region,
        c.market_segment,
        COUNT(DISTINCT o.order_key) AS total_orders, -- Total number of distinct orders per customer
        SUM(oi.net_item_sales_amount) AS total_spent, -- Total amount spent by the customer
        SUM(oi.quantity) AS total_items_purchased, -- Total number of items purchased by the customer
        AVG(oi.net_item_sales_amount) AS avg_order_value, -- Average value of orders
        MAX(o.order_date) AS last_order_date, -- Date of the most recent order
        MIN(o.order_date) AS first_order_date, -- Date of the first order
        COUNT(CASE WHEN o.status_code = 'RETURNED' THEN 1 END) AS return_count, -- Count of returned orders
        
        APPROX_COUNT_DISTINCT(oi.part_key) AS unique_products_purchased, -- Approximate count of unique products purchased
        
        ARRAY_AGG(DISTINCT p.brand) AS purchased_brands, -- Array of distinct brands purchased
        
        OBJECT_CONSTRUCT(
            'total_orders', COUNT(DISTINCT o.order_key),
            'total_spent', SUM(oi.net_item_sales_amount),
            'avg_order_value', AVG(oi.net_item_sales_amount),
            'last_order_date', MAX(o.order_date)
        ) AS customer_summary -- Construct an object summarizing customer order data

    FROM {{ ref('dim_customers') }} c
    LEFT JOIN {{ ref('fct_orders') }} o ON c.customer_key = o.customer_key
    LEFT JOIN {{ ref('fct_order_items') }} oi ON o.order_key = oi.order_key
    LEFT JOIN {{ ref('dim_parts') }} p ON oi.part_key = p.part_key
    GROUP BY c.customer_key, c.name, c.region, c.market_segment
),

customer_ranking AS (
    -- Rank customers based on spending
    SELECT 
        *,
        NTILE(5) OVER (ORDER BY total_spent DESC) AS spending_quartile, -- Divide customers into quartiles based on spending
        RANK() OVER (PARTITION BY region ORDER BY total_spent DESC) AS regional_rank -- Rank customers within each region by spending
    FROM customer_orders
),

spending_patterns AS (
    -- Identify customers with consistent purchasing patterns
    SELECT 
        customer_key,
        order_date,
        SUM(1) OVER (PARTITION BY customer_key ORDER BY order_date ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS rolling_3_month_purchases -- Calculate rolling 3-month purchase count
    FROM {{ ref('fct_orders') }}
    QUALIFY rolling_3_month_purchases = 3 -- Filter for customers with purchases in each of the last 3 months
)

SELECT
    cr.*,
    sp.customer_key IS NOT NULL AS is_loyal_customer, -- Flag customers with consistent purchasing patterns as loyal
    CASE 
        WHEN cr.spending_quartile = 1 THEN 'High Spender'
        WHEN cr.spending_quartile = 2 THEN 'Upper-Mid Spender'
        WHEN cr.spending_quartile = 3 THEN 'Mid Spender'
        WHEN cr.spending_quartile = 4 THEN 'Lower-Mid Spender'
        ELSE 'Low Spender'
    END AS spending_category -- Categorize customers based on spending quartile
FROM customer_ranking cr
LEFT JOIN spending_patterns sp ON cr.customer_key = sp.customer_key