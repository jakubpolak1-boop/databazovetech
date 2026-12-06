SELECT
    CAST(TRIM(user_id) AS INT) AS user_id,
    TRIM(f_name) AS first_name,
    TRIM(l_name) AS last_name,
    CASE
        WHEN TRIM(age) ~ '^\d+$'
             AND CAST(TRIM(age) AS INT) BETWEEN 5 AND 120
        THEN CAST(TRIM(age) AS INT)
        ELSE NULL
    END AS age,
    NULLIF(TRIM(gender), '') AS gender,
    CASE
        WHEN TRIM(occupation_id) ~ '^\d+$'
        THEN CAST(TRIM(occupation_id) AS INT)
        ELSE NULL
    END AS occupation_id,
    CASE
        WHEN TRIM(education_id) ~ '^\d+$'
        THEN CAST(TRIM(education_id) AS INT)
        ELSE NULL
    END AS education_id
FROM {{ source('bronze', 'users') }}
WHERE user_id IS NOT NULL
  AND TRIM(user_id) ~ '^\d+$'