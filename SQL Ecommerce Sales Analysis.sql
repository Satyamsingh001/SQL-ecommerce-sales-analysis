
CREATE DATABASE NovaMartAnalytics;
GO
USE NovaMartAnalytics;
GO

-- Customers Table 
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName NVARCHAR(100) NOT NULL,
    City NVARCHAR(50),
    State NVARCHAR(50),
    SignupDate DATE
);

-- Products Table
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName NVARCHAR(100) NOT NULL,
    Category NVARCHAR(50),
    Price DECIMAL(10,2)
);

-- Orders Table 
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    OrderStatus NVARCHAR(20),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Order_Details Table 
CREATE TABLE Order_Details (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);
GO


-- Customers 
INSERT INTO Customers (CustomerID, CustomerName, City, State, SignupDate) VALUES
(1,'Rahul Sharma','Delhi','Delhi',CONVERT(DATE,'2024-01-15')),
(2,'Priya Patel','Mumbai','Maharashtra',CONVERT(DATE,'2024-02-20')),
(3,'Amit Kumar','Bangalore','Karnataka',CONVERT(DATE,'2024-03-10')),
(4,'Sneha Gupta','Chennai','Tamil Nadu',CONVERT(DATE,'2024-01-25')),
(5,'Vikram Singh','Hyderabad','Telangana',CONVERT(DATE,'2024-04-05')),
(6,'Anita Desai','Pune','Maharashtra',CONVERT(DATE,'2024-02-12')),
(7,'Rohit Verma','Jaipur','Rajasthan',CONVERT(DATE,'2024-03-18')),
(8,'Meera Joshi','Lucknow','Uttar Pradesh',CONVERT(DATE,'2024-01-30')),
(9,'Karan Malhotra','Kolkata','West Bengal',CONVERT(DATE,'2024-04-22')),
(10,'Divya Reddy','Ahmedabad','Gujarat',CONVERT(DATE,'2024-02-08')),
(11,'Arjun Mehta','Chandigarh','Punjab',CONVERT(DATE,'2024-03-25')),
(12,'Pooja Nair','Kochi','Kerala',CONVERT(DATE,'2024-01-18')),
(13,'Sanjay Rao','Visakhapatnam','Andhra Pradesh',CONVERT(DATE,'2024-04-15')),
(14,'Neha Kapoor','Indore','Madhya Pradesh',CONVERT(DATE,'2024-02-28')),
(15,'Ravi Shankar','Bhopal','Madhya Pradesh',CONVERT(DATE,'2024-03-05')),
(16,'Swati Iyer','Thiruvananthapuram','Kerala',CONVERT(DATE,'2024-01-22')),
(17,'Manoj Das','Guwahati','Assam',CONVERT(DATE,'2024-04-10')),
(18,'Kavya Menon','Bhubaneswar','Odisha',CONVERT(DATE,'2024-02-15')),
(19,'Deepak Mishra','Patna','Bihar',CONVERT(DATE,'2024-03-20')),
(20,'Ritu Agarwal','Kanpur','Uttar Pradesh',CONVERT(DATE,'2024-01-12')),
(21,'Sameer Khan','Nagpur','Maharashtra',CONVERT(DATE,'2024-04-18')),
(22,'Lakshmi Rani','Coimbatore','Tamil Nadu',CONVERT(DATE,'2024-02-25')),
(23,'Nikhil Bhatia','Surat','Gujarat',CONVERT(DATE,'2024-03-12')),
(24,'Shalini Roy','Vadodara','Gujarat',CONVERT(DATE,'2024-01-28')),
(25,'Gopalakrishnan','Tiruchirappalli','Tamil Nadu',CONVERT(DATE,'2024-04-08')),
(26,'Fatima Sheikh','Aurangabad','Maharashtra',CONVERT(DATE,'2024-02-18')),
(27,'Balaji','Mysore','Karnataka',CONVERT(DATE,'2024-03-28')),
(28,'Sunita Yadav','Agra','Uttar Pradesh',CONVERT(DATE,'2024-01-20')),
(29,'Pradeep Joshi','Varanasi','Uttar Pradesh',CONVERT(DATE,'2024-04-12')),
(30,'Anjali Bose','Dhanbad','Jharkhand',CONVERT(DATE,'2024-02-10')),
(31,'Vijayalakshmi','Madurai','Tamil Nadu',CONVERT(DATE,'2024-03-15')),
(32,'Rakesh Dubey','Raipur','Chhattisgarh',CONVERT(DATE,'2024-01-16')),
(33,'Monica Arora','Ludhiana','Punjab',CONVERT(DATE,'2024-04-20')),
(34,'Suresh Babu','Salem','Tamil Nadu',CONVERT(DATE,'2024-02-22')),
(35,'Kiran Bedekar','Nashik','Maharashtra',CONVERT(DATE,'2024-03-08')),
(36,'Tara Singh','Amritsar','Punjab',CONVERT(DATE,'2024-01-24')),
(37,'Uma Mahesh','Vijayawada','Andhra Pradesh',CONVERT(DATE,'2024-04-25')),
(38,'Naveen Kumar','Jabalpur','Madhya Pradesh',CONVERT(DATE,'2024-02-05')),
(39,'Rekha Pillai','Calicut','Kerala',CONVERT(DATE,'2024-03-22')),
(40,'Ashok Jain','Gwalior','Madhya Pradesh',CONVERT(DATE,'2024-01-14')),
(41,'Bindu Sharma','Jalandhar','Punjab',CONVERT(DATE,'2024-04-16')),
(42,'Chandrasekhar','Erode','Tamil Nadu',CONVERT(DATE,'2024-02-29')), -- fixed leap year
(43,'Devendra Singh','Sagar','Madhya Pradesh',CONVERT(DATE,'2024-03-18')),
(44,'Esha Gupta','Bikaner','Rajasthan',CONVERT(DATE,'2024-01-26')),
(45,'Farooq Ahmed','Srinagar','Jammu & Kashmir',CONVERT(DATE,'2024-04-11')),
(46,'Geeta Rani','Shimla','Himachal Pradesh',CONVERT(DATE,'2024-02-14')),
(47,'Harishankar','Belgaum','Karnataka',CONVERT(DATE,'2024-03-26')),
(48,'Indira Devi','Durgapur','West Bengal',CONVERT(DATE,'2024-01-19')),
(49,'Jayesh Thakur','Dehradun','Uttarakhand',CONVERT(DATE,'2024-04-23')),
(50,'Kavitha Subramaniam','Tiruppur','Tamil Nadu',CONVERT(DATE,'2024-02-17')),
(51,'Lalit Mohan','Ranchi','Jharkhand',CONVERT(DATE,'2024-03-11')),
(52,'Madhavi Lata','Warangal','Telangana',CONVERT(DATE,'2024-01-21')),
(53,'Naveen Reddy','Nizamabad','Telangana',CONVERT(DATE,'2024-04-19')),
(54,'Omana Joseph','Thrissur','Kerala',CONVERT(DATE,'2024-02-23')),
(55,'Prakash Jadhav','Solapur','Maharashtra',CONVERT(DATE,'2024-03-24')),
(56,'Qamar Javed','Aligarh','Uttar Pradesh',CONVERT(DATE,'2024-01-17')),
(57,'Radha Krishna','Hubli','Karnataka',CONVERT(DATE,'2024-04-27')),
(58,'Sangeeta Pawar','Kolhapur','Maharashtra',CONVERT(DATE,'2024-02-19')),
(59,'Tarun Bhat','Mangalore','Karnataka',CONVERT(DATE,'2024-03-29')),
(60,'Urvashi Naidu','Nellore','Andhra Pradesh',CONVERT(DATE,'2024-01-23'));

