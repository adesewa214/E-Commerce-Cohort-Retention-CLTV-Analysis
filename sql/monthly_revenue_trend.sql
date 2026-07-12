-- monthly revenue. 

SELECT
    DATEFROMPARTS(YEAR(InvoiceDate), MONTH(InvoiceDate), 1) AS Revenue_Month,
    SUM(Revenue) AS Total_Revenue
FROM dbo.online_retail_cleaned
WHERE InvoiceDate IS NOT NULL
GROUP BY DATEFROMPARTS(YEAR(InvoiceDate), MONTH(InvoiceDate), 1)
ORDER BY Revenue_Month