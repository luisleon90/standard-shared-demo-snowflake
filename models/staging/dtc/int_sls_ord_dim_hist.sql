
SELECT 
    x.SLS_ORD_KEY,
    COALESCE(CASE WHEN y.ACCT_KEY = 0 THEN NULL ELSE y.ACCT_NBR END, z.BAN) AS BAN,
    y.BILLING_SYS_NM
FROM {{ ref('stg_sls_ord_dim_hist') }} x
LEFT JOIN {{ ref('stg_acct_ban_xref') }} y 
    ON x.ACCT_KEY = y.ACCT_KEY 
LEFT JOIN {{ ref('stg_sls_ord_dim_acct_audit') }} z 
    ON x.SLS_ORD_KEY = z.SLS_ORD_KEY
WHERE y.BILLING_SYS_NM = 'ENABLER'
