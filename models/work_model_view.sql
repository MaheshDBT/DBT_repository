{{
    config(
        materialized='view',
        database='DBT_PRACTICE',
        schema='MART_MART'
    )
}}

SELECT *
FROM {{ ref('work_model') }}