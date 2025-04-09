with 

source as (

    select * from {{ source('fabric_sa_demo', 'contacts') }}

),

renamed as (

    select
        ID AS CONTACT_ID,
        IS_DELETED,
        MASTER_RECORD_ID,
        ACCOUNT_ID,
        LAST_NAME,
        FIRST_NAME,
        SALUTATION,
        NAME,
        OTHER_STREET,
        OTHER_CITY,
        OTHER_STATE,
        OTHER_POSTAL_CODE,
        OTHER_COUNTRY,
        OTHER_LATITUDE,
        OTHER_LONGITUDE,
        OTHER_GEOCODE_ACCURACY,
        MAILING_STREET,
        MAILING_CITY,
        MAILING_STATE,
        MAILING_POSTAL_CODE,
        MAILING_COUNTRY,
        MAILING_LATITUDE,
        MAILING_LONGITUDE,
        MAILING_GEOCODE_ACCURACY,
        PHONE,
        FAX,
        MOBILE_PHONE,
        HOME_PHONE,
        OTHER_PHONE,
        ASSISTANT_PHONE,
        REPORTS_TO_ID,
        EMAIL,
        TITLE,
        DEPARTMENT,
        ASSISTANT_NAME,
        LEAD_SOURCE,
        BIRTHDATE,
        DESCRIPTION,
        OWNER_ID,
        CREATED_DATE,
        CREATED_BY_ID,
        LAST_MODIFIED_DATE,
        LAST_MODIFIED_BY_ID,
        SYSTEM_MODSTAMP,
        LAST_ACTIVITY_DATE,
        LAST_CUREQUEST_DATE,
        LAST_CUUPDATE_DATE,
        LAST_VIEWED_DATE,
        LAST_REFERENCED_DATE,
        EMAIL_BOUNCED_REASON,
        EMAIL_BOUNCED_DATE,
        IS_EMAIL_BOUNCED,
        PHOTO_URL,
        JIGSAW,
        JIGSAW_CONTACT_ID,
        CLEAN_STATUS,
        INDIVIDUAL_ID,
        LEVEL_C,
        LANGUAGES_C,
        DELETED_DATETIMESTAMP,
        CREATED_DATETIMESTAMP,
        MODIFIED_DATETIMESTAMP

    from source

)

select * from renamed
