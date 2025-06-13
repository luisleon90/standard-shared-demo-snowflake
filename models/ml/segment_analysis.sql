{{
    config(
        materialized='table',
        tags=['ml', 'analytics']
    )
}}

WITH segment_data AS (
    SELECT
        segment_name,
        segment_id,
        COUNT(*) AS customer_count,
        AVG(lifetime_value) AS avg_lifetime_value,
        AVG(account_balance) AS avg_account_balance,
        COUNTIF(is_high_value = 'true') / COUNT(*) AS pct_high_value,
        COUNTIF(is_mid_value = 'true') / COUNT(*) AS pct_mid_value,
        COUNTIF(is_low_value = 'true') / COUNT(*) AS pct_low_value
    FROM {{ ref('customer_segments') }}
    GROUP BY segment_name, segment_id
),

region_distribution AS (
    SELECT
        segment_name,
        region,
        COUNT(*) AS region_count,
        COUNT(*) / SUM(COUNT(*)) OVER(PARTITION BY segment_name) AS region_pct
    FROM {{ ref('customer_segments') }}
    GROUP BY segment_name, region
),

market_segment_distribution AS (
    SELECT
        segment_name,
        market_segment,
        COUNT(*) AS segment_count,
        COUNT(*) / SUM(COUNT(*)) OVER(PARTITION BY segment_name) AS segment_pct
    FROM {{ ref('customer_segments') }}
    GROUP BY segment_name, market_segment
)

SELECT
    sd.*,
    (
        SELECT ARRAY_AGG(STRUCT(region, region_count, region_pct))
        FROM region_distribution rd 
        WHERE rd.segment_name = sd.segment_name
    ) AS region_breakdown,
    (
        SELECT ARRAY_AGG(STRUCT(market_segment, segment_count, segment_pct))
        FROM market_segment_distribution msd
        WHERE msd.segment_name = sd.segment_name
    ) AS market_segment_breakdown
FROM segment_data sd
ORDER BY segment_id