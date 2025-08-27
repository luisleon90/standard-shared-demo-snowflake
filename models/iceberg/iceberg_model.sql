{{
    config(
        materialized='table',
        catalog_name = my_bigquery_iceberg_catalog
    )
}}

select * from {{ ref('fct_orders') }}