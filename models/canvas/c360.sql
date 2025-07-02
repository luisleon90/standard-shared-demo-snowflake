WITH fct_orders AS (
    SELECT
        customer_key,
        order_key,
        gross_item_sales_amount,
        net_item_sales_amount,
        item_discount_amount,
        item_tax_amount,
        order_date
    FROM {{ ref('fct_orders') }}
), dim_customers AS (
    SELECT
        customer_key,
        name,
        address,
        region,
        nation,
        phone_number,
        account_balance,
        market_segment,
        lifetime_value,
        is_high_value,
        is_mid_value,
        is_low_value
    FROM {{ ref('dim_customers') }}
), aggregate_1 AS (
    SELECT
        customer_key,
        COUNT(DISTINCT order_key) AS total_orders,
        SUM(gross_item_sales_amount) AS total_gross_sales,
        SUM(net_item_sales_amount) AS total_net_sales,
        SUM(item_discount_amount) AS total_discounts,
        SUM(item_tax_amount) AS total_taxes,
        MIN(order_date) AS first_order_date,
        MAX(order_date) AS last_order_date
    FROM fct_orders
    GROUP BY
        customer_key
), order_1 AS (
    SELECT
        *,
        DATEDIFF('day', first_order_date, last_order_date) AS customer_lifetime_days
    FROM aggregate_1
    ORDER BY
        total_orders DESC
), join_1 AS (
    SELECT
        order_1.customer_key,
        order_1.total_orders,
        order_1.total_gross_sales,
        order_1.total_net_sales,
        order_1.total_discounts,
        order_1.total_taxes,
        order_1.customer_lifetime_days,
        dim_customers.name,
        dim_customers.address,
        dim_customers.region,
        dim_customers.nation,
        dim_customers.phone_number,
        dim_customers.account_balance,
        dim_customers.market_segment,
        dim_customers.lifetime_value,
        dim_customers.is_high_value,
        dim_customers.is_mid_value,
        dim_customers.is_low_value
    FROM order_1
    LEFT JOIN dim_customers
        USING (customer_key)
), untitled_sql AS (
    SELECT
        *
    FROM join_1
)
SELECT
    *
FROM untitled_sql