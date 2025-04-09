with 

source as (

    select * from {{ source('fabric_sa_demo', 'accounts') }} -- Use your defined source

),

renamed as (

    select
        -- Business Key
        ID AS ACCOUNT_ID, 

        -- Attributes for Satellite Payload / Hashdiff
        NAME AS COMPANY_NAME,
        TYPE AS ACCOUNT_TYPE,
        BILLING_STREET,
        BILLING_CITY,
        BILLING_STATE,
        BILLING_POSTAL_CODE,
        BILLING_COUNTRY,
        PHONE,
        FAX,
        ACCOUNT_NUMBER,
        WEBSITE,
        SIC,
        INDUSTRY,
        ANNUAL_REVENUE,
        NUMBER_OF_EMPLOYEES,
        OWNERSHIP,
        DESCRIPTION AS ACCOUNT_DESCRIPTION,
        RATING AS ACCOUNT_RATING,
        ACCOUNT_SOURCE,
        CUSTOMER_PRIORITY_C,
        SLA_C,
        ACTIVE_C,
        NUMBEROF_LOCATIONS_C,
        UPSELL_OPPORTUNITY_C,

        -- Other useful columns (maybe not in hashdiff but in payload)
        OWNER_ID,
        PARENT_ID, 

        -- Metadata from source
        IS_DELETED,
        CREATED_DATE,
        LAST_MODIFIED_DATE,
        SYSTEM_MODSTAMP,
        CREATED_DATETIMESTAMP,
        MODIFIED_DATETIMESTAMP,

        -- Calculated DV Columns ---------------

        -- 1. Load Timestamp (using modification date as a proxy)
        COALESCE(MODIFIED_DATETIMESTAMP, CREATED_DATETIMESTAMP, GETDATE()) AS dbt_load_ts,

        -- 2. Record Source
        'Salesforce Accounts' as record_source,

        -- 3. Hub Hash Key (ensure casting and null handling)
        CAST(HASHBYTES('MD5',
             UPPER(TRIM(COALESCE(CAST(ID AS VARCHAR(255)), '-1')))
            ) AS BINARY(16)
        ) AS h_account_hk

        ---------------------------------------

    from source
    WHERE IS_DELETED = 0 OR IS_DELETED IS NULL -- Exclude deleted records

)

select * from renamed