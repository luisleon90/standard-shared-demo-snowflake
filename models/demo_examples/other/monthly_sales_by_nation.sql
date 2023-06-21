{{
    config(
         enabled = true
    )
}}

WITH customers AS (
    SELECT * FROM {{ ref('dim_customers') }}
)

, orders AS (
    SELECT *
    -- , DATE_TRUNC('month', order_date)
    FROM {{ ref('fct_orders') }}
)

, final AS (
    SELECT
        {{ dbt_utils.generate_surrogate_key(['date_month', 'nation', 'region','market_segment']) }} as surrogate_key_hash
        , ds.date_month
        , c.nation
        , c.region
        , c.market_segment
        , SUM(o.gross_item_sales_amount) AS gross_item_sales_amount
    FROM
        ({{ dbt_utils.date_spine(
            datepart="month",
            start_date="cast('1995-01-01' as date)",
            end_date="cast(CURRENT_DATE() as date)"
        )
        }}) AS ds
        LEFT JOIN
            customers AS c
        LEFT JOIN
            orders AS o
            ON DATE_TRUNC('month', o.order_date) = ds.date_month
            AND o.customer_key = c.customer_key
    WHERE
        gross_item_sales_amount IS NOT NULL
        -- AND o.status_code = 'F'    -- Filter by completed orders
        AND c.region = 'ASIA' -- Filter by a specific region
    GROUP BY
        ds.date_month
        , c.nation
        , c.region
        , c.market_segment
)

SELECT *
FROM final
