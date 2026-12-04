SELECT
    cu.customer_name,
    cu.country,
    COUNT(DISTINCT f.order_id) AS total_orders,
    ROUND(SUM(f.total_price), 2) AS total_revenue
FROM {{ ref('fact_order') }} f
JOIN {{ ref('dim_customer') }} cu
    ON f.customer_id = cu.customer_id
GROUP BY cu.customer_name, cu.country
ORDER BY total_revenue DESC
LIMIT 10