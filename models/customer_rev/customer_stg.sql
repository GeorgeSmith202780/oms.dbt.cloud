SELECT 
    CustomerID, 
    FirstName,
    LastName,
    Email,
    Phone,
    Address,
    City,
    State,
    Zipcode,
    Updated_at,
    CONCAT(FirstName, ' ', LastName) AS CustomerName
FROM 
    {{ source('landing', 'customers') }}

