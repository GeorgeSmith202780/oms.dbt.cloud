{{ config(materialized='table' ) }}

SELECT
    O.OrderID,
    O.OrderDate,
    O.CustomerID,
    O.EmployeeID,
    O.StoreID,
    O.StatusCD,
    O.StatusDesc,
    O.ORDER_CHANNEL,
    COUNT(OI.OrderItemID) AS ItemCount,
    SUM(OI.Quantity) AS TotalQuantity,
    SUM(OI.TotalPrice) AS Revenue,
    O.Updated_at
FROM {{ ref('orders_stg') }} AS O
JOIN {{ ref('orderitems_stg') }} AS OI
    ON O.OrderID = OI.OrderID
GROUP BY
    O.OrderID,
    O.OrderDate,
    O.CustomerID,
    O.EmployeeID,
    O.StoreID,
    O.StatusCD,
    O.StatusDesc,
    O.ORDER_CHANNEL,
    O.Updated_at
