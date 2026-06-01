--  Order-level and customer-level reports
-- Order-level report
SELECT 
    o.OrderID,
    c.CustomerName,
    o.OrderDate,
    SUM(p.Price * od.Quantity) AS OrderTotal
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Order_Details od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
WHERE o.OrderStatus = 'Delivered'
GROUP BY o.OrderID, c.CustomerName, o.OrderDate;

-- Customer-level report
SELECT 
    c.CustomerName,
    c.City,
    COUNT(o.OrderID) AS TotalOrders,
    SUM(p.Price * od.Quantity) AS TotalSpent
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
LEFT JOIN Order_Details od ON o.OrderID = od.OrderID
LEFT JOIN Products p ON od.ProductID = p.ProductID
WHERE o.OrderStatus = 'Delivered' OR o.OrderStatus IS NULL
GROUP BY c.CustomerName, c.City
ORDER BY TotalSpent DESC;