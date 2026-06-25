--top 100 customers and their total orders. 
select top 100 CustomerID, 
count(distinct InvoiceNo) as Totalorders, 
round(sum(revenue), 1) as TotalRevenue
from dbo.online_retail_cleaned
group by CustomerID
order by TotalRevenue Desc