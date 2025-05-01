WITH source AS (
    SELECT
        PatientId as patient_id,
        PatientFullName AS patient_name,
        {{ standardize_date('DOB', 'DD-MM-YYYY') }},
        {{ standardize_height('HeightM', 'm') }},
        {{ standardize_weight('WeightStone', 'stone') }},
        provider
    FROM {{ ref('client_3_source_data') }}
)
SELECT * FROM source