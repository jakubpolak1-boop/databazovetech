SELECT
    DATE_TRUNC('month', d.order_date)::DATE AS order_month,
    COUNT(DISTINCT f.order_id) AS total_orders,
    ROUND(SUM(f.total_price), 2) AS total_revenue
FROM {{ ref('fact_order') }} f
JOIN {{ ref('dim_date') }} d
    ON f.date_id = d.date_id
GROUP BY 1
ORDER BY 1