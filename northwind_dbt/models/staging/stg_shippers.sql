SELECT
    shipperid AS shipper_id,
    TRIM(shippername) AS shipper_name,
    TRIM(phone) AS phone
FROM {{ source('northwind_bronze', 'shippers') }}