{{
  config(
    materialized='incremental',
    unique_key='submtg_mbr_id'
  )
}}

WITH base_data AS (
    SELECT DISTINCT
        stg.distr_submtg_mbr_id AS submtg_mbr_id,
        stg.mbr_id AS hco_id,
        m.mbr_nm AS hco_nm,
        stg.mbr_id,
        m.mbr_nm,
        CURRENT_TIMESTAMP AS crt_ts,
        '{{ var("distr_src_typ")}}' AS crt_usr_nm,
        CURRENT_TIMESTAMP AS upd_ts,
        '{{ var("distr_src_typ")}}' AS upd_usr_nm
    FROM {{ ref('med_surg_mbr_mgmt') }} AS stg
    INNER JOIN {{ ref('stg_rdm_mbr_dim') }} AS m
        ON m.mbr_id = stg.mbr_id
    INNER JOIN {{ ref('stg_mbr_id') }} AS ms
        ON ms.mbr_id = stg.mbr_id
    WHERE stg.assoc_w_submtg_mbr = 'N'
      AND stg.distr_src_typ = '{{ var("distr_src_typ")}}'
      AND NOT EXISTS (
          SELECT 1
          FROM {{ this }} AS l
          WHERE l.submtg_mbr_id = stg.distr_submtg_mbr_id
            AND UPPER(l.hco_id) = UPPER(CAST(stg.mbr_id AS STRING))
      )
)

SELECT *
FROM base_data