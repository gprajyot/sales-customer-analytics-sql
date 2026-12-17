# Sales & Customer Analytics Using SQL

![MySQL](https://img.shields.io/badge/MySQL-8.0%2B-4479A1?logo=mysql&logoColor=white) ![SQL](https://img.shields.io/badge/SQL-Data%20Analytics-555555) ![Data Model](https://img.shields.io/badge/Data%20Model-Star%20Schema-555555)

## Project Overview

An end-to-end SQL analytics project that explores historical retail sales, customer purchasing behaviour and product performance. The project uses MySQL to transform transactional data into meaningful business metrics, identify revenue drivers and build reusable customer and product reporting views.

## Problem Statement

Retail businesses collect large volumes of transactional data, but raw sales records alone do not explain which products drive revenue, how sales evolve over time or which customers are most valuable. This project addresses these questions through exploratory analysis, trend analysis, segmentation and KPI reporting.

## Business Objectives

- Measure overall sales, order volume and customer activity.
- Identify top-performing products and revenue-generating categories.
- Analyse monthly and annual sales trends and product performance.
- Segment customers based on spending and purchase history.
- Build reusable SQL views for customer and product reporting.

## Tools & Technical Skills

| Area | Technologies and concepts |
|---|---|
| Database | MySQL 8.0+, MySQL Workbench |
| Data modelling | Fact and dimension tables, star schema |
| SQL fundamentals | Joins, filtering, grouping, aggregations, subqueries |
| Advanced SQL | CTEs, window functions, running totals, moving averages, `lag()` |
| Business analytics | KPI reporting, trend analysis, revenue contribution, segmentation |
| Reporting | SQL views, date functions, conditional logic |

## Dataset

| File | Records | Description |
|---|---:|---|
| `dim_customers.csv` | 18,484 | Customer demographics and identifiers |
| `dim_products.csv` | 295 | Product attributes, categories and costs |
| `fact_sales.csv` | 60,398 | Sales order lines, dates, quantities and amounts |

Recorded order dates range from December 2010 to January 2014. There are 19 sales lines with missing order dates.

## Data Model

The project uses a logical star schema with one sales fact table and two dimension tables. Each sales row represents an order line, rather than an entire order.

```mermaid
erDiagram
    gold_dim_customers ||--o{ gold_fact_sales : customer_key
    gold_dim_products ||--o{ gold_fact_sales : product_key
    gold_dim_customers {
        int customer_key PK
        varchar country
        varchar gender
        date birthdate
    }
    gold_dim_products {
        int product_key PK
        varchar product_name
        varchar category
        decimal cost
    }
    gold_fact_sales {
        varchar order_number
        int customer_key FK
        int product_key FK
        date order_date
        decimal sales_amount
        int quantity
    }
```

The diagram represents logical relationships; the setup script does not enforce foreign key constraints.

## Key Business Metrics

| Metric | Value |
|---|---:|
| Total sales | 29,356,250 |
| Unique customers | 18,484 |
| Distinct orders | 27,659 |
| Products in catalogue | 295 |
| Units sold | 60,423 |
| Average order value | 1,061.36 |

Sales amounts are shown in source units because the dataset currency has not been independently confirmed. These metrics were calculated directly from the CSV files, including sales with missing order dates.

### Revenue by Category

| Category | Sales | Revenue share |
|---|---:|---:|
| Bikes | 28,316,272 | 96.46% |
| Accessories | 700,262 | 2.39% |
| Clothing | 339,716 | 1.16% |

Percentages are rounded independently.

### Key Findings & Business Implications

- Bikes account for approximately 96.5% of total sales, indicating a high concentration of revenue in one category. The business could monitor this dependency and investigate cross-selling opportunities.
- Accessories and clothing contribute a relatively small share of revenue, making them candidates for further basket and product-level analysis.
- The customer segmentation and reporting views provide a foundation for identifying high-value customers and designing targeted retention campaigns.
- Missing order dates should be considered when interpreting time-based trends; overall sales totals include those records.

## Analysis Workflow

| Module | Description |
|---|---|
| Database setup | Create the database, tables and import CSV files |
| Exploratory data analysis | Explore dimensions, date ranges, business measures and rankings |
| Advanced analysis | Analyse sales trends, cumulative totals and three-observation moving averages |
| Performance analysis | Compare annual product sales against historical averages and previous observed years |
| Part-to-whole analysis | Measure category revenue contribution and category order shares |
| Data segmentation | Group products by cost and customers by spending and lifespan |
| Customer report | Build a reusable view of customer behaviour and spending KPIs |
| Product report | Build a reusable view of product performance and sales KPIs |

## Customer Segmentation

| Segment | Criteria |
|---|---|
| VIP | At least 12 months of purchase history and spending above 5,000 |
| Regular | At least 12 months of purchase history and spending of 5,000 or less |
| New | Less than 12 months of purchase history (the SQL also defaults unclassified lifespans to this group) |

## Reporting Views

### Customer Report — `gold_customer_report`

Includes customer age groups, customer segments, total orders, sales, quantity, distinct products, purchase lifespan, recency, average order value and average monthly spending.

### Product Report — `gold_product_report`

Includes product categories, performance segments, total sales, orders, unique customers, quantities, average selling price, recency and average monthly revenue.

## Project Structure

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

## How to Run the Project

**1. Clone the repository** (requires repository access).

```bash
git clone https://github.com/gprajyot/sales-customer-analytics-sql.git
cd sales-customer-analytics-sql
```

**2. Set up MySQL.** Install MySQL Server 8.0 or later and MySQL Workbench. Open `sql/00_database_setup.sql` and execute the database and table creation statements.

**3. Import the datasets.** Check the permitted import directory:

```sql
show variables like 'secure_file_priv';
```

Copy the CSV files into that directory and update the paths in the setup script. Run the imports only on empty tables. The supplied files use CRLF line endings. If server-side imports are disabled, configure an allowed directory or use a CSV importer that maps blank dates to SQL NULL.

**4. Validate the data.**

```sql
use dataanalytics;
select count(*) from gold_dim_customers;
select count(*) from gold_dim_products;
select count(*) from gold_fact_sales;
```

Expected counts: 18,484, 295 and 60,398 respectively.

**5. Run the analysis.** Execute scripts `01` through `07` in order.

**6. Explore the reporting views.**

```sql
select * from gold_customer_report limit 10;
select * from gold_product_report limit 10;
```

## Limitations & Data Usage

- Age and recency depend on the current date and therefore change over time.
- Annual comparisons use the previous available observation, which may not be the immediately preceding calendar year.
- Moving averages use three observed monthly rows, not necessarily three consecutive calendar months.
- Category order shares use the sum of category-level distinct order counts; an order can contain multiple categories.
- The SQL scripts have been reviewed but not independently executed on a live MySQL server.
- Dataset provenance and redistribution rights have not been confirmed. Customer records contain names and birth dates. Keep the repository private or exclude the CSV files until permission is verified.

## Future Enhancements

- Build an interactive Power BI dashboard using the SQL reporting views.
- Add repeat-purchase and cohort retention analysis.
- Introduce automated data quality checks.

## Author

**Prajyot Gharat** — Aspiring Data Analyst

[GitHub Profile](https://github.com/gprajyot)
