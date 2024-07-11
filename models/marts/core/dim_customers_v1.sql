{{
    config(
        materialized = 'table',
        transient=false
    )
}}

WITH customer AS (

    SELECT * FROM {{ ref('stg_tpch_customers') }}

)

, nation AS (

    SELECT * FROM {{ ref('stg_tpch_nations') }}
)

, region AS (

    SELECT * FROM {{ ref('stg_tpch_regions') }}

)

, customer_tier AS (

    SELECT * FROM {{ ref('customer_tier') }}

)

, final AS (
    SELECT
        customer.customer_key
        , customer.name
        , customer.address
        {# nation.nation_key as nation_key, #}
        , nation.name
            AS nation
            {# region.region_key as region_key, #}
            , region.name AS region
            , customer.phone_number
            , customer.account_balance
            , customer.market_segment
            , customer_tier.lifetime_value
            , customer_tier.tier_name
        FROM
            customer
            INNER JOIN nation
                ON customer.nation_key = nation.nation_key
            INNER JOIN region
                ON nation.region_key = region.region_key
            LEFT JOIN customer_tier
                ON customer.customer_key = customer_tier.customer_key
    )

    SELECT *
    FROM
        final
    ORDER BY
        customer_key
