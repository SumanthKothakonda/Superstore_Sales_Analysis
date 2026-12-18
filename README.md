# Superstore Sales Analysis

An end-to-end Superstore sales analysis project combining Python-based data inspection and preparation, SQL business queries, and a Power BI report.

## Project files

```text
superstore-sales-analysis/
├── python
|   └── Superstore_Data_Cleaning.ipynb
├── powerbi/
│   └── Superstore_Sales_Report.pbix
├── sql/
│   └── Superstore_queries.sql
├── Superstore_Dataset_Raw
├── Superstore_Dataset_Cleaned
├── README.md
└── requirements.txt
```

## Project workflow

1. **Python / Jupyter:** Load the Sample - Superstore dataset, inspect its dimensions and missing values, check duplicate rows, convert `Order Date` to datetime, and calculate `Profit Margin (%)`.
2. **SQL Server:** Run queries against a table named `cleaned_data` to calculate sales/profit/discount metrics, identify profitable products, summarize sales by region, rank customers by sales, and count orders.
3. **Power BI:** Open the `.pbix` report in Power BI Desktop to explore the report.

## Dataset

The original notebook contains 9,994 rows and 21 columns in its saved output. The CSV itself was not among the uploaded project files, so it is **not included** in this repository package.

Download the Sample - Superstore CSV dataset from its original provider or approved course/source and save it as:

`data/Sample - Superstore.csv`

See [`data/README.md`](data/README.md) for details. The notebook uses a repository-relative path and will report a clear error if the CSV is missing.

## Run the Python notebook

1. Install Python 3.9+.
2. Create and activate a virtual environment (recommended).
3. Install dependencies:

   ```bash
   pip install -r requirements.txt
   ```
4. Place `Sample - Superstore.csv` in the `data/` folder.
5. Start Jupyter:

   ```bash
   jupyter notebook
   ```

6. Open `notebooks/Superstore_Data_Cleaning.ipynb` and run the cells from top to bottom.

## Run the SQL queries

The SQL file uses **Microsoft SQL Server syntax** (`TOP`, square-bracket identifiers). It expects a table called `cleaned_data` with columns including `Sales`, `Profit`, `Discount`, `Product_Name`, `Region`, and `Customer_Name`.

Load the prepared dataset into SQL Server and name the table `cleaned_data` before executing the queries. Adjust column names if your imported table uses different names.

Queries included:
- Total sales, total profit, and average discount
- Top 5 profitable products
- Sales by region
- Top 10 customers by sales and profit
- Total row/order count (`COUNT(*)`)

## Power BI report

Open `powerbi/Superstore_Sales_Report.pbix` using Power BI Desktop. If the report prompts for a data source, reconnect it to your local dataset and refresh. The report file is included; the source CSV is not.

## Current notebook scope and notes

The uploaded notebook currently demonstrates initial inspection and a few transformations. In particular, `df.drop_duplicates()` is called without assigning the result back to `df`, so it displays the de-duplicated result but does not update the working dataframe. The notebook also calculates profit margin as `(Profit / Sales) * 100`; rows with zero sales, if present, would need handling before interpreting that metric.

The SQL `COUNT(*)` query counts rows in `cleaned_data`; it counts distinct orders only if the table has one row per order. The uploaded SQL comment says “TOTAL ORDERS,” but the query does not use `COUNT(DISTINCT [Order_ID])`.

## Tools

- Python, Pandas, Matplotlib, Seaborn
- Jupyter Notebook
- Microsoft SQL Server (T-SQL)
- Microsoft Power BI Desktop

## Suggested GitHub repository description

Superstore sales analysis using Python for data inspection and preparation, SQL Server for business queries, and Power BI for reporting.

## Suggested topics

`python` `sql` `power-bi` `data-analysis` `pandas` `jupyter-notebook` `sales-analysis` `superstore`
