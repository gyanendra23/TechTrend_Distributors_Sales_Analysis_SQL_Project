CREATE DATABASE Consumer_Electronics_Distribution;
--  Region Wise total sales Order By Ranking And Find Highest And Lowest Sales -- 

WITH Region_Wise_Sales As 
(SELECT 
    Region, ROUND(SUM(Total_Sales), 1) AS Total_Sales
FROM
    sales_data
GROUP BY Region),
Ranking AS(
SELECT Region , Total_Sales ,
DENSE_RANK() OVER(ORDER BY Total_Sales Desc) AS Ranking 
FROM Region_Wise_Sales),
Categorize AS
(SELECT * , 
CASE WHEN Ranking = 4 Then "Lowest_Sales" 
     WHEN Ranking = 1 Then "Highest_Sales"
     Else "Medium_Sales"
     END As Category
     FROM Ranking
     )
	
SELECT 
    Region, Total_Sales, Category
FROM
    Categorize
Where Category != "Medium_Sales"   ;

-- Which product category contributes the most to total revenue
SELECT 
    Product_Category,
    ROUND(SUM(Total_Sales), 1) AS Total_Revenue
FROM
    sales_data
GROUP BY Product_Category
ORDER BY SUM(Total_Sales) DESC
LIMIT 1;

-- Which salesperson has the best performance overall (by revenue or growth)-- 
SELECT 
    SalesPerson, ROUND(SUM(Total_Sales), 1) AS Total_Sales
FROM
    sales_data
GROUP BY Salesperson
ORDER BY SUM(Total_Sales) DESC
LIMIT 1;

-- What are the top 5 best-selling and worst-selling products

With Product_Ranking AS 
(SELECT Product , Product_Category, Round(Sum(Total_Sales),1) AS Total_Revenue,
RANK() OVER (ORDER BY  Sum(Total_Sales) Desc) As Ranking
FROM sales_data 
GROUP BY Product, Product_Category),
Categorize_Product As
(SELECT Product, Product_Category,
CASE When Ranking IN (1,2,3,4,5) THEN "Best_Selling"
     WHEN Ranking IN (16,15,14,13,12) THEN "Worst_Selling"
     ELSE "Average_Selling"
End AS Product_Selling_Status 
FROM Product_Ranking)
Select Product ,Product_Category,Product_Selling_Status 
From Categorize_Product
Where Product_Selling_Status != "Average_Selling";

-- What’s the impact of discount % on total sales — does higher discount always mean higher sales?
SELECT 
    Discount, ROUND(SUM(Total_Sales), 2) AS Total_Revenue
FROM
    sales_data
GROUP BY Discount
ORDER BY SUM(Total_Sales) DESC;

-- Which month performed best in terms of total sales and profitability
SELECT 
    MONTHNAME(Date) AS Month_Name,
    ROUND(SUM(Total_Sales), 2) AS Total_Revenue
FROM
    sales_data
GROUP BY MONTHNAME(Date)
ORDER BY SUM(Total_Sales) DESC
LIMIT 1;

-- Are there any stock-out or overstock issues visible from the inventory data?
SELECT 
    MONTHNAME(Date) AS Month,
    Region,
    Product_Name,
    Opening_Stock,
    Units_Sold,
    Units_Received,
    Closing_Stock,
    CASE 
        WHEN Units_Sold > Units_Received THEN 'Can_Be_Out_Of_Stock'
        WHEN Units_Sold < Units_Received THEN 'OverStock'
        ELSE 'No_Overstock_&_No_UnderStock'
    END AS Stock_Status
FROM inventory_data
ORDER BY Month, Region;

-- What’s the ROI of each marketing campaign (Sales vs Ad Spend)?
SELECT 
    Campaign_Name,
    Ad_Spend,
    Sales_Attributed / Leads_Generated * 100 AS Success_Percent
FROM
(SELECT 
    Campaign_Name,
    SUM(Ad_Spend) AS Ad_Spend,
    SUM(Leads_Generated) AS Leads_Generated,
    SUM(Sales_Attributed) AS Sales_Attributed
  
FROM
    marketing_spend
GROUP BY Campaign_Name)t 
ORDER BY Sales_Attributed/Leads_Generated *100 DESC;

-- Which region or category needs more marketing focus to increase revenue?
SELECT 
    Region, Product_Category, ROUND(SUM(Total_Sales), 1) AS Total_Revenue
FROM
    sales_data
GROUP BY Region, Product_Category
ORDER BY ROUND(SUM(Total_Sales), 1), Region , Product_Category;




               
