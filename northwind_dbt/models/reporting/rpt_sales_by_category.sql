SELECT
    c.category_name,
    COUNT(DISTINCT f.order_id) AS total_orders,
    SUM(f.quantity) AS total_quantity,
    ROUND(SUM(f.total_price), 2) AS total_revenue
FROM {{ ref('fact_order') }} f
JOIN {{ ref('dim_product') }} p
    ON f.product_id = p.product_id
JOIN {{ ref('dim_category') }} c
    ON p.category_id = c.category_id
GROUP BY c.category_name
ORDER BY total_revenue DESC