
{{ config(
    materialized = 'table',
    schema = 'MART'
) }}

SELECT

    I.INVENTORY_ID,
    P.PRODUCT_ID,
    P.PRODUCT_NAME,

    C.CATEGORY_NAME,

    S.SUPPLIER_ID,
    S.SUPPLIER_NAME,
    S.CITY AS SUPPLIER_CITY,

    I.WAREHOUSE_ID,
    I.WAREHOUSE_LOCATION,

    P.UNIT_PRICE,
    P.COST_PRICE,

    I.STOCK_QTY,
    I.REORDER_LEVEL,

    (I.STOCK_QTY * P.COST_PRICE)
        AS INVENTORY_VALUE,

    (I.STOCK_QTY * P.UNIT_PRICE)
        AS SELLING_VALUE,

    CASE
        WHEN I.STOCK_QTY = 0
            THEN 'OUT OF STOCK'
        WHEN I.STOCK_QTY <= I.REORDER_LEVEL
            THEN 'LOW STOCK'
        ELSE 'AVAILABLE'
    END AS STOCK_STATUS,

    I.LAST_UPDATED,

    CURRENT_TIMESTAMP()
        AS DBT_LOAD_TIMESTAMP

FROM {{ source('warehouse_raw', 'inventory') }} I

INNER JOIN {{ source('warehouse_raw', 'products') }} P
    ON I.PRODUCT_ID = P.PRODUCT_ID

LEFT JOIN {{ source('warehouse_raw', 'categories') }} C
    ON P.CATEGORY_ID = C.CATEGORY_ID

LEFT JOIN {{ source('warehouse_raw', 'suppliers') }} S
    ON P.SUPPLIER_ID = S.SUPPLIER_ID
