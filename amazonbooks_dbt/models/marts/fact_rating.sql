SELECT
    rating_id,
    user_id,
    isbn,
    CAST(TO_CHAR(rated_at, 'YYYYMMDD') AS INT) AS date_id,
    rating,
    rated_at
FROM {{ ref('stg_ratings') }}