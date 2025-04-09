with 

source as (

    select * from {{ source('fabric_sa_demo', 'leads') }}

),

renamed as (

    select
        ID AS LEAD_ID,
        CONTACT_ID,
        FIRST_NAME,
        LAST_NAME,
        COMPANY,
        EMAIL,
        STATUS,
        SOURCE,
        CREATED_DATE,
        PHONE,
        DESCRIPTION,
        INDUSTRY,
        STREET,
        CITY,
        STATE,
        POSTAL_CODE,
        COUNTRY,
        DELETED_DATETIMESTAMP,
        CREATED_DATETIMESTAMP,
        MODIFIED_DATETIMESTAMP

    from source

)

select * from renamed
