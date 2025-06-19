select
    text,
    label,
    ml_generate_text_llm_result as llm_result,
    CONCAT(
        'Please categorize this movie review as either Positive or Negative. Here is an example. Review: I dislike this movie, Sentiment: Negative',
        ' Review: review Sentiment:'
    ) as prompt_template
from
    ML.GENERATE_TEXT(
        model {{ source('llm_models', 'gemini_pro') }},
        (
            select
                text,
                label,
                CONCAT(
                    'Please categorize this movie review as either Positive or Negative. Here is an example. Review: I dislike this movie, Sentiment: Negative',
                    ' Review: ',
                    text,
                    ', Sentiment:'
                ) as prompt
            from
                {{ source('raw_ai', 'smallimdbreviews') }}
            limit
                10
        ),
        struct(
            0.2 as temperature,
            50 as max_output_tokens,
            0.8 as top_p,
            40 as top_k, true as flatten_json_output
        )
    )
