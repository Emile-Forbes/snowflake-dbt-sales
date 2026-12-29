WITH customers AS
(
    SELECT *
    FROM {{ ref('stg_customers') }}
),
orders AS
(
    SELECT *
    FROM {{ ref('stg_orders') }}
)
SELECT
    o.order_id,
    o.customer_id,
    c.customer_name,
    c.country,
    o.order_date,
    o.amount,
    o.status
FROM orders AS o
LEFT JOIN customers AS c
    ON o.customer_id = c.customer_id

--Author: Emile
-- File: models/intermediate/int_sales_orders.sql
-- Purpose: Combine cleaned customers and orders into an intermediate sales orders table.
-- This is dbt SQL, not a PowerShell command.