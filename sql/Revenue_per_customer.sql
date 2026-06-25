--revenue per customer(result in one decimal place) 

select
CustomerID, 
Round(sum(Revenue), 1) as TotalRevenue
from dbo.online_retail_cleaned
group by CustomerID
order by TotalRevenue DESC