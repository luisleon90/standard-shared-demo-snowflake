with 

source as (

    select * from {{ source('poc', 'rdm_sys_dim') }}

),

renamed as (

    select

    from source

)

select * from renamed
