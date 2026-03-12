USE TrendMartDB;

--Query 1 — Monthly revenue trend
SELECT 
    Month,
    DATENAME(MONTH, DATEFROMPARTS(2024, Month, 1)) AS Month_Name,
    COUNT(*) AS Transactions,
    SUM(Total_Amount) AS Revenue,
    AVG(Total_Amount) AS Avg_Order_Value
FROM Sales
GROUP BY Month
ORDER BY Month;

--Query 2 — Top product categories by revenue
SELECT 
    Product_Category,
    COUNT(*) AS Orders,
    SUM(Quantity) AS Units_Sold,
    SUM(Total_Amount) AS Revenue,
    ROUND(SUM(Total_Amount) * 100.0 / SUM(SUM(Total_Amount)) OVER(), 2) AS Revenue_Pct
FROM Sales
GROUP BY Product_Category
ORDER BY Revenue DESC;


--Query 3 — Top 10 products
SELECT TOP 10
    Product_Name,
    Product_Category,
    SUM(Quantity) AS Units_Sold,
    SUM(Total_Amount) AS Revenue
FROM Sales
GROUP BY Product_Name, Product_Category
ORDER BY Revenue DESC;

--Query 4 — Customer segmentation by spending
SELECT 
    Customer_ID, Name, Total_Spent,
    CASE 
        WHEN Total_Spent >= 5000 THEN 'High Value'
        WHEN Total_Spent >= 2000 THEN 'Mid Value'
        ELSE 'Low Value'
    END AS Segment
FROM Customers
ORDER BY Total_Spent DESC;

--Query 5 — Revenue by payment method
SELECT 
    Payment_Method,
    COUNT(*) AS Transactions,
    SUM(Total_Amount) AS Revenue
FROM Sales
GROUP BY Payment_Method
ORDER BY Revenue DESC;

--Query 6 — Customer purchase frequency
SELECT 
    c.Customer_ID, c.Name, c.Location,
    COUNT(s.Transaction_ID) AS Purchase_Count,
    SUM(s.Total_Amount) AS Lifetime_Revenue,
    AVG(s.Total_Amount) AS Avg_Transaction
FROM Customers c
JOIN Sales s ON c.Customer_ID = s.Customer_ID
GROUP BY c.Customer_ID, c.Name, c.Location
ORDER BY Purchase_Count DESC;