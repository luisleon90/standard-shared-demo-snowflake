{% macro create_remote_llm_model(
    project_id,
    dataset_name,
    model_name,
    connection_id,
    endpoint_name,
    source_name='llm_models'
) %}

{% set full_model_name = project_id ~ '.' ~ dataset_name ~ '.' ~ model_name %}
{% set full_connection = 'projects/' ~ project_id ~ '/locations/us/connections/' ~ connection_id %}

-- Step 1: Create the remote BigQuery ML model
{% set query %}
CREATE OR REPLACE MODEL
`{{ full_model_name }}`
REMOTE WITH CONNECTION `{{ full_connection }}`
OPTIONS (ENDPOINT = '{{ endpoint_name }}');
{% endset %}

{% do run_query(query) %}

-- Step 2: Prepare the YAML string
{% set source_yaml_lines = [
  'version: 2',
  '',
  'sources:',
  '  - name: ' ~ source_name,
  '    database: ' ~ project_id,
  '    schema: ' ~ dataset_name,
  '    tables:',
  '      - name: ' ~ model_name,
  '        description: "Remote LLM model connecting to ' ~ endpoint_name ~ '"'
] %}

{% set source_yaml = source_yaml_lines | join('\n') %}

-- Step 3: Log the YAML string
{% do log("Source YAML definition:\n" ~ source_yaml, info=True) %}
{% do log("Remote LLM model created. You can now reference it using source('" ~ source_name ~ "', '" ~ model_name ~ "')", info=True) %}

{% endmacro %}