-- Products 
INSERT INTO Products (ProductID, ProductName, Category, Price)VALUES
(1,'iPhone 15 Pro','Smartphone',999.00),
(2,'Samsung Galaxy S24','Smartphone',899.00),
(3,'MacBook Air M2','Laptop',1199.00),
(4,'Dell XPS 13','Laptop',1299.00),
(5,'iPad Pro 12.9','Tablet',1099.00),
(6,'Sony WH-1000XM5','Headphones',399.00),
(7,'Apple Watch Ultra','Smartwatch',799.00),
(8,'Samsung Galaxy Watch6','Smartwatch',349.00),
(9,'AirPods Pro 2','Earphones',249.00),
(10,'Bose QuietComfort 45','Headphones',329.00),
(11,'LG 55 inch OLED','Television',1499.00),
(12,'Samsung 65 inch QLED','Television',1799.00),
(13,'Canon EOS R6','Camera',2499.00),
(14,'Sony Alpha A7 IV','Camera',2799.00),
(15,'DJI Mavic 3','Drone',2099.00),
(16,'Samsung 990 PRO 1TB','Storage',149.00),
(17,'WD Black SN850X 2TB','Storage',199.00),
(18,'Logitech MX Master 3S','Mouse',99.00),
(19,'Apple Magic Keyboard','Keyboard',129.00),
(20,'Razer DeathStalker V2','Keyboard',149.00),
(21,'Alienware m16 R2','Gaming Laptop',1899.00),
(22,'ASUS ROG Strix G16','Gaming Laptop',1699.00),
(23,'Nintendo Switch OLED','Gaming Console',349.00),
(24,'PS5 Slim','Gaming Console',499.00),
(25,'Xbox Series X','Gaming Console',499.00),
(26,'Samsung 27 inch 4K','Monitor',399.00),
(27,'LG 34 inch Ultrawide','Monitor',599.00),
(28,'Apple Studio Display','Monitor',1599.00),
(29,'HyperX Cloud Alpha','Gaming Headset',99.00),
(30,'SteelSeries Arctis Nova','Gaming Headset',179.00),
(31,'Corsair K70 RGB','Mechanical Keyboard',169.00),
(32,'Logitech G Pro X Superlight','Gaming Mouse',149.00),
(33,'Samsung T7 Shield 2TB','Portable SSD',199.00),
(34,'SanDisk Extreme Pro 1TB','Portable SSD',149.00),
(35,'Anker PowerCore 26800','Power Bank',69.00),
(36,'Belkin BoostCharge Pro','Wireless Charger',49.00),
(37,'Amazon Echo Studio','Smart Speaker',199.00),
(38,'Google Nest Hub Max','Smart Display',229.00),
(39,'Ring Video Doorbell 4','Smart Home',199.00),
(40,'Philips Hue White','Smart Bulb',49.00),
(41,'Dyson V15 Detect','Vacuum Cleaner',749.00),
(42,'Roborock S8 Pro Ultra','Robot Vacuum',1499.00),
(43,'Instant Pot Duo 6Qt','Kitchen Appliance',99.00),
(44,'Breville Smart Oven','Kitchen Appliance',349.00),
(45,'iRobot Roomba j7+','Robot Vacuum',799.00),
(46,'Samsung HW-Q990C','Soundbar',1499.00),
(47,'Sonos Arc','Soundbar',899.00),
(48,'Bose SoundLink Flex','Portable Speaker',149.00),
(49,'JBL Charge 5','Portable Speaker',179.00),
(50,'Ultimate Ears Wonderboom 3','Portable Speaker',99.00),
(51,'GoPro HERO12 Black','Action Camera',399.00),
(52,'DJI Osmo Pocket 3','Action Camera',549.00),
(53,'Insta360 X4','Action Camera',499.00),
(54,'Polaroid Now+','Instant Camera',149.00),
(55,'Fujifilm Instax Mini 12','Instant Camera',79.00),
(56,'Garmin Venu 3','Fitness Tracker',449.00),
(57,'Fitbit Charge 6','Fitness Tracker',159.00),
(58,'Withings ScanWatch 2','Smartwatch',349.00),
(59,'Oura Ring Gen3','Fitness Ring',299.00),
(60,'Whoop 4.0','Fitness Tracker',229.00);

