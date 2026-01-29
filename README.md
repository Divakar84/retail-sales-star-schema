# Retail Sales Star Schema – SQL Data Modeling

This project demonstrates **SQL Data Modeling** by designing and implementing a **Star Schema** using a retail sales dataset.  
The goal is to transform raw transactional data into an analytical data model optimized for reporting and business intelligence.

---

## 📌 Project Objectives

- Build a **Star Schema** from a retail sales dataset
- Separate **fact** and **dimension** tables
- Load data using SQL
- Create indexes for performance
- Run analytical queries
- Generate and export a schema diagram

---

## 🛠 Tools & Technologies

- **Database:** MySQL
- **SQL Client:** MySQL Workbench
- **Diagram Tool:** MySQL Workbench EER Diagram
- **Dataset:** Retail Sales Dataset (CSV)

---

## 📂 Dataset Description

The dataset contains transactional retail sales data including:

- Customer details (gender, age)
- Product category
- Sales quantity
- Price per unit
- Total amount
- Order date

---

## 🗂 Schema Design

### ⭐ Star Schema Structure

#### Fact Table
- `fact_sales`
  - transaction_id
  - customer_key
  - product_key
  - date_key
  - quantity
  - price_per_unit
  - total_amount

#### Dimension Tables
- `dim_customer`
  - customer_key (PK)
  - customer_id
  - gender
  - age

- `dim_product`
  - product_key (PK)
  - product_category

- `dim_date`
  - date_key (PK)
  - order_date
  - year
  - month
  - day

---

## 🔄 ETL Process

1. Load raw data into a **staging table**
2. Insert distinct records into dimension tables
3. Generate surrogate keys
4. Load fact table using foreign key mapping
5. Create indexes on join columns

---

## 📊 Sample Analytical Query

```sql
SELECT p.product_category,
       SUM(f.total_amount) AS total_sales
FROM fact_sales f
JOIN dim_product p
  ON f.product_key = p.product_key
GROUP BY p.product_category;
