ALTER TABLE Retail_Sales_Analysis
MODIFY Order_ID VARCHAR(20);

 ALTER TABLE Retail_Sales_Analysis
MODIFY Order_Date VARCHAR(20);
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 26.10/Uploads/Retail_Sales_Analysis_CSV.csv'
INTO TABLE Retail_Sales_Analysis
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(Order_ID, Order_Date, Customer_Name, City, Product,
 Quantity, Unit_Price, @sales, @cost, @profit)
SET
Sales = REPLACE(@sales, ',', ''),
Cost = REPLACE(@cost, ',', ''),
Profit = REPLACE(@profit, ',', '');
 SELECT COUNT(*) FROM Retail_Sales_Analysis;
 SELECT * FROM Retail_Sales_Analysis;
 SELECT SUM(Sales) AS total_sales FROM Retail_Sales_Analysis;
 SELECT SUM(Profit) AS total_profit FROM Retail_Sales_Analysis;
 SELECT SUM(Cost) AS total_cost FROM Retail_Sales_Analysis;
 SELECT COUNT(Order_ID) AS total_orders FROM Retail_Sales_Analysis;
 SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT Order_ID) AS unique_orders
FROM Retail_Sales_Analysis;
SELECT
    City,
    SUM(Sales) AS Total_Sales
FROM Retail_Sales_Analysis
GROUP BY City
ORDER BY Total_Sales DESC;
SELECT
    Product,
    SUM(Sales) AS Total_Sales
FROM Retail_Sales_Analysis
GROUP BY Product
ORDER BY Total_Sales DESC;
SELECT
    MONTH(Order_Date) AS Sales_Month,
    SUM(Sales) AS Total_Sales
FROM Retail_Sales_Analysis
GROUP BY MONTH(Order_Date)
ORDER BY Sales_Month;
SELECT Order_Date
FROM Retail_Sales_Analysis
LIMIT 10;
DESCRIBE Retail_Sales_Analysis;
SELECT Order_Date
FROM Retail_Sales_Analysis
LIMIT 10;
SELECT
    MONTH(STR_TO_DATE(Order_Date, '%d-%m-%Y')) AS Sales_Month,
    SUM(Sales) AS Total_Sales
FROM Retail_Sales_Analysis
GROUP BY Sales_Month
ORDER BY Sales_Month;
SELECT
    MONTHNAME(STR_TO_DATE(Order_Date, '%d-%m-%Y')) AS Month_Name,
    SUM(Sales) AS Total_Sales
FROM Retail_Sales_Analysis
GROUP BY MONTH(STR_TO_DATE(Order_Date, '%d-%m-%Y')),
         MONTHNAME(STR_TO_DATE(Order_Date, '%d-%m-%Y'))
ORDER BY MONTH(STR_TO_DATE(Order_Date, '%d-%m-%Y'));
WITH Yearly_Sales AS (
    SELECT
        YEAR(STR_TO_DATE(Order_Date, '%d-%m-%Y')) AS Sales_Year,
        SUM(Sales) AS Total_Sales
    FROM Retail_Sales_Analysis
    GROUP BY Sales_Year
),
Sales_With_Lag AS (
    SELECT
        Sales_Year,
        Total_Sales,
        LAG(Total_Sales) OVER (ORDER BY Sales_Year) AS Previous_Sales
    FROM Yearly_Sales
)
SELECT
    Sales_Year,
    Total_Sales,
    Previous_Sales,
    ROUND(
        (Total_Sales - Previous_Sales) / Previous_Sales * 100,
        2
    ) AS Growth
FROM Sales_With_Lag
ORDER BY Sales_Year;
WITH Monthly_Sales AS (
    SELECT
        YEAR(STR_TO_DATE(Order_Date, '%d-%m-%Y')) AS Sales_Year,
        MONTH(STR_TO_DATE(Order_Date, '%d-%m-%Y')) AS Sales_Month,
        SUM(Sales) AS Total_Sales
    FROM Retail_Sales_Analysis
    GROUP BY Sales_Year, Sales_Month
)
SELECT
    Sales_Year,
    Sales_Month,
    Total_Sales,
    SUM(Total_Sales) OVER (
        ORDER BY Sales_Year, Sales_Month
    ) AS Cumulative_Sales
