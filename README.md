# SQL Data Warehouse & Analytics Project

An end-to-end data engineering and analytics project built with **SQL Server**, implementing the **Medallion Architecture** (Bronze, Silver, Gold) to consolidate raw CRM and ERP data into a star schema for exploratory data analysis and business reporting.

---

## 🏗️ Data Architecture

The pipeline follows a three-layer Medallion design:

1. **Bronze Layer (Raw Ingestion):** Stores raw CSV data from the source systems (`source_crm` and `source_erp`) as-is, using full `TRUNCATE` and `BULK INSERT` loads via stored procedures.
2. **Silver Layer (Cleansed & Standardized):** Applies data quality fixes—deduplicating records, trimming whitespace, normalizing codes (e.g., gender, marital status), fixing invalid/overlapping dates, and aligning CRM/ERP join keys.
3. **Gold Layer (Business-Ready Star Schema):** Exposes virtual views (`dim_customers`, `dim_products`, `fact_sales`) modeled for analytics, along with consolidated reporting views (`report_customers`, `report_products`).

---

## 📂 Project Structure

```text
project/
│
├── datasets/                   # Raw source data (CSV files)
│   ├── source_crm/             # CRM system extracts
│   └── source_erp/             # ERP system extracts
│
├── scripts/
│   ├── init_database.sql                # Creates database and bronze/silver/gold schemas
│   ├── bronze/                 # DDL & load stored procedures for raw layer
│   ├── silver/                 # DDL & transformation procedures for cleaned layer
│   ├── gold/                   # Star schema views (dimensions & facts)
│   └── data_analytics/         # EDA, time-series, segmentation & reporting queries
│
└── tests/
    ├── silver/                 # Data quality & cleansing validation checks
    └── gold/                   # Star schema integrity & key lookup checks
```

---

## 🛠️ Tech Stack

* **Database:** Microsoft SQL Server Express
* **IDE:** SQL Server Management Studio (SSMS)
* **Source Data:** CRM & ERP CSV datasets
* **Version Control:** Git & GitHub

---

## 🚀 How to Run This Project

1. **Initialize the Database & Schemas**
   Run `scripts/init.sql` in SSMS to create the data warehouse database along with the `bronze`, `silver`, and `gold` schemas.

2. **Load the Bronze Layer**
   * Update the file paths in the `BULK INSERT` statements inside `scripts/bronze/` to match the local path of your `datasets/` folder.
   * Execute the DDL script, then run the `bronze.load_bronze` stored procedure.

3. **Build & Populate the Silver Layer**
   * Execute the DDL and transformation scripts in `scripts/silver/`.
   * Run the `silver.load_silver` stored procedure.
   * *(Optional)* Run the scripts in `tests/silver/` to verify data quality.

4. **Create the Gold Layer**
   * Execute the view creation scripts in `scripts/gold/` to build `dim_customers`, `dim_products`, and `fact_sales`.
   * *(Optional)* Run the scripts in `tests/gold/` to validate joins and surrogate keys.

5. **Run Analytics & Reporting**
   Explore the scripts in `scripts/data_analytics/` for EDA, trend analysis, customer/product segmentation, and reporting views.

---

## 📊 Analytics & Reporting Highlights

The `scripts/data_analytics/` folder covers:

* **Exploratory Data Analysis (EDA):** Database/metadata profiling, cardinality checks, date boundary analysis, core KPI summaries, and top/bottom magnitude rankings.
* **Advanced Analytics:**
  * **Change Over Time:** Monthly and yearly revenue/volume trends.
  * **Cumulative Analysis:** Running totals and moving averages using window functions.
  * **Performance Analysis:** Period-over-period comparisons (`LAG()`) and benchmarking against averages.
  * **Part-to-Whole Analysis:** Category revenue contribution percentages.
  * **Data Segmentation:** Cost tiers for products and customer cohorts (`VIP`, `Regular`, `New`).
* **Consolidated Reporting Views:**
  * `gold.report_customers` — Age groups, recency, average order value (AOV), and average monthly spend.
  * `gold.report_products` — Performance tiers, recency, average order revenue, and monthly revenue.

---
