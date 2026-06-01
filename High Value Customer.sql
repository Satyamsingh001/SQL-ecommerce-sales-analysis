-- High-value customers (spent > 2000)
SELECT TOP 5
    c.CustomerName,
    c.City,
    SUM(p.Price * od.Quantity) AS TotalSpent
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN Order_Details od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
WHERE o.OrderStatus = 'Delivered'
GROUP BY c.CustomerID, c.CustomerName, c.City
HAVING SUM(p.Price * od.Quantity) > 2000
ORDER BY TotalSpent DESC;