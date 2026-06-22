select top 10 * from dbo.online_retail_cleaned

--purchase frequency
select 
count(distinct InvoiceNo) * 1.0/
count(distinct customerID) as 
PurchaseFrequency
from dbo.online_retail_cleaned
