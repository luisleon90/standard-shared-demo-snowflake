{{ config(materialized='incremental', unique_key='id') }}

SELECT *
FROM source_data
WHERE timestamp > (SELECT MAX(timestamp) FROM {{ this }})