FROM Monthly_Sales
ORDER BY Sales_Year, Sales_Month;
WITH Monthly_Sales AS (
    SELECT
        City, YEAR(STR_TO_DATE(Order_Date, '%d-%m-%Y')) AS Sales_Year,
        MONTH(STR_TO_DATE(Order_Date, '%d-%m-%Y')) AS Sales_Month,
        SUM(Sales) AS Total_Sales
    FROM Retail_Sales_Analysis
    GROUP BY Sales_Year, Sales_Month, City
)
SELECT
   City, Sales_Year,
    Sales_Month,
    Total_Sales,
    SUM(Total_Sales) OVER (
        PARTITION BY City 
        ORDER BY Sales_Year, Sales_Month, City
    ) AS Cumulative_Sales
FROM Monthly_Sales
ORDER BY Sales_Year, Sales_Month, City;
SELECT
    City,
    SUM(Profit) AS Total_Profit
FROM Retail_Sales_Analysis
GROUP BY City
ORDER BY Total_Profit DESC;
SELECT
    Product,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS Profit_Margin
FROM Retail_Sales_Analysis
GROUP BY Product
ORDER BY Total_Sales DESC;
SELECT Product, SUM(Profit) AS total_profit FROM Retail_Sales_Analysis GROUP BY Product ORDER BY total_profit DESC LIMIT 1;
SELECT
    Product,
    SUM(Profit) AS Total_Profit
FROM Retail_Sales_Analysis
GROUP BY Product
ORDER BY Total_Profit ASC
LIMIT 1;
SELECT
    City,
    SUM(Profit) AS Total_Profit,
    ROUND(
        SUM(Profit) / (SELECT SUM(Profit)
                      FROM Retail_Sales_Analysis) * 100,
        2
    ) AS Profit_Contribution_Percentage
FROM Retail_Sales_Analysis
GROUP BY City
ORDER BY Profit_Contribution_Percentage DESC;
SELECT
    SUM(Sales) AS Total_Sales,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    ROUND(
        SUM(Sales) / COUNT(DISTINCT Order_ID),
        2
    ) AS Average_Order_Value
FROM Retail_Sales_Analysis;
SELECT
    Order_ID,
    COUNT(*) AS Record_Count
FROM Retail_Sales_Analysis
GROUP BY Order_ID
HAVING COUNT(*) > 1;
SELECT COUNT(*) AS Total_Records
FROM Retail_Sales_Analysis;
SELECT COUNT(DISTINCT Order_ID) AS Unique_Orders
FROM Retail_Sales_Analysis;
SELECT
    SUM(Sales) AS Total_Sales,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    ROUND(
        SUM(Sales) / COUNT(DISTINCT Order_ID), 2
    ) AS Average_Order_Value
FROM Retail_Sales_Analysis;
SELECT Order_ID, SUM(Sales) AS total_sales FROM Retail_Sales_Analysis GROUP BY Order_ID ORDER BY total_sales ASC LIMIT 1;
SELECT
    Order_ID,
    COUNT(*) AS Record_Count
FROM Retail_Sales_Analysis
GROUP BY Order_ID
HAVING COUNT(*) > 1
ORDER BY Record_Count DESC;
SELECT
    City,
    Sales,
    ROW_NUMBER() OVER(
        PARTITION BY City
        ORDER BY Sales DESC
    ) AS row_num
FROM Retail_Sales_Analysis;
SELECT
    City,
    Sales,
    RANK() OVER(
        ORDER BY Sales DESC
    ) AS sales_rank
FROM Retail_Sales_Analysis;
SELECT
    City,
    Sales,
    DENSE_RANK() OVER(
        ORDER BY Sales DESC
    ) AS sales_rank
FROM Retail_Sales_Analysis;
SELECT
    City,
    Sales,
    LAG(Sales) OVER(
        ORDER BY Sales DESC
    ) AS previous_sales
FROM Retail_Sales_Analysis;
SELECT
    City,
    Sales,
    LEAD(Sales) OVER(
        ORDER BY Sales DESC
    ) AS next_sales
