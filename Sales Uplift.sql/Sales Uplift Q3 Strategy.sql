CREATE DATABASE retail_analysis_exam;

USE retail_analysis_exam;

CREATE TABLE RetailTransactions (
    TransactionID VARCHAR(20) PRIMARY KEY,
    `Date` DATE,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Region VARCHAR(20),
    SalesChannel VARCHAR(20),
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    TotalAmount DECIMAL(12,2),
    PaymentMode VARCHAR(30),
    CustomerID VARCHAR(20)
);

INSERT INTO RetailTransactions
(TransactionID, `Date`, ProductName, Category, Region, SalesChannel, Quantity, UnitPrice, TotalAmount, PaymentMode, CustomerID)
VALUES
('T001','2024-07-05','Wireless Mouse','Electronics','West','Online',2,650,1300,'UPI','C001'),
('T002','2024-08-12','Notebook','Stationery','North','Offline',5,80,400,'Cash','C001'),
('T003','2024-09-18','Running Shoes','Fashion','East','Online',1,2200,2200,'Credit Card','C001'),
('T004','2024-10-03','Water Bottle','Home & Kitchen','South','Offline',3,350,1050,'UPI','C001'),
('T005','2024-11-21','Bluetooth Speaker','Electronics','West','Online',1,1800,1800,'Net Banking','C001'),
('T006','2024-12-09','Cotton T-Shirt','Fashion','North','Offline',4,499,1996,'Cash','C001'),
('T007','2025-01-14','Desk Lamp','Home & Kitchen','East','Online',2,750,1500,'UPI','C001'),
('T008','2025-02-06','Ball Pen Pack','Stationery','South','Offline',6,120,720,'Cash','C001'),
('T009','2025-03-19','Yoga Mat','Sports','West','Online',1,950,950,'Credit Card','C001'),
('T010','2025-04-11','Smart Watch','Electronics','North','Online',1,3200,3200,'Credit Card','C001'),
('T011','2025-06-22','Backpack','Fashion','South','Offline',2,1100,2200,'UPI','C001'),
('T012','2025-04-15','Coffee Maker','Home & Kitchen','East','Offline',1,2400,2400,'Net Banking','C002'),
('T013','2025-04-20','Running Shoes','Fashion','West','Online',2,2200,4400,'Credit Card','C003'),
('T014','2025-05-02','Wireless Mouse','Electronics','South','Offline',3,650,1950,'UPI','C004'),
('T015','2025-05-17','Yoga Mat','Sports','North','Online',2,950,1900,'Net Banking','C005'),
('T016','2025-05-25','Notebook','Stationery','East','Offline',10,80,800,'Cash','C006'),
('T017','2025-06-04','Smart Watch','Electronics','West','Online',1,3200,3200,'Credit Card','C007'),
('T018','2025-06-10','Water Bottle','Home & Kitchen','North','Offline',4,350,1400,'UPI','C008'),
('T019','2025-06-18','Cotton T-Shirt','Fashion','South','Online',3,499,1497,'Cash','C009'),
('T020','2025-06-28','Bluetooth Speaker','Electronics','East','Online',2,1800,3600,'Net Banking','C010');

SELECT COUNT(*) AS Total_Records
FROM RetailTransactions;

SELECT * FROM RetailTransactions;

SELECT
    Region,
    SUM(TotalAmount) AS Total_Sales
FROM RetailTransactions
WHERE `Date` BETWEEN '2025-04-01' AND '2025-06-30'
GROUP BY Region
ORDER BY Total_Sales DESC;

SELECT
    ProductName,
    SUM(Quantity) AS Total_Quantity,
    SUM(TotalAmount) AS Total_Revenue
FROM RetailTransactions
GROUP BY ProductName
ORDER BY Total_Revenue DESC
LIMIT 5;

SELECT
    DATE_FORMAT(`Date`, '%Y-%m') AS Sales_Month,
    SUM(TotalAmount) AS Monthly_Sales
FROM RetailTransactions
GROUP BY Sales_Month
ORDER BY Sales_Month;

SELECT
    Region,
    SUM(TotalAmount) AS Region_Sales,
    ROUND(
        SUM(TotalAmount) * 100 /
        (SELECT SUM(TotalAmount)
         FROM RetailTransactions), 2
    ) AS Sales_Percentage
FROM RetailTransactions
GROUP BY Region
ORDER BY Sales_Percentage DESC;

SELECT
    DATE_FORMAT(`Date`, '%Y-%m') AS Sales_Month,
    SalesChannel,
    SUM(TotalAmount) AS Total_Sales
FROM RetailTransactions
GROUP BY Sales_Month, SalesChannel
ORDER BY Sales_Month, SalesChannel;

SELECT
    DATE_FORMAT(`Date`, '%Y-%m') AS Sales_Month,
    Category,
    SUM(TotalAmount) AS Category_Sales
FROM RetailTransactions
GROUP BY Sales_Month, Category
ORDER BY Sales_Month, Category;

SELECT
    CustomerID,
    COUNT(TransactionID) AS Total_Purchases,
    SUM(TotalAmount) AS Total_Spent
FROM RetailTransactions
GROUP BY CustomerID
HAVING COUNT(TransactionID) > 10;