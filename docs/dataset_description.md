# Dataset Description

This document provides an overview of the dataset used in the Cohort Analysis project, including dataset structure, key attributes, and data cleaning activities performed before analysis.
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

## Data Cleaning and Preprocessing

The following cleaning steps were performed:

- Removed duplicate rows.
- Removed records with missing CustomerID values.
- Converted `InvoiceDate` to datetime format for time-based analysis.
- Removed cancelled orders from the dataset.
- Removed invalid prices and quantities.

## Purpose of Data Cleaning

The data cleaning process ensured that the dataset was accurate, consistent, and suitable for SQL analysis and dashboard development. Removing invalid and incomplete records improved the reliability of retention analysis, customer segmentation, and KPI calculations.

## Tools Used

- Python
- Pandas
- NumPy