SELECT
  text,
  label,
  CONCAT('Please categorize this movie review as either Positive or Negative. Here is an example. Review: I dislike this movie, Sentiment: Negative',' Review: review Sentiment:') as prompt_template,
  ml_generate_text_llm_result as llm_result
FROM
  ML.GENERATE_TEXT(
    MODEL {{ source('llm_models', 'gemini_pro') }},
    (
    SELECT
      CONCAT('Please categorize this movie review as either Positive or Negative. Here is an example. Review: I dislike this movie, Sentiment: Negative',' Review: ', text, ', Sentiment:') AS prompt,
      text,
      label
    FROM
      {{ source('raw_ai', 'smallimdbreviews') }}
    LIMIT
      10 ),
    STRUCT(0.2 AS temperature,
      50 AS max_output_tokens,
      0.8 AS top_p,
      40 AS top_k, TRUE AS flatten_json_output))