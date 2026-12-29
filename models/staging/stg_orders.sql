-- WITH source_data AS
-- (
--     SELECT *
--     FROM {{ source('raw_sales', 'orders') }}
-- ),
-- cleaned AS
-- (
--     SELECT
--         order_id,
--         customer_id,
--         CAST(order_date AS DATE) AS order_date,
--         CAST(amount AS NUMBER(18,2)) AS amount,
--         UPPER(TRIM(status)) AS status
--     FROM source_data
-- )
-- SELECT *
-- FROM cleaned


SELECT
    order_id,
    customer_id,
    CAST(order_date AS DATE) AS order_date,
    CAST(amount AS NUMBER(18,2)) AS amount,
    {{ clean_text('status') }} AS status
FROM {{ source('raw_sales', 'orders') }}