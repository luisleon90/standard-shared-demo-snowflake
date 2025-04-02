# 📦 Creating Remote LLM Models with `dbt run-operation`

You can set up your remote LLM models in BigQuery using the `create_remote_llm_model` macro from the command line. Below are examples for various models including Gemini, PaLM, and Claude.

---

### ✅ Create Gemini Pro Model

```bash
dbt run-operation create_remote_llm_model --args '{
  "project_id": "sales-demo-project-314714",
  "dataset_name": "partner_ai_models",
  "model_name": "gemini_pro",
  "connection_id": "partner_ai",
  "endpoint_name": "gemini-1.0-pro",
  "source_name": "llm_models"
}'
```

---

### 🖼️ Create Gemini Pro Vision Model

```bash
dbt run-operation create_remote_llm_model --args '{
  "project_id": "sales-demo-project-314714",
  "dataset_name": "partner_ai_models",
  "model_name": "gemini_pro_vision",
  "connection_id": "partner_ai",
  "endpoint_name": "gemini-1.0-pro-vision",
  "source_name": "llm_models"
}'
```

---

### 🧠 Create PaLM 2 Model

```bash
dbt run-operation create_remote_llm_model --args '{
  "project_id": "sales-demo-project-314714",
  "dataset_name": "partner_ai_models",
  "model_name": "palm2",
  "connection_id": "partner_ai",
  "endpoint_name": "text-bison@002",
  "source_name": "llm_models"
}'
```

---

### 🤖 Create Claude Model (if available)

```bash
dbt run-operation create_remote_llm_model --args '{
  "project_id": "sales-demo-project-314714",
  "dataset_name": "partner_ai_models",
  "model_name": "claude",
  "connection_id": "anthropic_ai",
  "endpoint_name": "claude-3-sonnet@20240229",
  "source_name": "llm_models"
}'
```