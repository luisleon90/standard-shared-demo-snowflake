with 

source as (

    select * from {{ source('fabric_sa_demo', 'accounts') }}

),

renamed as (

    select
        ID AS ACCOUNT_ID,
        IS_DELETED,
        MASTER_RECORD_ID,
        NAME AS COMPANY_NAME,
        TYPE,
        PARENT_ID,
        BILLING_STREET,
        BILLING_CITY,
        BILLING_STATE,
        BILLING_POSTAL_CODE,
        BILLING_COUNTRY,
        BILLING_LATITUDE,
        BILLING_LONGITUDE,
        BILLING_GEOCODE_ACCURACY,
        SHIPPING_STREET,
        SHIPPING_CITY,
        SHIPPING_STATE,
        SHIPPING_POSTAL_CODE,
        SHIPPING_COUNTRY,
        SHIPPING_LATITUDE,
        SHIPPING_LONGITUDE,
        SHIPPING_GEOCODE_ACCURACY,
        PHONE,
        FAX,
        ACCOUNT_NUMBER,
        WEBSITE,
        PHOTO_URL,
        SIC,
        INDUSTRY,
        ANNUAL_REVENUE,
        NUMBER_OF_EMPLOYEES,
        OWNERSHIP,
        TICKER_SYMBOL,
        DESCRIPTION,
        RATING,
        SITE,
        OWNER_ID,
        CREATED_DATE,
        CREATED_BY_ID,
        LAST_MODIFIED_DATE,
        LAST_MODIFIED_BY_ID,
        SYSTEM_MODSTAMP,
        LAST_ACTIVITY_DATE,
        LAST_VIEWED_DATE,
        LAST_REFERENCED_DATE,
        JIGSAW,
        JIGSAW_COMPANY_ID,
        CLEAN_STATUS,
        ACCOUNT_SOURCE,
        DUNS_NUMBER,
        TRADESTYLE,
        NAICS_CODE,
        NAICS_DESC,
        YEAR_STARTED,
        SIC_DESC,
        DANDB_COMPANY_ID,
        OPERATING_HOURS_ID,
        CUSTOMER_PRIORITY_C,
        SLA_C,
        ACTIVE_C,
        NUMBEROF_LOCATIONS_C,
        UPSELL_OPPORTUNITY_C,
        SLASERIAL_NUMBER_C,
        SLAEXPIRATION_DATE_C,
        DELETED_DATETIMESTAMP,
        CREATED_DATETIMESTAMP,
        MODIFIED_DATETIMESTAMP

    from source

)

select * from renamed
