WITH defect_data AS (
    SELECT
        lot_id,
        wafer_id,
        step_name,
        defects,
        CASE 
            WHEN defects = 0 THEN 'No Defects'
            WHEN defects <= 5 THEN 'Low'
            WHEN defects <= 10 THEN 'Medium'
            ELSE 'High'
        END AS defect_severity
    FROM {{ ref('stg_fab_data') }}
)

SELECT
    lot_id,
    wafer_id,
    step_name,
    defects,
    defect_severity,
    CURRENT_TIMESTAMP AS created_at
FROM defect_data