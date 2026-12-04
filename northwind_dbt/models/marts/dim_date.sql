SELECT DISTINCT
    TO_CHAR(order_date, 'YYYYMMDD')::INT AS date_id,
    order_date,
    EXTRACT(DAY FROM order_date)::INT AS day,
    EXTRACT(MONTH FROM order_date)::INT AS month,
    EXTRACT(YEAR FROM order_date)::INT AS year,
    EXTRACT(ISODOW FROM order_date)::INT AS day_of_week,
    TO_CHAR(order_date, 'FMDay') AS day_name,
    EXTRACT(WEEK FROM order_date)::INT AS week,
    TO_CHAR(order_date, 'FMMonth') AS month_name,
    EXTRACT(QUARTER FROM order_date)::INT AS quarter
FROM {{ ref('stg_orders') }}
WHERE order_date IS NOT NULL