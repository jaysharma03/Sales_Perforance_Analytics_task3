CREATE DATABASE sales_task3;
USE sales_task3;
CREATE TABLE Orders (
    Order_ID VARCHAR(20),
    Order_Date DATE,
    Customer_ID VARCHAR(20),
    Category VARCHAR(50),
    Sales DECIMAL(10,2),
    Profit DECIMAL(10,2),
    Discount DECIMAL(4,2)
);
CREATE TABLE Customers(
    Customer_ID VARCHAR(20),
    Customer_Name VARCHAR(100),
    Region VARCHAR(50),
    Segment VARCHAR(50)
);

-- Monthly Performance Analysis
SELECT 
    YEAR(Order_Date) AS Year,
    MONTH(Order_Date) AS Month,
    SUM(Sales) AS Monthly_Sales,
    SUM(Profit) AS Monthly_Profit
FROM Orders
GROUP BY YEAR(Order_Date), MONTH(Order_Date)
ORDER BY Year, Month;

-- Growth Rate Calculation (Using Subquery)
SELECT 
    t1.Month,
    t1.Monthly_Sales,
    ((t1.Monthly_Sales - t2.Monthly_Sales) / t2.Monthly_Sales) * 100 AS Growth_Percentage
FROM 
    (SELECT MONTH(Order_Date) AS Month, SUM(Sales) AS Monthly_Sales
     FROM Orders
     GROUP BY MONTH(Order_Date)) t1
JOIN 
    (SELECT MONTH(Order_Date) AS Month, SUM(Sales) AS Monthly_Sales
     FROM Orders
     GROUP BY MONTH(Order_Date)) t2
ON t1.Month = t2.Month + 1
ORDER BY t1.Month;

-- Use CASE For Business Classification
SELECT 
    Order_ID,
    Sales,
    CASE 
        WHEN Sales > 1000 THEN 'High Value'
        WHEN Sales BETWEEN 500 AND 1000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS Order_Category
FROM Orders;

-- Idenitify Underperforming Region
SELECT 
    c.Region,
    SUM(o.Sales) AS Total_Sales,
    SUM(o.Profit) AS Total_Profit
FROM Orders o
JOIN Customers c
ON o.Customer_ID = c.Customer_ID
GROUP BY c.Region
HAVING SUM(o.Profit) <0;