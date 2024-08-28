with 

source as (

    select * from {{ source('work_order', 'acct_ban_xref') }}

),

renamed as (

    select
        acct_key,
        acct_nbr,
        billing_sys_nm

    from source

)

select * from renamed
