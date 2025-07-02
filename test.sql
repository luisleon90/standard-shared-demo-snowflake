CREATE TABLE miguel_cepo_gas7 AS
SELECT
    CASE
        WHEN cups LIKE 'ES%' THEN 'España'
        WHEN cups LIKE 'PT%' THEN 'Portugal'
    END AS pais,
    c.cod_contrato,
    c.cups,
    sum(d.imp_importe_tot) AS importe_cap
FROM
    cdc.gtl_cfi_dco_calculo_ora c
INNER JOIN cdc.gtl_cfi_det_dco_calcul_ora d ON
    c.cod_contrato = d.cod_contrato
    AND c.ide_dco_calcul_cfi = d.ide_dco_calcul_cfi
WHERE
    c.cod_est_calcu_cfi = '00002'
    AND d.tip_cpt_imp_factrn IN ('TGV', 'TGI', 'TGP', 'TGQ', 'TGR', 'TGS', 'TGT', 'TGU')
GROUP BY
    1, 2, 3