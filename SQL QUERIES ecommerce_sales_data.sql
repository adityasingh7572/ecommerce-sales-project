CREATE DATABASE ecommerce_analytics;
USE ecommerce_analytics;
CREATE TABLE sales_data (
    Row_ID INT,
    Order_ID TEXT,
    Order_Date TEXT,
    Ship_Date TEXT,
    Ship_Mode TEXT,
    Customer_ID TEXT,
    Customer_Name TEXT,
    Segment TEXT,
    City TEXT,
    State TEXT,
    Region TEXT,
    Product_ID TEXT,
    Product_Name TEXT,
    Category TEXT,
    Sub_Category TEXT,
    Sales DECIMAL(10,2),
    Quantity INT,
    Discount DECIMAL(5,2),
    Profit DECIMAL(10,2),
    Cost_Price DECIMAL(10,2),
    Unit_Price DECIMAL(10,2)
);

-- Overall business metrics
SELECT 
    COUNT(DISTINCT Order_ID) as Total_Orders,
    COUNT(DISTINCT Customer_ID) as Total_Customers,
    ROUND(SUM(Sales), 2) as Total_Revenue,
    ROUND(SUM(Profit), 2) as Total_Profit,
    ROUND(SUM(Profit) / SUM(Sales) * 100, 2) as Profit_Margin_Pct,
    ROUND(AVG(Sales), 2) as Avg_Order_Value
FROM sales_data;

-- Monthly performance with growth rate
SELECT 
    DATE_FORMAT(Order_Date, '%Y-%m') AS Month,
    COUNT(DISTINCT Order_ID) AS Orders,
    ROUND(SUM(Sales), 2) AS Monthly_Sales,
    ROUND(SUM(Profit), 2) AS Monthly_Profit
FROM sales_data
GROUP BY DATE_FORMAT(Order_Date, '%Y-%m')
ORDER BY Month;


-- Customer ranking and segmentation
SELECT 
    Customer_ID,
    Customer_Name,
    Segment,
    COUNT(DISTINCT Order_ID) as Total_Orders,
    ROUND(SUM(Sales), 2) as Total_Revenue,
    ROUND(AVG(Sales), 2) as Avg_Order_Value,
    CASE 
        WHEN SUM(Sales) >= 5000 THEN 'VIP'
        WHEN SUM(Sales) >= 2000 THEN 'High Value'
        ELSE 'Regular'
    END as Customer_Tier
FROM sales_data
GROUP BY Customer_ID, Customer_Name, Segment
ORDER BY Total_Revenue DESC
LIMIT 10;

-- Category and product analysis
SELECT 
    Category,
    Sub_Category,
    COUNT(DISTINCT Product_ID) as Product_Count,
    SUM(Quantity) as Units_Sold,
    ROUND(SUM(Sales), 2) as Revenue,
    ROUND(SUM(Profit), 2) as Profit,
    ROUND(SUM(Profit) / SUM(Sales) * 100, 2) as Margin_Pct
FROM sales_data
GROUP BY Category, Sub_Category
ORDER BY Category, Revenue DESC;

-- Geographic analysis with ranking
SELECT 
    Region,
    COUNT(DISTINCT Order_ID) as Orders,
    COUNT(DISTINCT Customer_ID) as Customers,
    ROUND(SUM(Sales), 2) as Revenue,
    ROUND(SUM(Profit), 2) as Profit,
    ROUND(AVG(Sales), 2) as Avg_Order_Value,
    ROUND(SUM(Sales) * 100.0 / (SELECT SUM(Sales) FROM sales_data), 2) as Revenue_Share_Pct
FROM sales_data
GROUP BY Region
ORDER BY Revenue DESC;

SELECT 
    Customer_ID,
    Customer_Name,
    Segment,
    COUNT(DISTINCT Order_ID) AS Purchase_Frequency,
    ROUND(SUM(Sales), 2) AS Lifetime_Value,
    ROUND(AVG(Sales), 2) AS Avg_Order_Value,
    DATEDIFF(MAX(Order_Date), MIN(Order_Date)) AS Customer_Age_Days,
    MIN(Order_Date) AS First_Purchase,
    MAX(Order_Date) AS Last_Purchase
FROM sales_data
GROUP BY Customer_ID, Customer_Name, Segment
ORDER BY Lifetime_Value DESC
LIMIT 20;


-- Pricing strategy analysis
SELECT 
    CASE 
        WHEN Discount = 0 THEN '0% - No Discount'
        WHEN Discount <= 0.10 THEN '1-10%'
        WHEN Discount <= 0.20 THEN '11-20%'
        ELSE '21%+'
    END as Discount_Range,
    COUNT(*) as Transactions,
    ROUND(AVG(Sales), 2) as Avg_Sales,
    ROUND(AVG(Profit), 2) as Avg_Profit,
    ROUND(AVG(Profit / Sales) * 100, 2) as Avg_Margin_Pct
FROM sales_data
GROUP BY Discount_Range
ORDER BY Discount_Range;

-- YoY comparison (advanced)
WITH yearly_sales AS (
    SELECT 
        YEAR(Order_Date) AS Year,
        ROUND(SUM(Sales), 2) AS Annual_Sales,
        ROUND(SUM(Profit), 2) AS Annual_Profit
    FROM sales_data
    GROUP BY YEAR(Order_Date)
)

SELECT 
    Year,
    Annual_Sales,
    Annual_Profit,
    LAG(Annual_Sales) OVER (ORDER BY Year) AS Previous_Year_Sales,
    ROUND(Annual_Sales - LAG(Annual_Sales) OVER (ORDER BY Year), 2) AS Sales_Growth,
    ROUND(
        (Annual_Sales - LAG(Annual_Sales) OVER (ORDER BY Year)) / 
        NULLIF(LAG(Annual_Sales) OVER (ORDER BY Year),0) * 100,
        2
    ) AS Growth_Pct
FROM yearly_sales
ORDER BY Year;


-- Product profitability analysis
(
    SELECT 
        'Top Profitable' AS Category,
        Product_Name,
        ROUND(SUM(Sales), 2) AS Sales,
        ROUND(SUM(Profit), 2) AS Profit,
        ROUND(SUM(Profit) / NULLIF(SUM(Sales),0) * 100, 2) AS Margin_Pct
    FROM sales_data
    GROUP BY Product_Name
    ORDER BY Profit DESC
    LIMIT 5
)

UNION ALL

(
    SELECT 
        'Loss Making' AS Category,
        Product_Name,
        ROUND(SUM(Sales), 2) AS Sales,
        ROUND(SUM(Profit), 2) AS Profit,
        ROUND(SUM(Profit) / NULLIF(SUM(Sales),0) * 100, 2) AS Margin_Pct
    FROM sales_data
    GROUP BY Product_Name
    ORDER BY Profit ASC
    LIMIT 5
);

-- Retention analysis
SELECT 
    Customer_ID,
    Customer_Name,
    MAX(Order_Date) AS Last_Order_Date,
    DATEDIFF(CURDATE(), MAX(Order_Date)) AS Days_Since_Last_Order,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    ROUND(SUM(Sales), 2) AS Total_Revenue,
    CASE 
        WHEN DATEDIFF(CURDATE(), MAX(Order_Date)) > 180 THEN 'Churned'
        WHEN DATEDIFF(CURDATE(), MAX(Order_Date)) > 90 THEN 'At Risk'
        ELSE 'Active'
    END AS Customer_Status
FROM sales_data
GROUP BY Customer_ID, Customer_Name
ORDER BY Days_Since_Last_Order DESC
LIMIT 30;
