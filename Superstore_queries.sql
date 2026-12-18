/*TOTAL SALES , PROFIT , AVERAGE DISCOUNT*/
SELECT 
    ROUND(SUM(Sales),2) AS Total_Sales,
    ROUND(SUM(Profit),2) AS Total_Profit,
    ROUND(AVG(Discount),2) AS Avg_Discount
FROM cleaned_data;


/*TOP 5 PROFITTABLE PRODUCTS*/
SELECT TOP 5 Product_Name, SUM(Profit) AS Total_Profit
FROM cleaned_data
GROUP BY Product_Name
ORDER BY Total_Profit DESC

/*SALES BY REGION*/
SELECT Region, SUM(Sales) AS Total_Sales
FROM cleaned_data
GROUP BY Region
ORDER BY Total_Sales DESC;

/*TOP 10 CUSTOMERS BY SALES*/
SELECT TOP 10
    [Customer_Name],
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM cleaned_data
GROUP BY [Customer_Name]
ORDER BY Total_Sales DESC;

/*TOTAL ORDERS*/
SELECT COUNT(*) AS Total_Orders
FROM cleaned_data;