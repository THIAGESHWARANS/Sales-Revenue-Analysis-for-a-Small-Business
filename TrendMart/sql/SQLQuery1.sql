CREATE DATABASE TrendMartDB;
GO
USE TrendMartDB;
GO


CREATE TABLE Customers (
    Customer_ID VARCHAR(20) PRIMARY KEY,
    Name VARCHAR(100),
    Age INT,
    Gender VARCHAR(20),
    Location VARCHAR(100),
    Total_Spent DECIMAL(10,2)
);

CREATE TABLE Sales (
    Transaction_ID VARCHAR(50) PRIMARY KEY,
    Date DATETIME,
    Customer_ID VARCHAR(20),
    Product_Category VARCHAR(100),
    Product_Name VARCHAR(100),
    Quantity INT,
    Unit_Price DECIMAL(10,2),
    Total_Amount DECIMAL(10,2),
    Payment_Method VARCHAR(50),
    Month INT,
    Month_Name VARCHAR(20),
    Quarter INT,
    DayOfWeek VARCHAR(20),
    FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID)
);


CREATE VIEW vw_SalesSummary AS
SELECT 
    s.Transaction_ID,
    s.Date,
    s.Customer_ID,
    s.Product_Category,
    s.Product_Name,
    s.Quantity,
    s.Unit_Price,
    s.Total_Amount,
    s.Payment_Method,
    s.Month,
    s.Quarter,
    s.DayOfWeek,
    c.Name,
    c.Age,
    c.Gender,
    c.Location,
    r.Segment,
    r.RFM_Score,
    r.Recency,
    r.Frequency,
    r.Monetary
FROM Sales s
LEFT JOIN Customers c ON s.Customer_ID = c.Customer_ID
LEFT JOIN RFM_Segments r ON s.Customer_ID = r.Customer_ID;