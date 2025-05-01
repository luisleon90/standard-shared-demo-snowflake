WITH source AS (
    SELECT
        PatientID as patient_id,
        FullName as patient_name,
        {{ standardize_date('BirthDate', 'YYYY-DD-MM') }} ,
        {{ standardize_height('HeightCM', 'cm') }} ,
        {{ standardize_weight('WeightKG', 'kg') }}, 
        Provider
    FROM {{ ref('client_1_source_data') }}
)
SELECT * FROM source

