# E-Commerce Customer Retention & Customer Lifetime Value Analysis

## Project Overview

This project analyzes e-commerce transaction data to understand
customer purchasing behaviour, customer retention, churn, and
Customer Lifetime Value (CLTV).

Using SQL and Power BI, the project transforms transactional
data into business insights through data preparation, customer
analysis, cohort analysis, and interactive dashboard development.

The objective is to help an e-commerce business understand
how customers purchase, how their behaviour changes over time,
which customers contribute the most revenue, and where customer
retention strategies may need improvement.

## Business Problem

Generating sales is only one part of running a successful
e-commerce business. Understanding whether customers return
to make additional purchases is equally important.

A business may generate substantial revenue while experiencing
poor customer retention. Without examining customer purchasing
patterns, it can be difficult to determine whether revenue
growth comes from repeat customers or continued acquisition
of new customers.

This project investigates customer purchasing behaviour,
revenue contribution, repeat purchasing, and retention trends
to support more informed business decisions.

## Project Objectives

The project aims to:

- Analyse overall sales performance and order activity.
- Understand customer purchasing behaviour.
- Identify the countries contributing the most revenue.
- Identify high-value customers based on revenue contribution.
- Examine customer retention across monthly cohorts.
- Analyse changes in customer activity over time.
- Calculate and evaluate customer-related performance metrics.
- Identify potential opportunities to improve customer retention
  and long-term customer value.
- Present the findings through an interactive Power BI dashboard.

## Dataset Overview

The analysis uses the Online Retail transactional dataset,
which contains 541,909 records and eight columns.

The dataset represents transactions from a UK-based online
retailer selling gifts and household products.

### Dataset Fields

| Column | Description |
|---|---|
| InvoiceNo | Transaction or invoice identifier |
| StockCode | Product identifier |
| Description | Product description |
| Quantity | Number of units purchased |
| InvoiceDate | Date and time of the transaction |
| UnitPrice | Price per unit |
| CustomerID | Customer identifier |
| Country | Country associated with the transaction |

The dataset supports the analysis of sales, customer activity,
repeat purchases, and purchasing patterns over time.

## Tools and Technologies

### SQL

SQL was used to prepare analytical datasets and perform
customer and transaction-level analysis.

The project includes cohort-related SQL scripts that use
joins, aggregations, date functions, conditional expressions,
and distinct counts.

### Power BI

Power BI was used to develop an interactive dashboard for
exploring revenue, orders, customer activity, cohort retention,
and customer lifetime value.

### Power Query

Power Query was used in the data preparation workflow where
applicable to the project.

## Data Preparation

Preparing the transactional data was an important step in
making the analysis more reliable.

The preparation process addressed data-quality considerations
such as:

- Missing values.
- Duplicate records.
- Inconsistent country names and formatting.
- Date and data-type consistency.
- Appropriate treatment of transaction quantities and prices.

The objective was to create a more consistent dataset suitable
for customer-level and transaction-level analysis.

## Analytical Methodology

### 1. Customer and Revenue Analysis

Transactions were analysed to understand overall sales
performance, order activity, and customer contribution.

The analysis examined revenue by country and identified
customers contributing the highest revenue.

### 2. Cohort Assignment

Customers were grouped into monthly cohorts according to
their first recorded purchase.

Each cohort represents customers who began purchasing
during the same calendar month.

This approach makes it possible to compare purchasing
behaviour across different customer acquisition periods.

### 3. Cohort Retention Analysis

Customer activity was examined across the months following
the cohort's initial purchase.

A cohort retention matrix was developed to show customer
activity by cohort month and subsequent activity month.

The purpose is to understand how customer activity changes
over time and identify potential retention patterns.

### 4. Customer Lifetime Value Analysis

Customer Lifetime Value (CLTV) was examined to understand
the monetary contribution associated with customer purchasing
behaviour.

The dashboard presents an average CLTV metric alongside
other customer performance indicators.

The interpretation of this metric depends on the calculation
and observation period used in the project.

### 5. Dashboard Development

The analytical results were presented through a Power BI
dashboard containing four principal analytical pages.

## Key Performance Indicators

The executive overview includes the following metrics:

| Metric | Purpose |
|---|---|
| Total Orders | Measures transaction activity |
| Total Revenue | Measures revenue generated |
| Total Customers | Indicates the number of customers represented |
| Retention Rate | Evaluates customer return behaviour |
| Churn Rate | Represents the complementary churn metric, subject to its definition |
| Average CLTV | Summarises the customer lifetime value metric |
| Average Order Value | Measures average revenue per order |
| Purchase Frequency | Indicates purchasing frequency |

The dashboard displays the following headline values:

- Total Orders: 18,532
- Total Revenue: $8.89 million
- Total Customers: 4,338
- Retention Rate: 8%
- Churn Rate: 92%
- Average CLTV: $417.65
- Average Order Value: $479.56
- Purchase Frequency: 4.27

These values are reproduced from the dashboard. Their
interpretation depends on the definitions, filters, and
calculation logic used in the reporting model.

## Dashboard Overview

### 1. Executive Overview

The executive overview provides a high-level summary of
business performance.

It presents headline performance indicators and a monthly
revenue trend.

Business questions addressed:

- How much revenue was generated?
- How many orders and customers were recorded?
- How does revenue change over time?
- What do the customer performance metrics indicate?

