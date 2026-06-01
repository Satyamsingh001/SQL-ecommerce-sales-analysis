--  Total sales revenue and average order value
SELECT 
    'Total Revenue' AS Metric, 
    CAST(SUM(p.Price * od.Quantity) AS DECIMAL(12,2)) AS Value
FROM Order_Details od
JOIN Products p ON od.ProductID = p.ProductID
WHERE od.OrderID IN (SELECT OrderID FROM Orders WHERE OrderStatus = 'Delivered')
UNION ALL
SELECT 
    'Average Order Value' AS Metric,
    CAST(AVG(p.Price * od.Quantity) AS DECIMAL(10,2)) AS Value
FROM Order_Details od
JOIN Products p ON od.ProductID = p.ProductID
WHERE od.OrderID IN (SELECT OrderID FROM Orders WHERE OrderStatus = 'Delivered');