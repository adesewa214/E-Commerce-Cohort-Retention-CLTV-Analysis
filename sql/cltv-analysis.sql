select top 10 * from dbo.online_retail_cleaned

--purchase frequency
select 
count(distinct InvoiceNo) * 1.0/
count(distinct customerID) as 
PurchaseFrequency
from dbo.online_retail_cleaned

--customer summary query
Select CustomerID, 
count(distinct Invoiceno) as 
Totalorders, 
sum(revenue) as Totalrevenue
from dbo.online_retail_cleaned
group by CustomerID