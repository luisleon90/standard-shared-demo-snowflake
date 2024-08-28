with 

source as (

    select * from {{ source('work_order', 'sls_ord_dim_acct_audit') }}

),

renamed as (

    select
        sls_ord_key,
        ban

    from source

)

select * from renamed