FROM Retail_Sales_Analysis;
SELECT
    Order_ID,
    Sales,
    SUM(Sales) OVER(
        ORDER BY Order_ID
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS running_total
FROM Retail_Sales_Analysis;
WITH City_Sales AS (
    SELECT
        City,
        SUM(Sales) AS Total_Sales
    FROM Retail_Sales_Analysis
    GROUP BY City
)
SELECT * FROM City_Sales ORDER BY Total_Sales DESC;
SELECT
    Order_ID,
    City,
    Sales,
    CASE
        WHEN Sales >= 50000 THEN 'High Sales'
        WHEN Sales >= 20000 THEN 'Medium Sales'
        ELSE 'Low Sales'
    END AS Sales_Category
FROM Retail_Sales_Analysis;
SELECT
    Order_ID,
    City,
    Sales
FROM Retail_Sales_Analysis
WHERE Sales > (
    SELECT AVG(Sales)
    FROM Retail_Sales_Analysis
)
ORDER BY Sales DESC;
SELECT
    Product,
    SUM(Sales) AS Total_Sales
FROM Retail_Sales_Analysis
GROUP BY Product
ORDER BY Total_Sales DESC
LIMIT 3;
SELECT
    City,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    ROUND(
        SUM(Profit) / NULLIF(SUM(Sales), 0) * 100,
        2
    ) AS Profit_Margin
FROM Retail_Sales_Analysis
GROUP BY City
ORDER BY Profit_Margin DESC;
SELECT
    Product,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    ROUND(
        SUM(Profit) / NULLIF(SUM(Sales), 0) * 100,
        2
    ) AS Profit_Margin
FROM Retail_Sales_Analysis
GROUP BY Product
ORDER BY Profit_Margin DESC;
SELECT
    MONTH(STR_TO_DATE(Order_Date, '%d-%m-%Y')) AS Sales_Month,
    SUM(Sales) AS Total_Sales
FROM Retail_Sales_Analysis
GROUP BY Sales_Month
ORDER BY Sales_Month;
SELECT
    QUARTER(STR_TO_DATE(Order_Date, '%d-%m-%Y')) AS Sales_Quarter,
    SUM(Sales) AS Total_Sales
FROM Retail_Sales_Analysis
GROUP BY Sales_Quarter
ORDER BY Sales_Quarter;
WITH Yearly_Sales AS (
    SELECT
        YEAR(STR_TO_DATE(Order_Date, '%d-%m-%Y')) AS Sales_Year,
        SUM(Sales) AS Total_Sales
    FROM Retail_Sales_Analysis
    GROUP BY Sales_Year
)
SELECT
    Sales_Year,
    Total_Sales,
    LAG(Total_Sales) OVER(ORDER BY Sales_Year) AS Previous_Year_Sales
FROM Yearly_Sales
ORDER BY Sales_Year;
WITH Yearly_Sales AS (
    SELECT
        YEAR(STR_TO_DATE(Order_Date, '%d-%m-%Y')) AS Sales_Year,
        SUM(Sales) AS Total_Sales
    FROM Retail_Sales_Analysis
    GROUP BY Sales_Year
),
Sales_Growth AS (
    SELECT
        Sales_Year,
        Total_Sales,
        LAG(Total_Sales) OVER(ORDER BY Sales_Year) AS Previous_Year_Sales
    FROM Yearly_Sales
)
SELECT
    Sales_Year,
    Total_Sales,
    Previous_Year_Sales,
    ROUND(
        (Total_Sales - Previous_Year_Sales)
        / NULLIF(Previous_Year_Sales, 0) * 100,
        2
    ) AS Growth_Percentage
FROM Sales_Growth;
SELECT
    City,
    SUM(Sales) AS Total_Sales,
    ROUND(
        SUM(Sales) /
        (SELECT SUM(Sales)
         FROM Retail_Sales_Analysis) * 100,
        2
    ) AS Sales_Contribution_Percentage
FROM Retail_Sales_Analysis
GROUP BY City
ORDER BY Sales_Contribution_Percentage DESC;
SELECT
    Product,
    SUM(Sales) AS Total_Sales,
    ROUND(
        SUM(Sales) /
        (SELECT SUM(Sales)
         FROM Retail_Sales_Analysis) * 100,
        2
    ) AS Sales_Contribution_Percentage
FROM Retail_Sales_Analysis
GROUP BY Product
ORDER BY Sales_Contribution_Percentage DESC;
SELECT
    Product,
    SUM(Profit) AS Total_Profit,
    DENSE_RANK() OVER(
        ORDER BY SUM(Profit) DESC
    ) AS Profit_Rank
FROM Retail_Sales_Analysis
GROUP BY Product
LIMIT 5;
SELECT
    Order_ID,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM Retail_Sales_Analysis
GROUP BY Order_ID
ORDER BY Total_Sales DESC
LIMIT 1;
SELECT
    Order_ID,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM Retail_Sales_Analysis
GROUP BY Order_ID
ORDER BY Total_Sales ASC
LIMIT 1;
SELECT
    City,
    ROUND(AVG(Sales), 2) AS Average_Sales,
    COUNT(*) AS Total_Records
FROM Retail_Sales_Analysis
GROUP BY City
ORDER BY Average_Sales DESC;
SELECT
    City,
    MAX(Sales) AS Highest_Sales,
    MIN(Sales) AS Lowest_Sales,
    AVG(Sales) AS Average_Sales
FROM Retail_Sales_Analysis
GROUP BY City
ORDER BY Highest_Sales DESC;
SELECT
    City,
    SUM(Profit) AS Total_Profit,
    ROUND(AVG(Profit), 2) AS Average_Profit,
    MAX(Profit) AS Highest_Profit,
    MIN(Profit) AS Lowest_Profit
FROM Retail_Sales_Analysis
GROUP BY City
ORDER BY Total_Profit DESC;
SELECT
    Product,
    SUM(Sales) AS Total_Sales,
    SUM(Cost) AS Total_Cost,
    SUM(Profit) AS Total_Profit,
    ROUND(
        SUM(Profit) / NULLIF(SUM(Sales), 0) * 100,
        2
    ) AS Profit_Margin
FROM Retail_Sales_Analysis
GROUP BY Product
ORDER BY Total_Profit DESC;
SELECT
    CASE
        WHEN Sales >= 50000 THEN 'High Sales'
        WHEN Sales >= 20000 THEN 'Medium Sales'
        ELSE 'Low Sales'
    END AS Sales_Category,
    COUNT(*) AS Total_Orders,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM Retail_Sales_Analysis
GROUP BY Sales_Category
ORDER BY Total_Sales DESC;
SELECT
    CASE
        WHEN Profit > 0 THEN 'Profit'
        WHEN Profit < 0 THEN 'Loss'
        ELSE 'No Profit No Loss'
    END AS Profit_Status,
    COUNT(*) AS Total_Records,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Net_Profit
FROM Retail_Sales_Analysis
GROUP BY Profit_Status;
SELECT
    City,
    SUM(Profit) AS Total_Profit,
    SUM(Sales) AS Total_Sales,
    ROUND(
        SUM(Profit) / NULLIF(SUM(Sales), 0) * 100,
        2
    ) AS Profit_Margin
FROM Retail_Sales_Analysis
GROUP BY City
ORDER BY Total_Profit DESC
LIMIT 3;
SELECT
    Order_ID,
    SUM(Profit) AS Order_Profit,
    SUM(SUM(Profit)) OVER(
        ORDER BY Order_ID
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS Running_Total_Profit
FROM Retail_Sales_Analysis
GROUP BY Order_ID
ORDER BY Order_ID;
SELECT
    MONTH(STR_TO_DATE(Order_Date, '%d-%m-%Y')) AS Sales_Month,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    ROUND(
        SUM(Profit) / NULLIF(SUM(Sales), 0) * 100,
        2
    ) AS Profit_Margin
FROM Retail_Sales_Analysis
GROUP BY Sales_Month
ORDER BY Total_Profit DESC;
SELECT
    YEAR(STR_TO_DATE(Order_Date, '%d-%m-%Y')) AS Sales_Year,
    SUM(Sales) AS Total_Sales,
    SUM(Cost) AS Total_Cost,
    SUM(Profit) AS Total_Profit,
    ROUND(
        SUM(Profit) / NULLIF(SUM(Sales), 0) * 100,
        2
    ) AS Profit_Margin
FROM Retail_Sales_Analysis
GROUP BY Sales_Year
ORDER BY Sales_Year;
SELECT
    City,
    Product,
    SUM(Sales) AS Total_Sales,
    DENSE_RANK() OVER(
        PARTITION BY City
        ORDER BY SUM(Sales) DESC
    ) AS Product_Rank
FROM Retail_Sales_Analysis
GROUP BY City, Product
ORDER BY City, Product_Rank;
WITH Product_Ranking AS (
    SELECT
        City,
        Product,
        SUM(Sales) AS Total_Sales,
        DENSE_RANK() OVER(
            PARTITION BY City
            ORDER BY SUM(Sales) DESC
        ) AS Product_Rank
    FROM Retail_Sales_Analysis
    GROUP BY City, Product
)
SELECT *
FROM Product_Ranking
WHERE Product_Rank <= 2
ORDER BY City, Product_Rank;
WITH Order_Sales AS (
    SELECT
        Order_ID,
        SUM(Sales) AS Total_Sales,
        SUM(Profit) AS Total_Profit
    FROM Retail_Sales_Analysis
    GROUP BY Order_ID
)
SELECT
    Order_ID,
    Total_Sales,
    Total_Profit,
    RANK() OVER(
        ORDER BY Total_Sales DESC
    ) AS Sales_Rank
FROM Order_Sales
ORDER BY Sales_Rank;
SELECT
    Order_ID,
    Sales,
    ROUND(
        AVG(Sales) OVER(
            ORDER BY Order_ID
            ROWS BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
        ),
        2
    ) AS Running_Average_Sales
FROM Retail_Sales_Analysis
ORDER BY Order_ID;
SELECT
    Product,
    SUM(Cost) AS Total_Cost,
    SUM(Profit) AS Total_Profit,
    SUM(Sales) AS Total_Sales,
    ROUND(
        SUM(Profit) / NULLIF(SUM(Cost), 0) * 100,
        2
    ) AS Return_on_Cost_Percentage
FROM Retail_Sales_Analysis
GROUP BY Product
ORDER BY Return_on_Cost_Percentage DESC;
WITH City_Product_Profit AS (
    SELECT
        City,
        Product,
        SUM(Profit) AS Total_Profit
    FROM Retail_Sales_Analysis
    GROUP BY City, Product
),
Profit_Ranking AS (
    SELECT
        City,
        Product,
        Total_Profit,
        DENSE_RANK() OVER(
            PARTITION BY City
            ORDER BY Total_Profit DESC
        ) AS Profit_Rank
    FROM City_Product_Profit
)
SELECT *
FROM Profit_Ranking
WHERE Profit_Rank = 1
ORDER BY City;
WITH Order_Sales AS (
    SELECT
        Order_ID,
        SUM(Sales) AS Total_Sales
    FROM Retail_Sales_Analysis
    GROUP BY Order_ID
)
SELECT
    Order_ID,
    Total_Sales,
    LAG(Total_Sales) OVER(
        ORDER BY Order_ID
    ) AS Previous_Order_Sales,
    Total_Sales -
    LAG(Total_Sales) OVER(
        ORDER BY Order_ID
    ) AS Sales_Difference
FROM Order_Sales
ORDER BY Order_ID;
SELECT
    Product,
    SUM(Profit) AS Total_Profit,
    ROUND(
        SUM(Profit) /
        NULLIF(
            (SELECT SUM(Profit)
             FROM Retail_Sales_Analysis), 0
        ) * 100,
        2
    ) AS Profit_Contribution_Percentage
FROM Retail_Sales_Analysis
GROUP BY Product
ORDER BY Profit_Contribution_Percentage DESC;
SELECT
    Product,
    SUM(Sales) AS Total_Sales,
    SUM(Cost) AS Total_Cost,
    SUM(Profit) AS Total_Profit
FROM Retail_Sales_Analysis
GROUP BY Product
HAVING SUM(Profit) < 0
ORDER BY Total_Profit ASC;
SELECT
    Product,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    ROUND(
        SUM(Profit) / NULLIF(SUM(Sales), 0) * 100,
        2
    ) AS Profit_Margin
FROM Retail_Sales_Analysis
GROUP BY Product
HAVING SUM(Sales) >= 50000
   AND SUM(Profit) / NULLIF(SUM(Sales), 0) * 100 < 20
ORDER BY Total_Sales DESC;
SELECT
    City,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Cost) AS Total_Cost,
    ROUND(
        SUM(Sales) - SUM(Profit),
        2
    ) AS Sales_Profit_Difference
FROM Retail_Sales_Analysis
GROUP BY City
ORDER BY Total_Sales DESC;
WITH Product_Sales AS (
    SELECT
        Product,
        SUM(Sales) AS Total_Sales
    FROM Retail_Sales_Analysis
    GROUP BY Product
)
SELECT
    Product,
    Total_Sales,
    ROUND(
        Total_Sales /
        NULLIF(SUM(Total_Sales) OVER(), 0) * 100,
        2
    ) AS Sales_Percentage
FROM Product_Sales
ORDER BY Sales_Percentage DESC;
SELECT
    Order_ID,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    DENSE_RANK() OVER(
        ORDER BY SUM(Profit) DESC
    ) AS Profit_Rank
FROM Retail_Sales_Analysis
GROUP BY Order_ID
ORDER BY Total_Profit DESC
LIMIT 5;
WITH Product_Profit AS (
    SELECT
        Product,
        SUM(Profit) AS Total_Profit
    FROM Retail_Sales_Analysis
    GROUP BY Product
)
SELECT
    Product,
    Total_Profit
FROM Product_Profit
WHERE Total_Profit < (
    SELECT AVG(Total_Profit)
    FROM Product_Profit
)
ORDER BY Total_Profit ASC;
WITH City_Sales AS (
    SELECT
        City,
        SUM(Sales) AS Total_Sales
    FROM Retail_Sales_Analysis
    GROUP BY City
)
SELECT
    City,
    Total_Sales,
    ROUND(
        Total_Sales /
        NULLIF(SUM(Total_Sales) OVER(), 0) * 100,
        2
    ) AS Sales_Contribution,
    DENSE_RANK() OVER(
        ORDER BY Total_Sales DESC
    ) AS City_Rank
FROM City_Sales
ORDER BY City_Rank;
SELECT
    Product,
    ROUND(AVG(Profit), 2) AS Average_Profit,
    DENSE_RANK() OVER(
        ORDER BY AVG(Profit) DESC
    ) AS Profit_Rank
FROM Retail_Sales_Analysis
GROUP BY Product
ORDER BY Profit_Rank;
SELECT
    City,
    Product,
    COUNT(*) AS Total_Records,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    ROUND(AVG(Sales), 2) AS Average_Sales,
    ROUND(AVG(Profit), 2) AS Average_Profit
FROM Retail_Sales_Analysis
GROUP BY City, Product
ORDER BY Total_Sales DESC;
SELECT
    Order_ID,
    COUNT(*) AS Record_Count,
    SUM(Sales) AS Total_Sales
FROM Retail_Sales_Analysis
GROUP BY Order_ID
HAVING COUNT(*) > 1
ORDER BY Record_Count DESC;
SELECT
    COUNT(*) AS Total_Records,
    SUM(CASE WHEN Order_ID IS NULL THEN 1 ELSE 0 END) AS Missing_Order_ID,
    SUM(CASE WHEN Order_Date IS NULL THEN 1 ELSE 0 END) AS Missing_Order_Date,
    SUM(CASE WHEN City IS NULL THEN 1 ELSE 0 END) AS Missing_City,
    SUM(CASE WHEN Product IS NULL THEN 1 ELSE 0 END) AS Missing_Product,
    SUM(CASE WHEN Sales IS NULL THEN 1 ELSE 0 END) AS Missing_Sales,
    SUM(CASE WHEN Profit IS NULL THEN 1 ELSE 0 END) AS Missing_Profit,
    SUM(CASE WHEN Cost IS NULL THEN 1 ELSE 0 END) AS Missing_Cost
FROM Retail_Sales_Analysis;
SELECT
    COUNT(*) AS Total_Records,
    SUM(CASE WHEN Sales < 0 THEN 1 ELSE 0 END) AS Negative_Sales,
    SUM(CASE WHEN Cost < 0 THEN 1 ELSE 0 END) AS Negative_Cost,
    SUM(CASE WHEN Profit < 0 THEN 1 ELSE 0 END) AS Negative_Profit
FROM Retail_Sales_Analysis;
SELECT
    MIN(STR_TO_DATE(Order_Date, '%d-%m-%Y')) AS First_Order_Date,
    MAX(STR_TO_DATE(Order_Date, '%d-%m-%Y')) AS Latest_Order_Date,
    COUNT(*) AS Total_Records
FROM Retail_Sales_Analysis;