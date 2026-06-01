-- Sales by category and city
SELECT 
    p.Category,
    c.City,
    SUM(p.Price * od.Quantity) AS TotalSales,
    COUNT(DISTINCT o.OrderID) AS OrderCount
FROM Order_Details od
JOIN Products p ON od.ProductID = p.ProductID
JOIN Orders o ON od.OrderID = o.OrderID
JOIN Customers c ON o.CustomerID = c.CustomerID
WHERE o.OrderStatus = 'Delivered'
GROUP BY p.Category, c.City
ORDER BY TotalSales DESC;