-- Orders 
INSERT INTO Orders(OrderID,CustomerID, OrderDate,OrderStatus) VALUES
(1,1,CONVERT(DATE,'2025-01-05'),'Delivered'),
(2,2,CONVERT(DATE,'2025-01-07'),'Delivered'),
(3,3,CONVERT(DATE,'2025-01-08'),'Delivered'),
(4,4,CONVERT(DATE,'2025-01-10'),'Cancelled'),
(5,5,CONVERT(DATE,'2025-01-12'),'Delivered'),
(6,6,CONVERT(DATE,'2025-01-15'),'Delivered'),
(7,7,CONVERT(DATE,'2025-01-18'),'Pending'),
(8,8,CONVERT(DATE,'2025-01-20'),'Delivered'),
(9,9,CONVERT(DATE,'2025-01-22'),'Delivered'),
(10,10,CONVERT(DATE,'2025-01-25'),'Delivered'),
(11,11,CONVERT(DATE,'2025-01-28'),'Cancelled'),
(12,12,CONVERT(DATE,'2025-01-30'),'Delivered'),
(13,13,CONVERT(DATE,'2025-02-02'),'Delivered'),
(14,14,CONVERT(DATE,'2025-02-05'),'Pending'),
(15,15,CONVERT(DATE,'2025-02-08'),'Delivered'),
(16,16,CONVERT(DATE,'2025-02-10'),'Delivered'),
(17,17,CONVERT(DATE,'2025-02-12'),'Delivered'),
(18,18,CONVERT(DATE,'2025-02-15'),'Cancelled'),
(19,19,CONVERT(DATE,'2025-02-18'),'Delivered'),
(20,20,CONVERT(DATE,'2025-02-20'),'Delivered'),
(21,21,CONVERT(DATE,'2025-02-22'),'Pending'),
(22,22,CONVERT(DATE,'2025-02-25'),'Delivered'),
(23,23,CONVERT(DATE,'2025-02-28'),'Delivered'),
(24,24,CONVERT(DATE,'2025-03-02'),'Delivered'),
(25,25,CONVERT(DATE,'2025-03-05'),'Cancelled'),
(26,26,CONVERT(DATE,'2025-03-08'),'Delivered'),
(27,27,CONVERT(DATE,'2025-03-10'),'Delivered'),
(28,28,CONVERT(DATE,'2025-03-12'),'Pending'),
(29,29,CONVERT(DATE,'2025-03-15'),'Delivered'),
(30,30,CONVERT(DATE,'2025-03-18'),'Delivered'),
(31,31,CONVERT(DATE,'2025-03-20'),'Delivered'),
(32,32,CONVERT(DATE,'2025-03-22'),'Cancelled'),
(33,33,CONVERT(DATE,'2025-03-25'),'Delivered'),
(34,34,CONVERT(DATE,'2025-03-28'),'Delivered'),
(35,35,CONVERT(DATE,'2025-03-30'),'Pending'),
(36,36,CONVERT(DATE,'2025-04-02'),'Delivered'),
(37,37,CONVERT(DATE,'2025-04-05'),'Delivered'),
(38,38,CONVERT(DATE,'2025-04-08'),'Delivered'),
(39,39,CONVERT(DATE,'2025-04-10'),'Cancelled'),
(40,40,CONVERT(DATE,'2025-04-12'),'Delivered'),
(41,41,CONVERT(DATE,'2025-04-15'),'Delivered'),
(42,42,CONVERT(DATE,'2025-04-18'),'Pending'),
(43,43,CONVERT(DATE,'2025-04-20'),'Delivered'),
(44,44,CONVERT(DATE,'2025-04-22'),'Delivered'),
(45,45,CONVERT(DATE,'2025-04-25'),'Delivered'),
(46,46,CONVERT(DATE,'2025-04-28'),'Cancelled'),
(47,47,CONVERT(DATE,'2025-04-30'),'Delivered'),
(48,48,CONVERT(DATE,'2025-05-02'),'Delivered'),
(49,49,CONVERT(DATE,'2025-05-05'),'Pending'),
(50,50,CONVERT(DATE,'2025-05-08'),'Delivered'),
(51,51,CONVERT(DATE,'2025-05-10'),'Delivered'),
(52,52,CONVERT(DATE,'2025-05-12'),'Delivered'),
(53,53,CONVERT(DATE,'2025-05-15'),'Cancelled'),
(54,54,CONVERT(DATE,'2025-05-18'),'Delivered'),
(55,55,CONVERT(DATE,'2025-05-20'),'Delivered'),
(56,56,CONVERT(DATE,'2025-05-22'),'Pending'),
(57,57,CONVERT(DATE,'2025-05-25'),'Delivered'),
(58,58,CONVERT(DATE,'2025-05-28'),'Delivered'),
(59,59,CONVERT(DATE,'2025-05-30'),'Delivered'),
(60,60,CONVERT(DATE,'2025-06-02'),'Delivered');