### 2. Customer Insights

The customer insights page examines revenue contribution
by country and customer.

It includes:

- Total revenue by country.
- Top countries by revenue.
- Top customers by revenue.

The dashboard indicates that the United Kingdom contributes
the largest share of recorded revenue, at approximately
$7.3 million.

The page also identifies customers with high revenue
contributions, helping the business understand where sales
value is concentrated.

### 3. Cohort Retention Matrix

The cohort retention matrix compares customer activity
across monthly cohorts and subsequent months.

Rows represent customer acquisition cohorts, while columns
represent the number of months since cohort entry.

The matrix helps investigate:

- Changes in customer activity after acquisition.
- Differences between acquisition cohorts.
- Periods in which customer activity declines.
- Potential opportunities for customer re-engagement.

Retention percentages should be interpreted alongside
the underlying calculation logic and cohort sizes.

### 4. Cohort Analysis

The cohort analysis page combines four perspectives:

- Total revenue by cohort month.
- Total orders by cohort month.
- Active customers by cohort month.
- Retention rate by month number.

The displayed charts show that January 2011 has the highest
revenue and order totals among the cohorts shown.

This makes January 2011 an important cohort to investigate
further, although its higher totals do not, by themselves,
prove that its customers have the highest retention rate
or lifetime value per customer.

## Key Findings

The dashboard highlights several areas for further
business investigation.

### Revenue Concentration

The United Kingdom contributes the largest share of revenue
in the country-level analysis.

This indicates that the business's recorded sales are
concentrated in that market.

### High-Value Customers

The customer revenue chart shows that a relatively small
group of customers contributes substantial revenue.

Understanding these customers' purchasing patterns may
help the business investigate repeat purchasing and
customer value.

### Differences Across Cohorts

Revenue, order volume, and active customer counts vary
between acquisition cohorts.

These differences may reflect cohort size, purchasing
frequency, order value, and the amount of time each cohort
has been observed.

### Customer Retention

The retention visuals are intended to show how customer
activity changes after the initial purchase.

The retention calculations should be validated before
drawing definitive conclusions about the percentage of
customers retained in each subsequent month.

## Business Recommendations

Based on the analytical questions explored in the project,
the following actions are recommended for further
investigation.

### 1. Improve Early Customer Engagement

Investigate customer behaviour following the first purchase.

Consider testing follow-up communications, relevant product
recommendations, and loyalty incentives to encourage repeat
purchases.

### 2. Investigate High-Value Customer Behaviour

Study the purchasing patterns of customers contributing
the highest revenue.

Determine whether their value is associated with frequent
orders, larger purchases, or a combination of both.

### 3. Investigate Revenue Concentration

Examine the factors behind the United Kingdom's contribution
to revenue.

Use additional operational and marketing data to assess
whether successful practices can be applied to other markets.

### 4. Monitor Cohort Performance

Track cohort-level retention, repeat purchasing, order
frequency, and revenue over time.

This can help the business assess whether customer engagement
initiatives lead to measurable improvements.

### 5. Validate Customer Metrics

Confirm the calculation logic for retention, churn,
customer lifetime value, and purchase frequency before
using the figures for operational or financial decisions.

## Project Structure

The repository contains the project's analytical resources,
including the following directories:

- `Dashboard/` — Power BI dashboard files and related assets.
- `Insights/` — analytical findings and supporting outputs.
- `cleaned_data/` — cleaned datasets.
- `data/raw/` — source data resources.
- `dataset/` — dataset resources.
- `output/` — analytical outputs.
- `scripts/` — analysis scripts.
- `sql/` — SQL queries and analytical scripts.

The repository also includes:

- `README.md` — project documentation.
- `SQL_Analytics_Summary.txt` — SQL analysis summary.
- `cleaning_summary.txt` — data-cleaning summary.

## Limitations

The findings should be interpreted within the scope of the
available transactional data.

- Historical purchasing behaviour does not guarantee future
  customer behaviour.
- Transaction records alone cannot explain why a customer
  stopped purchasing.
- Revenue concentration does not establish profitability
  because product costs and other expenses may be unavailable.
- Cohorts with different observation periods may not be
  directly comparable over the same time horizon.
- Retention and churn conclusions depend on the definitions
  and calculations used.
- Customer lifetime value estimates depend on the project's
  methodology and observation period.
- Additional marketing, customer satisfaction, and operational
  data would help explain the drivers of retention.

## Conclusion

This project demonstrates how SQL-based analysis and
Power BI reporting can be used to examine e-commerce
purchasing behaviour, revenue contribution, customer
activity, and cohort retention.

By combining business metrics with cohort-level analysis,
the dashboard provides a foundation for investigating
customer retention opportunities and improving the
understanding of customer value.

The project also highlights the importance of validating
analytical definitions and calculations before using
dashboard metrics to guide business decisions.

## Author

**Adesewa Adeleke**

Data Analytics | SQL | Power BI | Business Intelligence

GitHub: https://github.com/adesewa214

LinkedIn: https://www.linkedin.com/in/adesewa-adeleke-506a75389/

## Contributors

This project was developed collaboratively.

- Adesewa Adeleke
- Pooja Kumari
- Arulmozhi Sundaramoothi
- Thurkapally Bharath Kumar
