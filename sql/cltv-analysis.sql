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

--CLTV calculation
with customer_summary AS (
select
customerID, 
count(distinct invoiceNo) as orders, 
sum(revenue) as revenue
from online_retail_cleaned 
group by CustomerID 
)
select 
customerID, 
Revenue,
Orders,
Revenue * 1.0 / Orders as
AvgOrderValue
from customer_summary 
