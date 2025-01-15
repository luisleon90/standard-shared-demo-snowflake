{{
  config(
    materialized='incremental',
    unique_key='submtg_mbr_id'
  )
}}

WITH wrk_grp_key_cte AS (
    SELECT wrk_grp_key
    FROM {{ ref('stg_ds_wrk_grp') }}
    WHERE wrk_grp_desc = 'DDS-Distributor Data Submission'
),

insert_cte AS (
    SELECT DISTINCT
        submtg_mbr_id,
        1400 AS wrk_grp_key, -- Hardcoded value per logic
        CURRENT_TIMESTAMP AS crt_ts,
        '{{ var("distr_src_typ", "default_value") }}' AS crt_usr_nm,
        CURRENT_TIMESTAMP AS upd_ts,
        '{{ var("distr_src_typ", "default_value") }}' AS upd_usr_nm
    FROM {{ ref('ds_data_submsn_ctrl') }}
    WHERE dds_only = 'Y'
      AND submtg_mbr_id NOT IN (
          SELECT submtg_mbr_id
          FROM {{ this }}
          WHERE wrk_grp_key = (SELECT wrk_grp_key FROM wrk_grp_key_cte)
      )
)

SELECT *
FROM insert_cte
