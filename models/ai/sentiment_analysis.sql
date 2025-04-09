SELECT
  text,
  label,
  CONCAT('For the given movie review classify as either Positive or Negative. Here are two examples. Input Review: I dislike this movie, Output Sentiment: Negative Input Review: Outstanding movie!, Output Sentiment: Positive',' Review: review Sentiment:') as prompt_template,
  ml_generate_text_llm_result as llm_result
FROM
  ML.GENERATE_TEXT(
    MODEL {{ source('llm_models', 'gemini_pro') }},
    (
    SELECT
      CONCAT('For the given movie review classify as either Positive or Negative. Here are two examples. Input Review: I dislike this movie, Output Sentiment: Negative Input Review: Outstanding movie!, Output Sentiment: Positive', text, ', Sentiment:') AS prompt,
      text,
      label
    FROM
      {{ source('raw_ai', 'smallimdbreviews') }}
    LIMIT
      40 ),
    STRUCT(0.5 AS temperature,
      50 AS max_output_tokens,
      1.0 AS top_p,
      40 AS top_k, 
      TRUE AS flatten_json_output))

