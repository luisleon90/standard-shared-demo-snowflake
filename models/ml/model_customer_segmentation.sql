{{
    config(
        materialized='model',
        tags = ['ml', 'model'],
        ml_config={
            'model_type': 'kmeans',
            'num_clusters': 4,
            'standardize_features': true,
            'max_iterations': 50,
            'early_stop': true,
            'distance_type': 'cosine'
        }
    )
}}

-- Select relevant features for clustering from the dim_customers model
SELECT
    customer_key,
    account_balance,
    lifetime_value,
    -- One-hot encode categorical variables
    CASE WHEN region = 'AFRICA' THEN 1 ELSE 0 END AS region_africa,
    CASE WHEN region = 'MIDDLE EAST' THEN 1 ELSE 0 END AS region_middle_east,
    CASE WHEN region = 'ASIA' THEN 1 ELSE 0 END AS region_asia,
    CASE WHEN region = 'EUROPE' THEN 1 ELSE 0 END AS region_europe,
    CASE WHEN region = 'AMERICA' THEN 1 ELSE 0 END AS region_america,
    -- Market segment encoding
    CASE WHEN market_segment = 'AUTOMOBILE' THEN 1 ELSE 0 END AS segment_automobile,
    CASE WHEN market_segment = 'BUILDING' THEN 1 ELSE 0 END AS segment_building,
    CASE WHEN market_segment = 'FURNITURE' THEN 1 ELSE 0 END AS segment_furniture,
    CASE WHEN market_segment = 'MACHINERY' THEN 1 ELSE 0 END AS segment_machinery,
    CASE WHEN market_segment = 'HOUSEHOLD' THEN 1 ELSE 0 END AS segment_household,
    -- Binary flags
    CASE WHEN is_high_value = 'true' THEN 1 ELSE 0 END AS is_high_value_flag,
    CASE WHEN is_mid_value = 'true' THEN 1 ELSE 0 END AS is_mid_value_flag,
    CASE WHEN is_low_value = 'true' THEN 1 ELSE 0 END AS is_low_value_flag
FROM {{ ref('dim_customers', v=2) }}
WHERE account_balance IS NOT NULL
AND lifetime_value IS NOT NULL