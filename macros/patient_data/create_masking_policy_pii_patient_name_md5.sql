{% macro create_masking_policy_pii_patient_name_md5(node_database,node_schema) %}
    
    CREATE MASKING POLICY IF NOT EXISTS {{node_database}}.{{node_schema}}.pii_patient_name_md5 AS (val string) 
  RETURNS string ->
        CASE 
            WHEN CURRENT_ROLE() IN ('ACCOUNT_ADMIN') THEN val
            ELSE MD5(val)
        END;
{% endmacro %}