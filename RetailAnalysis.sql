use retail_db;
CREATE TABLE RetailTransactions (
    TransactionID INT,
    Date DATE,
    ProductName VARCHAR(255),
    Category VARCHAR(100),
    Region VARCHAR(50),
    SalesChannel VARCHAR(50),
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    TotalAmount DECIMAL(10,2),
    PaymentMode VARCHAR(50),
    CustomerID INT
);
INSERT INTO RetailTransactions VALUES
(1,'2023-01-02','Laptop','Electronics','West','Online',1,50000,50000,'UPI',101),
(2,'2023-01-03','Mobile','Electronics','North','Offline',2,20000,40000,'Cash',102),
(3,'2023-01-05','Shoes','Fashion','South','Online',3,2500,7500,'Card',103),
(4,'2023-01-08','TV','Electronics','West','Offline',1,45000,45000,'UPI',104),
(5,'2023-01-10','Shirt','Fashion','East','Online',5,1000,5000,'Card',105),
(6,'2023-01-12','Tablet','Electronics','North','Online',2,15000,30000,'UPI',106),
(7,'2023-01-15','Watch','Accessories','West','Offline',4,3000,12000,'Cash',107),
(8,'2023-01-18','Headphones','Electronics','South','Online',3,2500,7500,'Card',108),
(9,'2023-01-20','Bag','Accessories','East','Offline',2,4000,8000,'UPI',109),
(10,'2023-01-22','Laptop','Electronics','West','Online',1,52000,52000,'UPI',101),

(11,'2023-02-02','Mobile','Electronics','South','Online',2,18000,36000,'Card',102),
(12,'2023-02-05','Shoes','Fashion','North','Offline',3,2000,6000,'Cash',103),
(13,'2023-02-07','TV','Electronics','East','Online',1,47000,47000,'UPI',104),
(14,'2023-02-10','Shirt','Fashion','West','Online',4,1200,4800,'Card',105),
(15,'2023-02-12','Tablet','Electronics','South','Offline',1,14000,14000,'Cash',106),
(16,'2023-02-15','Watch','Accessories','North','Online',5,3500,17500,'UPI',107),
(17,'2023-02-18','Headphones','Electronics','West','Online',3,2200,6600,'Card',108),
(18,'2023-02-20','Bag','Accessories','East','Offline',2,4200,8400,'UPI',109),
(19,'2023-02-22','Laptop','Electronics','South','Online',1,51000,51000,'Card',101),
(20,'2023-02-25','Mobile','Electronics','West','Offline',2,19000,38000,'Cash',102),

(21,'2023-03-02','Shoes','Fashion','East','Online',3,2300,6900,'Card',103),
(22,'2023-03-05','TV','Electronics','North','Offline',1,46000,46000,'UPI',104),
(23,'2023-03-08','Shirt','Fashion','South','Online',5,1100,5500,'Card',105),
(24,'2023-03-10','Tablet','Electronics','West','Online',2,15500,31000,'UPI',106),
(25,'2023-03-12','Watch','Accessories','East','Offline',3,3200,9600,'Cash',107),
(26,'2023-03-15','Headphones','Electronics','North','Online',4,2400,9600,'Card',108),
(27,'2023-03-18','Bag','Accessories','South','Offline',2,3900,7800,'UPI',109),
(28,'2023-03-20','Laptop','Electronics','East','Online',1,53000,53000,'UPI',101),
(29,'2023-03-22','Mobile','Electronics','South','Online',3,21000,63000,'Card',102),
(30,'2023-03-25','Shoes','Fashion','West','Offline',2,2200,4400,'Cash',103),

(31,'2023-04-02','TV','Electronics','South','Online',1,48000,48000,'UPI',104),
(32,'2023-04-05','Shirt','Fashion','North','Offline',4,1300,5200,'Card',105),
(33,'2023-04-07','Tablet','Electronics','East','Online',2,16000,32000,'UPI',106),
(34,'2023-04-10','Watch','Accessories','South','Offline',3,3300,9900,'Cash',107),
(35,'2023-04-12','Headphones','Electronics','West','Online',5,2600,13000,'Card',108),
(36,'2023-04-15','Bag','Accessories','North','Online',2,4100,8200,'UPI',109),
(37,'2023-04-18','Laptop','Electronics','West','Online',1,54000,54000,'UPI',101),
(38,'2023-04-20','Mobile','Electronics','East','Offline',2,19500,39000,'Cash',102),
(39,'2023-04-22','Shoes','Fashion','South','Online',3,2400,7200,'Card',103),
(40,'2023-04-25','TV','Electronics','West','Offline',1,49000,49000,'UPI',104),

(41,'2023-05-02','Shirt','Fashion','East','Online',4,1250,5000,'Card',105),
(42,'2023-05-05','Tablet','Electronics','South','Offline',2,15000,30000,'Cash',106),
(43,'2023-05-07','Watch','Accessories','West','Online',3,3400,10200,'UPI',107),
(44,'2023-05-10','Headphones','Electronics','North','Online',4,2700,10800,'Card',108),
(45,'2023-05-12','Bag','Accessories','East','Offline',2,4300,8600,'UPI',109),
(46,'2023-05-15','Laptop','Electronics','South','Online',1,55000,55000,'Card',101),
(47,'2023-05-18','Mobile','Electronics','West','Offline',2,20000,40000,'Cash',102),
(48,'2023-05-20','Shoes','Fashion','North','Online',3,2500,7500,'Card',103),
(49,'2023-05-22','TV','Electronics','East','Online',1,50000,50000,'UPI',104),
(50,'2023-05-25','Shirt','Fashion','South','Offline',4,1400,5600,'Cash',105);

SELECT 
    Region,
    SUM(TotalAmount) AS TotalSales
FROM RetailTransactions
GROUP BY Region;

SELECT 
    ProductName,
    SUM(TotalAmount) AS Revenue
FROM RetailTransactions
GROUP BY ProductName
ORDER BY Revenue DESC
LIMIT 5;

SELECT 
    DATE_FORMAT(Date, '%Y-%m') AS Month,
    SUM(TotalAmount) AS TotalSales
FROM RetailTransactions
GROUP BY Month
ORDER BY Month;

SELECT 
    Region,
    SUM(TotalAmount) AS RegionSales,
    (SUM(TotalAmount) / 
        (SELECT SUM(TotalAmount) FROM RetailTransactions)
    ) * 100 AS ContributionPercent
FROM RetailTransactions
GROUP BY Region;

SELECT 
    DATE_FORMAT(Date, '%Y-%m') AS Month,
    SalesChannel,
    SUM(TotalAmount) AS Sales
FROM RetailTransactions
GROUP BY Month, SalesChannel
ORDER BY Month;

SELECT 
    Category,
    DATE_FORMAT(Date, '%Y-%m') AS Month,
    SUM(TotalAmount) AS Sales
FROM RetailTransactions
GROUP BY Category, Month
ORDER BY Category, Month;

SELECT 
    CustomerID,
    COUNT(*) AS PurchaseCount
FROM RetailTransactions
GROUP BY CustomerID
HAVING COUNT(*) > 2;