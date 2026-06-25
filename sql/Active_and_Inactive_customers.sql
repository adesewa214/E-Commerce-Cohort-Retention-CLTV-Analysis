--active and inactive customers
with customer_last_purchase as (
select 
CustomerID,
Max(Invoicedate) as LastPUrchaseDate
from dbo.online_retail_cleaned 
group by CustomerID
)
select 
CustomerID,
LastPurchaseDate,
case
when LastPurchaseDate >=
dateadd(month, -6, (select MAX(invoicedate)
from dbo.online_retail_cleaned))
Then 'Active'
Else 'Inactive' 
End as CustomerStatus
from customer_last_purchase
