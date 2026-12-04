SELECT
    category_id,
    category_name,
    description AS category_description
FROM {{ ref('stg_categories') }}