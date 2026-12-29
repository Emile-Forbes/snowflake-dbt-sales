
--Author: Emile
-- File: models/staging/stg_customers.sql
-- Purpose: Read and clean customers from Snowflake.
-- This is dbt SQL, not a PowerShell command.

-- old code for reference before using the clean_text macro
-- SELECT
--     customer_id,
--     TRIM(customer_name) AS customer_name,
--     UPPER(TRIM(country)) AS country

-- -- dbt resolves source() to SALES_DB.BRONZE.CUSTOMERS
-- FROM {{ source('raw_sales', 'customers') }}


SELECT
    customer_id,
    TRIM(customer_name) AS customer_name,
    {{ clean_text('country') }} AS country
FROM {{ source('raw_sales', 'customers') }}