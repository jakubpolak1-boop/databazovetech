WITH distinct_dates AS (
    SELECT DISTINCT rated_at::DATE AS rated_date
    FROM {{ ref('stg_ratings') }}
)
SELECT
    TO_CHAR(rated_date, 'YYYYMMDD')::INT AS date_id,
    rated_date AS rated_at,
    EXTRACT(DAY FROM rated_date)::INT AS day,
    EXTRACT(MONTH FROM rated_date)::INT AS month,
    EXTRACT(YEAR FROM rated_date)::INT AS year,
    EXTRACT(ISODOW FROM rated_date)::INT AS day_of_week,
    TRIM(TO_CHAR(rated_date, 'Day')) AS day_name,
    EXTRACT(WEEK FROM rated_date)::INT AS week,
    TRIM(TO_CHAR(rated_date, 'Month')) AS month_name,
    EXTRACT(QUARTER FROM rated_date)::INT AS quarter
FROM distinct_dates