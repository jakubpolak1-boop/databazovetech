SELECT
    id AS rating_id,
    TRIM(isbn) AS isbn,
    CAST(TRIM(user_id) AS INT) AS user_id,
    CAST(TRIM(rating) AS DOUBLE PRECISION) AS rating,
    CAST(TRIM(datetime) AS TIMESTAMP) AS rated_at
FROM {{ source('bronze', 'ratings') }}
WHERE isbn IS NOT NULL
  AND TRIM(isbn) <> ''
  AND user_id IS NOT NULL
  AND TRIM(user_id) ~ '^\d+$'
  AND rating IS NOT NULL
  AND datetime IS NOT NULL