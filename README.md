# Sales & Customer Analytics Using SQL

## Project overview
This project uses MySQL to explore retail sales, customer purchasing behaviour and product performance. It converts transactional data into business metrics and reusable customer and product reports.

## Problem statement
A business needs to understand how sales change over time, which products and customers contribute most to revenue, and how customers can be segmented by spending and purchase history.

## Tools and skills
MySQL 8.0+, MySQL Workbench, SQL joins, aggregations, CTEs, subqueries, window functions, date functions and views.

## Dataset
| File | Rows | Description |
|---|---:|---|
| dim_customers.csv | 18,484 | Customer demographics |
| dim_products.csv | 295 | Product attributes and costs |
| fact_sales.csv | 60,398 | Sales order lines |

The sales fact table joins to customer and product dimensions through customer_key and product_key respectively. One order may contain multiple lines.

Dataset source and redistribution permission were not supplied. Confirm both before publishing the CSVs publicly; customer records contain names and birth dates. If permission is unclear, keep the repository private or exclude the datasets.

## Project structure
```text
sales-customer-analytics-sql/
├── datasets/
│   ├── dim_customers.csv
│   ├── dim_products.csv
│   └── fact_sales.csv
├── sql/
│   ├── 00_database_setup.sql
│   ├── 01_exploratory_data_analysis.sql
│   ├── 02_advanced_analysis.sql
│   ├── 03_performance_analysis.sql
│   ├── 04_part_to_whole_analysis.sql
│   ├── 05_data_segmentation.sql
│   ├── 06_customer_report.sql
│   └── 07_product_report.sql
├── .gitignore
└── README.md
```

## Analysis modules
| Script | Purpose |
|---|---|
| 00 | Create tables and import data |
| 01 | Explore data, business KPIs and rankings |
| 02 | Sales trends, running totals and moving averages |
| 03 | Annual product performance and prior observed year comparison |
| 04 | Category revenue contribution and category order shares |
| 05 | Product cost and customer spending segmentation |
| 06 | Customer report view with age, recency and spending metrics |
| 07 | Product report view with revenue, orders and unique customers |

## Dataset-level results
These totals were calculated directly from the supplied CSV files, including records with missing order dates.

| Metric | Value |
|---|---:|
| Total sales (source units) | 29,356,250.00 |
| Distinct orders | 27,659 |
| Quantity sold | 60,423 |

## How to run
1. Install MySQL Server 8.0+ and MySQL Workbench.
2. Extract or clone the repository.
3. Open `sql/00_database_setup.sql`. Run the database and table creation statements.
4. Run `show variables like 'secure_file_priv';` and copy the three CSVs to the returned directory. Update the import paths in the script. The supplied CSVs use Windows CRLF line endings. If the server disables file imports, configure an allowed directory or use a CSV importer with blank dates mapped to SQL NULL.
5. Run the import statements once on empty tables and verify the expected row counts. Do not repeat imports into populated tables.
6. Execute scripts 01 through 07 in order.
7. Query `gold_customer_report` and `gold_product_report` to explore the reporting views.

## Business applications
- Identify leading products and sales categories.
- Understand historical sales trends and seasonal patterns.
- Segment customers for targeted retention and marketing.
- Support product and customer performance reporting.

## Notes
Recency and age use the current date, so they change over time. The performance script compares the previous available annual observation, which may not be the immediately preceding calendar year. Category order shares use the sum of category-level order counts because orders may span multiple categories. The moving average uses three observed monthly rows. SQL scripts were reviewed but not executed against a live MySQL server.

## Author
Prajyot Gharat
