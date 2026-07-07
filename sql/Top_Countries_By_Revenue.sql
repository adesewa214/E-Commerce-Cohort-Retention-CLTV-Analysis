SELECT TOP 10
    Country,
    ROUND(SUM(Revenue),2) AS Total_Revenue
FROM dbo.online_retail_cleaned
GROUP BY Country
ORDER BY Total_Revenue DESC