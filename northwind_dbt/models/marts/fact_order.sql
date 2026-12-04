SELECT
    d.order_detail_id,
    o.order_id,
    o.customer_id,
    d.product_id,
    o.employee_id,
    o.shipper_id,
    dt.date_id,
    d.quantity,
    p.price,
    (d.quantity * p.price)::NUMERIC(12,2) AS total_price
FROM {{ ref('stg_orderdetails') }} d
JOIN {{ ref('stg_orders') }} o
    ON o.order_id = d.order_id
JOIN {{ ref('stg_products') }} p
    ON p.product_id = d.product_id
JOIN {{ ref('dim_date') }} dt
    ON dt.order_date = o.order_date