-- Order_Details 
INSERT INTO Order_Details VALUES
(1,1,1,2),(2,1,6,1),(3,2,2,1),(4,2,9,2),(5,3,3,1),(6,3,18,1),
(7,4,4,1),(8,5,5,1),(9,5,7,1),(10,6,8,1),(11,6,10,2),(12,7,11,1),
(13,8,12,1),(14,9,13,1),(15,10,14,1),(16,11,15,1),(17,12,16,2),
(18,13,17,1),(19,14,19,1),(20,15,20,1),(21,16,21,1),(22,17,22,1),
(23,18,23,2),(24,19,24,1),(25,20,25,1),(26,21,26,1),(27,22,27,1),
(28,23,28,1),(29,24,29,2),(30,25,30,1),(31,26,31,1),(32,27,32,1),
(33,28,33,2),(34,29,34,1),(35,30,35,3),(36,31,36,1),(37,32,37,1),
(38,33,38,2),(39,34,39,1),(40,35,40,1),(41,36,41,2),(42,37,42,1),
(43,38,43,1),(44,39,44,2),(45,40,45,1),(46,41,46,1),(47,42,47,2),
(48,43,48,1),(49,44,49,1),(50,45,50,2),(51,46,51,1),(52,47,52,1),
(53,48,53,2),(54,49,54,1),(55,50,55,1),(56,51,56,2),(57,52,57,1),
(58,53,58,1),(59,54,59,2),(60,55,60,1);

