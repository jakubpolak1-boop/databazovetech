SELECT
    productid AS product_id,
    TRIM(productname) AS product_name,
    supplierid AS supplier_id,
    categoryid AS category_id,
    TRIM(unit) AS unit,
    price
FROM {{ source('northwind_bronze', 'products') }}