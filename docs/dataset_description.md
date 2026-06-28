# Dataset Description

This project uses an online retail transaction dataset.

Columns:
- InvoiceNo
- StockCode
- Description
- Quantity
- InvoiceDate
- UnitPrice
- CustomerID
- Country

# Data Cleaning

The following cleaning steps were performed:

- Removed duplicate rows.
- Removed missing customer IDs.
- Converted InvoiceDate to datetime format.
- Removed cancelled orders.
- Removed invalid prices and quantities.