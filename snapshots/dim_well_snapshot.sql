-- snapshots/oil_wells_snapshot.sql
{% snapshot dim_well_snapshot %}
{{
    config(
      target_schema='kbrock_snapshots',
      unique_key='well_id',
      updated_at = 'last_updated_date',
      strategy='check',
      check_cols=['well_name', 'location', 'drilling_company']
    )
}}

select 
    well_id,
    well_name,
    location,
    drilling_company,
    created_date,
    last_updated_date,
    --{{ dbt_utils.generate_surrogate_key(['well_id', 'well_name']) }} as well_surrogate_key
from {{ ref('stg_raw_well') }}  -- referencing staged raw_well data

{% endsnapshot %}
