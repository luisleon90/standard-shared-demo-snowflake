SELECT
    mbr_skey AS member_skey,
    sys_skey AS system_skey,
    cmpy_cd AS company_code,
    mbr_sts_cd AS member_status_code
FROM {{ source('poc', 'rdm_mbr_cmpy_dim') }}
WHERE member_status_code IN ('A', 'P', 'S', 'B')