-- Create Cohort Retention Base Table
SELECT
    c.Cohort_Month,

    -- Activity Month (first day of the invoice month)
    DATEFROMPARTS(YEAR(o.InvoiceDate), MONTH(o.InvoiceDate), 1) AS Activity_Month,

    -- Number of months since first purchase
    DATEDIFF(
        MONTH,
        c.Cohort_Month,
        DATEFROMPARTS(YEAR(o.InvoiceDate), MONTH(o.InvoiceDate), 1)
    ) AS Month_Number,

    COUNT(DISTINCT o.CustomerID) AS Active_Customers,
    SUM(o.Revenue) AS Total_Revenue,
    COUNT(DISTINCT o.InvoiceNo) AS Total_Orders

INTO Cohort_Retention_Base

FROM dbo.online_retail_cleaned o
JOIN dbo.CUSTOMER_COHORTS c
    ON o.CustomerID = c.CustomerID

GROUP BY
    c.Cohort_Month,
    DATEFROMPARTS(YEAR(o.InvoiceDate), MONTH(o.InvoiceDate), 1)

ORDER BY
    c.Cohort_Month,
    Activity_Month;
     
    --test 
    SELECT TOP (5) *
    from dbo.online_retail_cleaned