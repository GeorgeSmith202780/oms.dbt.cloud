{{ config(materialized='table' ) }}

SELECT
    OS.CustomerID,
    C.CustomerName,
    COUNT(DISTINCT OS.OrderID) AS OrderCount,
    SUM(OS.Revenue) AS Revenue
FROM {{ ref('orders_fact') }} AS OS
JOIN {{ ref('customer_stg') }} AS C
    ON OS.CustomerID = C.CustomerID
GROUP BY
    OS.CustomerID,
    C.CustomerName