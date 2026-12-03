WITH distinct_times AS (
    SELECT DISTINCT rated_at::TIME AS rated_time
    FROM {{ ref('stg_ratings') }}
)
SELECT
    TO_CHAR(rated_time, 'HH24MISS')::INT AS time_id,
    rated_time,
    EXTRACT(HOUR FROM rated_time)::INT AS hour,
    EXTRACT(MINUTE FROM rated_time)::INT AS minute,
    EXTRACT(SECOND FROM rated_time)::INT AS second,
    CASE
        WHEN EXTRACT(HOUR FROM rated_time) < 12 THEN 'am'
        ELSE 'pm'
    END AS time_of_day
FROM distinct_times