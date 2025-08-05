# AWS Glue + Athena ETL Project (Retail Sales Data)

## 📌 Overview
This project demonstrates an end-to-end ETL pipeline using:
- **AWS Glue** for ETL (Extract → Transform → Load)
- **Amazon S3** as raw & processed storage
- **AWS Glue Data Catalog** for schema & partitions
- **Amazon Athena** for querying processed data
- **Optional: SNS Alerts** for Glue job failures

---

## ⚙️ Architecture
![ETL Architecture](architecture/etl_architecture.png)

---

## 🚀 Steps to Run

### 1️⃣ Upload Raw Data
Upload `sample_sales_data.csv` to:
```
s3://etl-project1-raw/sales_data/
```

### 2️⃣ Create Glue Crawler
- Database: `reatil_db`
- Table: `sales_data`

### 3️⃣ Run Glue ETL Job
Script: `glue_scripts/retail_sales_etl.py`
- Reads raw CSV
- Cleans columns
- Formats `order_date` for partitioning
- Writes processed data to:
```
s3://etl-project1-processed/
```

### 4️⃣ Query in Athena
- Database: `reatil_db`
- Table: `sales_data_processed`
- Use queries from `athena_queries/sales_analysis.sql`

---

## 📊 Sample Athena Queries
```sql
-- Total sales per year
SELECT year(order_date) AS year, SUM(sales_amount) AS total_sales
FROM reatil_db.sales_data_processed
GROUP BY year(order_date);

-- Top 10 products by sales
SELECT product, SUM(sales_amount) AS total_sales
FROM reatil_db.sales_data_processed
GROUP BY product
ORDER BY total_sales DESC
LIMIT 10;
```

---

## 🛠 Tools & Services
- **AWS Glue**
- **Amazon S3**
- **AWS Glue Data Catalog**
- **Amazon Athena**
- **Python (PySpark)**
