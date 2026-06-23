
"""
Data Cleaning Script

Purpose:
- Load raw retail transaction data
- Handle missing values
- Remove duplicates
- Standardize data types
- Generate cleaned dataset for cohort analysis
"""
import pandas as pd
# Load dataset
# Load the raw dataset
df = pd.read_csv("data/data.csv", encoding="latin1")

print("Shape:")
print(df.shape)

print("\nInfo:")
print(df.info())
# Handle missing CustomerID values
print("\nMissing Values:")
print(df.isnull().sum())

print("Rows Before:", df.shape[0])

df = df.dropna(subset=["CustomerID"])

print("Rows After:", df.shape[0])

duplicates = df.duplicated().sum()

print("Number of Duplicate Rows:", duplicates)

duplicate_rows = df[df.duplicated()]

print(duplicate_rows.head(10))

rows_before = df.shape[0]

df.drop_duplicates(inplace=True)

rows_after = df.shape[0]
# Remove duplicate transactions
print("Rows Before:", rows_before)
print("Rows After:", rows_after)
print("Duplicates Removed:", rows_before - rows_after)

cancelled_orders = df[
    df["InvoiceNo"].astype(str).str.startswith("C")
]

print("Cancelled Orders:", cancelled_orders.shape[0])

print(cancelled_orders.head())

rows_before = df.shape[0]

# Convert InvoiceDate to datetime format
df = df[
    ~df["InvoiceNo"].astype(str).str.startswith("C")
]

rows_after = df.shape[0]

print("Rows Before:", rows_before)
print("Rows After:", rows_after)
print("Cancelled Orders Removed:", rows_before - rows_after)
print(df["Quantity"].describe())

print(df["UnitPrice"].describe())

print("\nPrices <= 0:")
print((df["UnitPrice"] <= 0).sum())

rows_before = df.shape[0]

df = df[df["UnitPrice"] > 0]

rows_after = df.shape[0]

print("Rows Before:", rows_before)
print("Rows After:", rows_after)
print("Rows Removed:", rows_before - rows_after)

df["InvoiceDate"] = pd.to_datetime(df["InvoiceDate"])

print(df["InvoiceDate"].dtype)

df["Revenue"] = df["Quantity"] * df["UnitPrice"]
print(df[["Quantity", "UnitPrice", "Revenue"]].head())

print(df.info())

print("\nFinal Shape:")
print(df.shape)

print("\nColumns:")
print(df.columns)

df["CohortMonth"] = (
    df.groupby("CustomerID")["InvoiceDate"]
      .transform("min")
      .dt.to_period("M")
)

print(df[["CustomerID", "InvoiceDate", "CohortMonth"]].head())

df["CustomerID"] = df["CustomerID"].astype(int)

print(df["CustomerID"].dtype)
# Save cleaned dataset
df.to_csv(
    "cleaned_data/online_retail_cleaned.csv",
    index=False
)

print("File saved successfully!")


print(df.shape)
print(df.columns)
print(df.head())