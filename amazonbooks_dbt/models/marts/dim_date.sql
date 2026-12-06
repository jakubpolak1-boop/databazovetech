SELECT DISTINCT
    CAST(TO_CHAR(rated_at, 'YYYYMMDD') AS INT) AS date_id,
    CAST(rated_at AS DATE) AS full_date,
    EXTRACT(YEAR FROM rated_at)::INT AS year,
    EXTRACT(MONTH FROM rated_at)::INT AS month,
    EXTRACT(DAY FROM rated_at)::INT AS day,
    EXTRACT(ISODOW FROM rated_at)::INT AS day_of_week
FROM {{ ref('stg_ratings') }}
WHERE rated_at IS NOT NULL