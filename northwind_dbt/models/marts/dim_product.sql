SELECT
    product_id,
    product_name,
    category_id,
    supplier_id,
    unit,
    price
FROM {{ ref('stg_products') }}