
{{
    config(
        materialized='table',
        database='DBT_PRACTICE',
        schema='MART'
    )
}}

SELECT
    EMPLOYEE_ID,
    EMPLOYEE_NAME,
    EMAIL,
    DEPARTMENT_ID,
    JOB_TITLE,
    SALARY,
    HIRE_DATE,
    CITY,
    UPDATED_AT
FROM {{ source('raw', 'EMPLOYEES') }}
