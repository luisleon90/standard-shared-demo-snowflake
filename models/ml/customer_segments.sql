{{
    config(
        materialized='table',
        tags=['ml', 'customer_segmentation']
    )
}}

WITH customer_features AS (
    -- Using the same feature set as the training model
    SELECT
        customer_key,
        account_balance,
        lifetime_value,
        CASE WHEN region = 'AFRICA' THEN 1 ELSE 0 END AS region_africa,
        CASE WHEN region = 'MIDDLE EAST' THEN 1 ELSE 0 END AS region_middle_east,
        CASE WHEN region = 'ASIA' THEN 1 ELSE 0 END AS region_asia,
        CASE WHEN region = 'EUROPE' THEN 1 ELSE 0 END AS region_europe,
        CASE WHEN region = 'AMERICA' THEN 1 ELSE 0 END AS region_america,
        CASE WHEN market_segment = 'AUTOMOBILE' THEN 1 ELSE 0 END AS segment_automobile,
        CASE WHEN market_segment = 'BUILDING' THEN 1 ELSE 0 END AS segment_building,
        CASE WHEN market_segment = 'FURNITURE' THEN 1 ELSE 0 END AS segment_furniture,
        CASE WHEN market_segment = 'MACHINERY' THEN 1 ELSE 0 END AS segment_machinery,
        CASE WHEN market_segment = 'HOUSEHOLD' THEN 1 ELSE 0 END AS segment_household,
        CASE WHEN is_high_value = 'true' THEN 1 ELSE 0 END AS is_high_value_flag,
        CASE WHEN is_mid_value = 'true' THEN 1 ELSE 0 END AS is_mid_value_flag,
        CASE WHEN is_low_value = 'true' THEN 1 ELSE 0 END AS is_low_value_flag
    FROM {{ ref('dim_customers', v=2) }}
    WHERE account_balance IS NOT NULL
    AND lifetime_value IS NOT NULL
),

-- Apply the k-means model to get cluster assignments
cluster_predictions AS (
    SELECT * FROM {{ dbt_ml.predict(ref('model_customer_segmentation'), 'customer_features') }}
),

-- Join with original customer data for a complete view
customer_data AS (
    SELECT
        c.customer_key,
        c.name,
        c.region,
        c.nation,
        c.market_segment,
        c.account_balance,
        c.lifetime_value,
        c.is_high_value,
        c.is_mid_value,
        c.is_low_value,
        p.centroid_id AS segment_id
    FROM {{ ref('dim_customers', v=2) }} c
    INNER JOIN cluster_predictions p
    ON c.customer_key = p.customer_key
)

-- Add meaningful segment labels based on analysis of cluster characteristics
SELECT
    cd.*,
    CASE
        WHEN segment_id = 0 THEN 'High Value Global'
        WHEN segment_id = 1 THEN 'Mid-tier Regional'
        WHEN segment_id = 2 THEN 'Budget Conscious'
        WHEN segment_id = 3 THEN 'Growth Potential'
        ELSE 'Uncategorized'
    END AS segment_name
FROM customer_data cd