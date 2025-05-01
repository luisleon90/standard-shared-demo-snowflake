WITH source AS (
    SELECT
        patient_id,
        full_name AS patient_name,
        {{ standardize_date('birth_date', 'MM/DD/YYYY') }},
        {{ standardize_height('height_in', 'in') }},
        {{ standardize_weight('weight_lbs', 'lbs') }},
        provider
    FROM {{ ref('client_2_source_data') }}
)
SELECT * FROM source