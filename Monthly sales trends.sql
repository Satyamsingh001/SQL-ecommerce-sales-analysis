--  Monthly sales trends
SELECT 
    YEAR(o.OrderDate) AS Year,
    MONTH(o.OrderDate) AS Month,
    DATENAME(MONTH, o.OrderDate) AS MonthName,
    COUNT(o.OrderID) AS Orders,
    SUM(p.Price * od.Quantity) AS Revenue
FROM Orders o
JOIN Order_Details od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
WHERE o.OrderStatus = 'Delivered'
GROUP BY YEAR(o.OrderDate), MONTH(o.OrderDate), DATENAME(MONTH, o.OrderDate)
ORDER BY Year, Month;