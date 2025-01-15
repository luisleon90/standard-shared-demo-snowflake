{{
  config(
    materialized='incremental', 
    
  )
}}

WITH base_mapping AS (
    SELECT
        m.mbr_id,
        m.sys_id,
        first_value(s.sys_id) OVER (
            PARTITION BY m.mbr_id
            ORDER BY s.actv_flg DESC, COALESCE(s.sts_cd, 'Z'), s.cmpy_cd, s.sys_id
        ) AS distr_submtg_mbr_id
    FROM {{ ref('hierarchy_mbr_sys_map') }} AS m
    INNER JOIN {{ ref('stg_rdm_sys_dim') }} AS s
        ON m.sys_id = s.sys_id
),

aggregated_data AS (
    SELECT
        m.mbr_id,
        m.distr_submtg_mbr_id,
        CASE
            WHEN SUM(m_same_sys.is_submtg_mbr) > 0 THEN 'Y'
            ELSE 'N'
        END AS assoc_w_submtg_mbr
    FROM base_mapping AS m
    INNER JOIN {{ ref('hierarchy_mbr_sys_map') }} AS m_same_sys
        ON m.sys_id = m_same_sys.sys_id
    GROUP BY m.mbr_id, m.distr_submtg_mbr_id
)

SELECT
    mbr_id,
    distr_submtg_mbr_id,
    assoc_w_submtg_mbr,
    '{{ var("distr_src_typ") }}' AS distr_src_typ
FROM aggregated_data
