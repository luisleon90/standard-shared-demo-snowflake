## Naming fields and tables
- The primary key of a model should be named `<object>_key` (not `<object>_id`). For example, use `order_key`, `customer_key`, `account_key`. This makes it clear which object’s key is referenced in downstream models.
- Consistency is key! Use the same field names across models where possible. For example, a key to the `customers` table should be named `customer_key` rather than `user_id`, `customer_id`, or `id`.
- Do not use abbreviations when naming fields. Emphasize readability over brevity. For example, do not use `cust` for `customer` or `o` for `orders`.
- Avoid reserved words as column names.
- Booleans should be prefixed with `is_` or `has_`.
- Timestamp columns should be named `<event>_at` (for example, `created_at`) and should be in UTC. If a different timezone is used, this should be indicated with a suffix (`created_at_pt`).
- Dates should be named `<event>_date`. For example, `created_date`.
- Table, CTE, and column names should be written in `snake_case`.

## Currency conventions (demo)
- Wherever monetary values are shown in examples or documentation, use **South African rand (ZAR)** with the symbol **`R`**.
  - Example formats: `R 1,234.56`, `R0.00`.
  - Use `amount_rand` or `*_amount_rand` as example field names when a currency suffix is helpful for clarity.

## Styling SQL
- Use trailing commas.
- Indents should be four spaces.
- Field names, keywords, and function names should all be lowercase.
- The `as` keyword should be used explicitly when aliasing a field or table.
- Grouped fields should be stated before aggregates and window functions in the select list.
- Aggregations should be executed as early as possible (on the smallest data set possible) before joining to another table to improve performance.
- Ordering and grouping by a number (eg. `group by 1, 2`) is preferred over listing the column names explicitly.
- Prefer `union all` to `union` unless you explicitly want to remove duplicates.
- If joining two or more tables, _always_ qualify your column names with the relevant table name. If only selecting from one table, qualification is not needed.
- Be explicit about your join type (i.e. write `inner join` instead of `join`).
- Do not use right joins ever. Do not use full outer joins unless you really need to.
- All references to other dbt models, seed, or snapshots should use the `{{ ref() }}` dbt function.
- All references to dbt sources should use the `{{ source() }}` dbt function.
- Do not use or call dbt macros unless you are explicitly instructed to.
- Do not re-alias CTE names.
- Do not use short table aliases like `select * from orders as o` — always prefer longer, explicit table aliases or no aliases at all. `select * from orders` is better.

## Styling Jinja
- When using Jinja delimiters, use spaces on the inside of your delimiter, like `{{ this }}` instead of `{{this}}`.

## Styling YAML
- Indents should be two spaces.
- List items should be indented.
- Use a new line to separate list items that are dictionaries where appropriate.