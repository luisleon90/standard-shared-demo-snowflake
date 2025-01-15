{{
  config(
    materialized='incremental',
    unique_key='submtg_mbr_id'
  )
}}

WITH filtered_stg AS (
    SELECT DISTINCT
        stg.distr_submtg_mbr_id AS submtg_mbr_id,
        'This member is associated with a submitting member and will not be considered for data submission.' AS note
    FROM {{ ref('ds_data_submsn_ctrl') }} AS c
    JOIN {{ ref('med_surg_mbr_mgmt') }} AS stg
        ON stg.distr_submtg_mbr_id = c.submtg_mbr_id
    WHERE stg.assoc_w_submtg_mbr = 'Y'
      AND c.dds_only = 'Y'
      AND stg.distr_src_typ = '{{ var("distr_src_typ", "default_value") }}'
)

SELECT *
FROM filtered_stg