SELECT
    CAST(TRIM(education_id) AS INT) AS education_id,
    TRIM(name) AS education_name
FROM {{ source('bronze', 'education_levels') }}
WHERE education_id IS NOT NULL
  AND TRIM(education_id) ~ '^\d+$'