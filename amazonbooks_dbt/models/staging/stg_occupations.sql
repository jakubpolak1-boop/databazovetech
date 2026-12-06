SELECT
    CAST(TRIM(occupation_id) AS INT) AS occupation_id,
    TRIM(name) AS occupation_name
FROM {{ source('bronze', 'occupations') }}
WHERE occupation_id IS NOT NULL
  AND TRIM(occupation_id) ~ '^\d+$'