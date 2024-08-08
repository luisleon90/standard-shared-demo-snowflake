
with 

source as (

    select * from {{ source('salesforce', 'contacts') }}

),

renamed as (

    select
        batchid as batch_key,
        companyextid as companyext_key,
        first_name,
        last_name,
        email,
        country,
        contactid,
        datecreated,
        modifieddate

    from source

)

select * from renamed
