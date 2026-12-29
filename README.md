# Snowflake sales dbt project

A Bronze/Silver/Gold pipeline using Snowflake and dbt Core.

## Local setup
1. Create the Snowflake source tables.
2. Create and activate a Python virtual environment.
3. Install dependencies with pip install -r requirements.txt.
4. Configure ~/.dbt/profiles.yml locally.
5. Run dbt debug and dbt build.

## Deployment
GitHub Actions validates pull requests and deploys main to Snowflake.