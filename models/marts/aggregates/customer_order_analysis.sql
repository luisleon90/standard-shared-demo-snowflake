with customer_orders as (
    select
        c.customer_key,
        c.name as customer_name,
        c.region,
        c.market_segment,
        -- Count distinct orders for each customer
        COUNT(distinct o.order_key) as total_orders,
        -- Sum of all item sales for each customer
        SUM(oi.net_item_sales_amount) as total_spent,
        -- Total quantity of items purchased by each customer
        SUM(oi.quantity) as total_items_purchased,
        -- Average order value for each customer
        AVG(oi.net_item_sales_amount) as avg_order_value,
        -- Date of the most recent order for each customer
        MAX(o.order_date) as last_order_date,
        -- Date of the first order for each customer
        MIN(o.order_date) as first_order_date,
        -- Count of returned orders for each customer
        COUNT(case when o.status_code = 'RETURNED' then 1 end) as return_count,
        -- Approximate count of unique products purchased by each customer
        APPROX_COUNT_DISTINCT(oi.part_key) as unique_products_purchased,
        -- Aggregate distinct brands purchased by each customer into an array
        ARRAY_AGG(distinct p.brand) as purchased_brands,
        -- Construct an object summarizing key customer metrics
        OBJECT_CONSTRUCT(
            'total_orders', COUNT(distinct o.order_key),
            'total_spent', SUM(oi.net_item_sales_amount),
            'avg_order_value', AVG(oi.net_item_sales_amount),
            'last_order_date', MAX(o.order_date)
        ) as customer_summary
    from {{ ref('dim_customers') }} as c
        left join
            {{ ref('fct_orders') }} as o
            on c.customer_key = o.customer_key
        left join
            {{ ref('fct_order_items') }} as oi
            on o.order_key = oi.order_key
        left join {{ ref('dim_parts') }} as p on oi.part_key = p.part_key
    group by c.customer_key, c.name, c.region, c.market_segment
),

customer_ranking as (
    select
        *,
        -- Assign customers to spending quartiles based on total spent
        NTILE(5) over (order by total_spent desc) as spending_quartile,
        -- Rank customers within each region based on total spent
        RANK()
            over (partition by region order by total_spent desc)
            as regional_rank
    from customer_orders
),

spending_patterns as (
    select
        customer_key,
        order_date,
        -- Calculate rolling sum of purchases over the last 3 months for each customer
        SUM(1)
            over (
                partition by customer_key
                order by order_date rows between 2 preceding and current row
            )
            as rolling_3_month_purchases
    from {{ ref('fct_orders') }}
    -- Filter to only include customers with exactly 3 purchases in the rolling window
    qualify rolling_3_month_purchases = 3
)

select
    cr.*,
    -- Determine if a customer is loyal based on their presence in spending patterns
    sp.customer_key is not null as is_loyal_customer,
    -- Categorize customers based on their spending quartile
    case
        when cr.spending_quartile = 1 then 'High Spender'
        when cr.spending_quartile = 2 then 'Upper-Mid Spender'
        when cr.spending_quartile = 3 then 'Mid Spender'
        when cr.spending_quartile = 4 then 'Lower-Mid Spender'
        else 'Low Spender'
    end as spending_category
from customer_ranking as cr
    left join spending_patterns as sp on cr.customer_key = sp.customer_key