--  Retrieve and filter data
SELECT * FROM Customers WHERE State = 'Punjab'; -- Punjab customers
SELECT * FROM Products WHERE Price > 1000 ORDER BY Price DESC; -- Premium products
SELECT * FROM Orders WHERE OrderStatus = 'Pending'; -- Pending orders

--  Data updates and deletions
UPDATE Orders SET OrderStatus = 'Delivered' WHERE OrderID = 7; -- Complete pending order
DELETE FROM Order_Details WHERE OrderDetailID = 4; -- Remove from cancelled order
UPDATE Products SET Price = 949.00 WHERE ProductID = 2; -- Price adjustment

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

--  Repeat customers and high-value customers
-- Repeat customers (2+ orders)
SELECT 
    c.CustomerName,
    c.City,
    COUNT(o.OrderID) AS OrderCount
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE o.OrderStatus = 'Delivered'
GROUP BY c.CustomerID, c.CustomerName, c.City
HAVING COUNT(o.OrderID) >= 2
ORDER BY OrderCount DESC;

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

--  Count records 
SELECT 'Customers' AS TableName, COUNT(*) AS RecordCount FROM Customers
UNION ALL SELECT 'Products', COUNT(*) FROM Products
UNION ALL SELECT 'Orders', COUNT(*) FROM Orders
UNION ALL SELECT 'Order_Details', COUNT(*) FROM Order_Details;
