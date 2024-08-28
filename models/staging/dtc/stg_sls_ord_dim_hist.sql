with 

source as (

    select * from {{ source('work_order', 'sls_ord_dim_hist') }}

),

renamed as (

    select
        sls_ord_key,
        sls_ord_nbr,
        acct_key,
        sls_ord_sts_key,
        sls_ord_typ_key,
        sls_ord_dt,
        sls_ord_act_desc,
        sls_ord_agnt_key,
        src_id,
        src_rec_updt_ts

    from source

)

select * from renamed
