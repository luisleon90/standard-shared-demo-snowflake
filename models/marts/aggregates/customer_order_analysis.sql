WITH customer_orders AS (
    SELECT
        c.customer_key,
        c.name AS customer_name,
        c.region,
        c.market_segment,
        COUNT(DISTINCT o.order_key) AS total_orders,
        SUM(oi.net_item_sales_amount) AS total_spent,
        SUM(oi.quantity) AS total_items_purchased,
        AVG(oi.net_item_sales_amount) AS avg_order_value,
        MAX(o.order_date) AS last_order_date,
        MIN(o.order_date) AS first_order_date,
        COUNT(CASE WHEN o.status_code = 'RETURNED' THEN 1 END) AS return_count,
        

        APPROX_COUNT_DISTINCT(oi.part_key) AS unique_products_purchased,
        

        ARRAY_AGG(DISTINCT p.brand) AS purchased_brands,
        

        OBJECT_CONSTRUCT(
            'total_orders', COUNT(DISTINCT o.order_key),
            'total_spent', SUM(oi.net_item_sales_amount),
            'avg_order_value', AVG(oi.net_item_sales_amount),
            'last_order_date', MAX(o.order_date)
        ) AS customer_summary

    FROM {{ ref('dim_customers') }} c
    LEFT JOIN {{ ref('fct_orders') }} o ON c.customer_key = o.customer_key
    LEFT JOIN {{ ref('fct_order_items') }} oi ON o.order_key = oi.order_key
    LEFT JOIN {{ ref('dim_parts') }} p ON oi.part_key = p.part_key
    GROUP BY c.customer_key, c.name, c.region, c.market_segment
),

customer_ranking AS (

    SELECT 
        *,
        NTILE(5) OVER (ORDER BY total_spent DESC) AS spending_quartile,
        RANK() OVER (PARTITION BY region ORDER BY total_spent DESC) AS regional_rank
    FROM customer_orders
),

spending_patterns AS (

    SELECT 
        customer_key,
        order_date,
        SUM(1) OVER (PARTITION BY customer_key ORDER BY order_date ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS rolling_3_month_purchases
    FROM {{ ref('fct_orders') }}
    QUALIFY rolling_3_month_purchases = 3
)

SELECT
    cr.*,
    sp.customer_key IS NOT NULL AS is_loyal_customer,
    CASE 
        WHEN cr.spending_quartile = 1 THEN 'High Spender'
        WHEN cr.spending_quartile = 2 THEN 'Upper-Mid Spender'
        WHEN cr.spending_quartile = 3 THEN 'Mid Spender'
        WHEN cr.spending_quartile = 4 THEN 'Lower-Mid Spender'
        ELSE 'Low Spender'
    END AS spending_category
FROM customer_ranking cr
LEFT JOIN spending_patterns sp ON cr.customer_key = sp.customer_key