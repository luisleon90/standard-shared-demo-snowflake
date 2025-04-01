/*
BigQuery LLM Setup
https://www.youtube.com/watch?v=TmDRdAD9sOI

Create a connection
{Model ID of dataset created for Vertex AI}
{Connection ID of External connections Vertex AI}
ENDPOINT = {Remote LLM Name}

dbt Service Account Needs: BigQuery Connection User and VertexAI User Roles
*/

CREATE OR REPLACE MODEL
`sales-demo-project-314714.partner_ai_models.model`
REMOTE WITH CONNECTION `projects/sales-demo-project-314714/locations/us/connections/partner_ai`
OPTIONS (ENDPOINT = 'gemini-1.0-pro');