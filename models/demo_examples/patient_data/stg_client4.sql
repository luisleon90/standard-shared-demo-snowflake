WITH source AS (
    SELECT
        PatientId as patient_id,
        PatientFullName AS patient_name,
        {{ standardize_date('DOB', 'DD-MM-YYYY') }},
        {{ standardize_height('HeightFt', 'ft') }},
        {{ standardize_weight('WeightStone', 'stone') }},
        provider
    FROM {{ ref('client_4_source_data') }}
)
SELECT * FROM source