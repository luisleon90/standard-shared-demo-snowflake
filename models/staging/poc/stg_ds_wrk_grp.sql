with 

source as (

    select * from {{ source('poc', 'ds_wrk_grp') }}

),

renamed as (

    select

    from source

)

select * from renamed
