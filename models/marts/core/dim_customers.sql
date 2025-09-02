{{
    config(
        materialized = 'table',
        transient=false
    )
}}

WITH customer AS (

    SELECT * FROM {{ ref('stg_tpch_customers') }}

),

nation AS (

    SELECT * FROM {{ ref('stg_tpch_nations') }}
),

region AS (

    SELECT * FROM {{ ref('stg_tpch_regions') }}

),

customer_flags AS (
    SELECT * FROM {{ ref('customer_flags') }}
),

final AS (
    SELECT
        customer.customer_key,
        customer.name,
        customer.address,
        --- Break the contract 
        -- nation.nation_key as nation_key, 
        nation.name AS nation,
        --- Break the contract again
        -- region.region_key as region_key,
        region.name AS region,
        customer.phone_number,
        customer.account_balance,
        customer.market_segment,
        customer_flags.lifetime_value,
        customer_flags.is_high_value,
        customer_flags.is_mid_value,
        customer_flags.is_low_value
    FROM
        customer
        INNER JOIN nation
            ON customer.nation_key = nation.nation_key
        INNER JOIN region
            ON nation.region_key = region.region_key
        LEFT JOIN customer_flags
            ON customer.customer_key = customer_flags.customer_key
)

SELECT *
FROM
    final
ORDER BY
    customer_key
