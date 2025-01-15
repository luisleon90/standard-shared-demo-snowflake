        SELECT DISTINCT
          m.mbr_id
        , s.sys_id
        , CASE WHEN sc.submtg_mbr_id IS NULL THEN 0 ELSE 1 END AS is_submtg_mbr

        FROM {{ ref('stg_rdm_mbr_dim') }} AS m
        INNER JOIN  {{ ref('stg_rdm_mbr_cmpy_dim') }} AS mc ON m.mbr_skey = mc.mbr_skey
        INNER JOIN  {{ ref('stg_rdm_sys_dim') }} AS s ON mc.sys_skey = s.sys_skey
       LEFT JOIN  {{ ref('stg_ds_data_submsn_ctrl') }} AS sc ON m.mbr_id = sc.submtg_mbr_id AND sc.dds_only = 'N'
        WHERE mc.mbr_sts_cd IN ('A', 'P', 'S', 'B');