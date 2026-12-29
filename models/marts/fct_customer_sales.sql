WITH sales AS
(
    SELECT *
    FROM {{ ref('int_sales_orders') }}
    WHERE status = 'COMPLETED'
)

SELECT
    customer_id,
    customer_name,
    country,
    COUNT(order_id) AS total_orders,
    SUM(amount) AS total_sales,
    AVG(amount) AS average_order_value

FROM sales

GROUP BY
    customer_id,
    customer_name,
    country