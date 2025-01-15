{{
  config(
    materialized='incremental',
    unique_key='submtg_mbr_id'
  )
}}

WITH base_data AS (
    SELECT DISTINCT
        stg.distr_submtg_mbr_id AS submtg_mbr_id,
        m.mbr_nm AS submtg_mbr_nm,
        CASE 
            WHEN stg.assoc_w_submtg_mbr = 'Y'
                 AND stg.distr_src_typ = '{{ var("distr_src_typ") }}'
                 AND EXISTS (
                     SELECT 1
                     FROM {{ this }}
                     WHERE submtg_mbr_id = stg.distr_submtg_mbr_id
                       AND dds_only = 'Y'
                 ) THEN 'N'
            ELSE 'Y'
        END AS dds_only
    FROM {{ ref('med_surg_mbr_mgmt') }} AS stg
    INNER JOIN {{ ref('stg_rdm_mbr_dim') }} AS m
        ON stg.distr_submtg_mbr_id = m.mbr_id
    INNER JOIN {{ ref('stg_mbr_id') }} AS ms
        ON ms.mbr_id = stg.mbr_id
    WHERE stg.distr_src_typ = '{{ var("distr_src_typ") }}'
)

SELECT *
FROM base_data

{% if is_incremental() %}
WHERE submtg_mbr_id NOT IN (
    SELECT submtg_mbr_id
    FROM {{ this }}
)
{% endif %}
