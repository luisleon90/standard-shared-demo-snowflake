with 

source as (

    select * from {{ source('poc', 'rdm_mbr_dim') }}

),

renamed as (

    select

    from source

)

select * from renamed
