WITH raw_fab_data AS (
    SELECT
        CAST(FAB_ID AS STRING) AS fab_id,
        CAST(Lot_ID AS STRING) AS lot_id,
        CAST(Wafer_ID AS STRING) AS wafer_id,
        CAST(Step_Name AS STRING) AS step_name,
        CAST(Equipment_ID AS STRING) AS equipment_id,
        CAST(Recipe AS STRING) AS recipe,
        CAST(Process_Time AS FLOAT) AS process_time,
        CAST(Yield AS FLOAT) AS yield,
        CAST(Defects AS INT) AS defects,
        CAST(Temperature AS FLOAT) AS temperature,
        CAST(Pressure AS FLOAT) AS pressure
    FROM  {{ ref('fab_data') }}
)

SELECT
    fab_id,
    lot_id,
    wafer_id,
    step_name,
    equipment_id,
    recipe,
    process_time,
    yield,
    defects,
    temperature,
    pressure,
    CURRENT_TIMESTAMP AS created_at
FROM raw_fab_data