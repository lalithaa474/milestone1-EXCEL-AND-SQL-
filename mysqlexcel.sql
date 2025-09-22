DROP DATABASE excelsql;
CREATE DATABASE excelsql;
SHOW DATABASES;
USE excelsql;
CREATE TABLE SalesData (
    RowID INT,
    OrderID VARCHAR(20),
    OrderDate DATE,
    ShipDate DATE,
    ShipMode VARCHAR(50),
    CustomerID VARCHAR(20),
    CustomerName VARCHAR(100),
    Segment VARCHAR(50),
    Country VARCHAR(50),
    City VARCHAR(50),
    State VARCHAR(50),
    PostalCode INT,
    Region VARCHAR(50),
    ProductID VARCHAR(50),
    Category VARCHAR(50),
    SubCategory VARCHAR(50),
    ProductName VARCHAR(255),
    Sales DECIMAL(10,2),
    OriginalQuantity INT,
    Discount DECIMAL(5,2),
    Profit DECIMAL(10,2));
 
 -- Show the first 10 rows of the table.
SELECT * FROM SalesData LIMIT 10;






-- Count the total number of rows in the table.
SELECT COUNT(*) AS TotalRows FROM SalesData;


-- Find the total sales for all records.
SELECT SUM(Sales) AS TotalSales FROM SalesData;

-- Calculate the average profit.
SELECT AVG(Profit) AS AverageProfit FROM SalesData;




-- Find the maximum and minimum sales.
SELECT MAX(Sales) AS MaxSale,
       MIN(Sales) AS MinSale
FROM SalesData;


-- Show total sales and profit by category.***************************
SELECT Category,SUM(Sales) AS TotalSales, SUM(Profit) AS TotalProfit FROM SalesData GROUP BY Category;


-- Show top 5 products by total sales.
SELECT ProductName,
       SUM(Sales) AS TotalSales
FROM SalesData
GROUP BY ProductName
ORDER BY TotalSales DESC
LIMIT 5;



-- Count the number of orders per customer.
SELECT CustomerName,
       COUNT(OrderID) AS TotalOrders
FROM SalesData
GROUP BY CustomerName
ORDER BY TotalOrders DESC;


-- Find the total sales per region.
SELECT Region,
       SUM(Sales) AS TotalSales
FROM SalesData
GROUP BY Region;


-- Find the top 5 states by total profit.
SELECT State,
       SUM(Profit) AS TotalProfit
FROM SalesData
GROUP BY State
ORDER BY TotalProfit DESC
LIMIT 5;


-- Count how many orders were shipped in each Ship Mode.
SELECT ShipMode,
       COUNT(*) AS TotalOrders
FROM SalesData
GROUP BY ShipMode;


-- Find the number of unique customers.
SELECT COUNT(DISTINCT CustomerID) AS UniqueCustomers
FROM SalesData;


-- Show monthly total sales (using OrderDate).
SELECT DATE_FORMAT(OrderDate, '%Y-%m') AS Month,
       SUM(Sales) AS TotalSales
FROM SalesData
GROUP BY Month
ORDER BY Month;

-- Find all orders with negative profit.
SELECT *
FROM SalesData
WHERE Profit < 0;

-- Calculate the discount percentage per product.
SELECT ProductName,
       AVG(Discount)*100 AS AvgDiscountPercent
FROM SalesData
GROUP BY ProductName;

    
    

    
    


    
    


    



  
    
    








