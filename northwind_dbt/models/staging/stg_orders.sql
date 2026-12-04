SELECT
    orderid AS order_id,
    customerid AS customer_id,
    employeeid AS employee_id,
    orderdate::DATE AS order_date,
    shipperid AS shipper_id
FROM {{ source('northwind_bronze', 'orders') }}