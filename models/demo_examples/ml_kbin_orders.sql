{{ config(
    materialized='view'
) }}

-- bin our sales columns
{{ dbt_ml_preprocessing.k_bins_discretizer( 
        ref('fct_orders'),
        [
            'gross_item_sales_amount'
        ],
        n_bins = 10
    ) 
}}