--  Products never ordered
SELECT 
    ProductName,
    Category,
    Price
FROM Products
WHERE ProductID NOT IN (
    SELECT DISTINCT ProductID 
    FROM Order_Details
)
ORDER BY Price DESC;