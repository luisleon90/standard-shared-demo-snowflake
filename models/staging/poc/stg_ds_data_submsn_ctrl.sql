with 

source as (

    select * from {{ source('poc', 'ds_data_submsn_ctrl') }}

),

renamed as (

    select

    from source

)

select * from renamed
