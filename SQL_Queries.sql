-- ============================================
-- Sales Performance Analysis
-- Data Analytics & Business Intelligence Internship
-- Author: Avanti Panwar
-- ============================================

USE SalesDB;

---------------------------------------------------
-- Query 1: Display All Records
---------------------------------------------------

SELECT * FROM salesdb33;


---------------------------------------------------
-- Query 2: Total Number of Records
---------------------------------------------------

SELECT COUNT(*) AS Total_Records
FROM salesdb33;


---------------------------------------------------
-- Query 3: Monthly Sales and Profit Analysis
---------------------------------------------------

SELECT
    YEAR(Order_Date) AS Year,
    MONTH(Order_Date) AS Month,
    SUM(Sales) AS Monthly_Sales,
    SUM(Profit) AS Monthly_Profit
FROM salesdb33
GROUP BY YEAR(Order_Date), MONTH(Order_Date)
ORDER BY Year, Month;


---------------------------------------------------
-- Query 4: Month-over-Month Sales Growth
---------------------------------------------------

SELECT
    t1.Month,
    t1.Monthly_Sales,
    t2.Monthly_Sales AS Previous_Month_Sales,
    ROUND(
        ((t1.Monthly_Sales - t2.Monthly_Sales) * 100.0)
        / t2.Monthly_Sales,
        2
    ) AS Growth_Percentage
FROM
(
    SELECT
        MONTH(Order_Date) AS Month,
        SUM(Sales) AS Monthly_Sales
    FROM salesdb33
    GROUP BY MONTH(Order_Date)
) t1
JOIN
(
    SELECT
        MONTH(Order_Date) AS Month,
        SUM(Sales) AS Monthly_Sales
    FROM salesdb33
    GROUP BY MONTH(Order_Date)
) t2
ON t1.Month = t2.Month + 1;


---------------------------------------------------
-- Query 5: Sales Classification using CASE
---------------------------------------------------

SELECT
Order_ID,
Sales,

CASE

WHEN Sales>10000 THEN 'High Value'

WHEN Sales BETWEEN 5000 AND 10000 THEN 'Medium Value'

ELSE 'Low Value'

END AS Sales_Category

FROM salesdb33;


---------------------------------------------------
-- Query 6: Product Category Profit
---------------------------------------------------

SELECT

Product_Category,

SUM(Profit) AS Total_Profit

FROM salesdb33

GROUP BY Product_Category;


---------------------------------------------------
-- Query 7: Underperforming Categories
---------------------------------------------------

SELECT

Product_Category,

SUM(Profit) AS Total_Profit

FROM salesdb33

GROUP BY Product_Category

HAVING SUM(Profit)<5000;


---------------------------------------------------
-- Query 8: Total Sales
---------------------------------------------------

SELECT

SUM(Sales) AS Total_Sales

FROM salesdb33;


---------------------------------------------------
-- Query 9: Total Profit
---------------------------------------------------

SELECT

SUM(Profit) AS Total_Profit

FROM salesdb33;


---------------------------------------------------
-- Query 10: Average Discount
---------------------------------------------------

SELECT

AVG(Discount) AS Average_Discount

FROM salesdb33;


---------------------------------------------------
-- Query 11: Highest Sale
---------------------------------------------------

SELECT MAX(Sales) AS Highest_Sale

FROM salesdb33;


---------------------------------------------------
-- Query 12: Lowest Sale
---------------------------------------------------

SELECT MIN(Sales) AS Lowest_Sale

FROM salesdb33;


---------------------------------------------------
-- Query 13: Total Quantity Sold
---------------------------------------------------

SELECT SUM(Quantity) AS Total_Quantity

FROM salesdb33;


---------------------------------------------------
-- Query 14: Top 5 Highest Sales
---------------------------------------------------

SELECT TOP 5 *

FROM salesdb33

ORDER BY Sales DESC;


---------------------------------------------------
-- Query 15: Monthly Total Quantity
---------------------------------------------------

SELECT

MONTH(Order_Date) AS Month,

SUM(Quantity) AS Total_Quantity

FROM salesdb33

GROUP BY MONTH(Order_Date)

ORDER BY Month;