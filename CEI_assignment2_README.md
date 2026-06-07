# Sales Data Analysis using SQL

## Objective

The objective of this project is to analyze sales data using SQL queries involving filtering, aggregation, sorting, grouping, and business-related use cases.

---

# Tools Used

* MySQL Workbench
* SQL
* Sample Superstore Dataset

---

# Project Structure

```
SQL/
│
├── dataset/
│   └── sample_superstore.csv
│
├── sql/
│   └── CEI_assignment2_(task1).sql
│
├── outputs/
│   ├── loading dataset 
│   ├── explore dataset
│   ├── group by
│   ├── where filter
│   ├── sorting and limit
│   ├── use cases
│   └── validate dataset
│
└── CEI_assignment2_README.md
```

---

# Task 1 — Load Dataset into SQL Database

Imported the sales dataset into MySQL database successfully.

## Output

![Task 1](result_screenshot/laoding dataset)

### Insight

The dataset was loaded successfully and is ready for analysis.

---

# Task 2 — Explore Table Schema and Sample Data

Used SQL queries to inspect schema and sample records.

```sql
DESC sample_superstore;

SELECT *
FROM sample_superstore
LIMIT 10;
```

## Output

![Task 2](result_screenshot/explore dataset)

### Insight

The dataset contains order, customer, product, region, sales, and profit related information.

---

# Task 3 — Apply WHERE Filters

Applied filtering on:

* Region
* Category
* Sales
* Dates

Example query:

```sql
SELECT *
FROM sample_superstore
WHERE Region = 'West'
AND Sales > 5000;
```

## Output

![Task 3](result_screenshot/where filter)

### Insight

The West region contained several high-value sales orders.

---

# Task 4 — GROUP BY Aggregations

Performed aggregation using:

* SUM()
* AVG()
* COUNT()

Example query:

```sql
SELECT Category,
       SUM(Sales) AS Total_Sales
FROM sample_superstore
GROUP BY Category;
```

## Output

![Task 4](result_screenshot/group by)

### Insight

Technology category generated the highest total sales.

---

# Task 5 — Sorting and Limiting Results

Identified top products using:

* ORDER BY
* LIMIT

Example query:

```sql
SELECT Product_Name,
       Sales
FROM sample_superstore
ORDER BY Sales DESC
LIMIT 10;
```

## Output

![Task 5](result_screenshot/sorting  and limit results)

### Insight

A small number of products contributed significantly higher sales.

---

# Task 6 — Business Use Cases

Performed analysis for:

* Monthly sales trends
* Top customers
* Duplicate records

## Output

![Task 6](result_screenshot/use case)

### Insight

Sales peaked during year-end months, and top customers contributed major revenue share.

---

# Task 7 — Data Validation and Quality Checks

Performed:

* Row count validation
* Duplicate checks
* NULL value checks

Example query:

```sql
SELECT COUNT(*)
FROM sample_superstore;
```

## Output

![Task 7](result_screenshot/validate dataset)

### Insight

The dataset was mostly clean and suitable for business analysis.

---

# Conclusion

This project demonstrates practical SQL skills including:

* Data filtering
* Aggregation
* Sorting
* Grouping
* Data validation
* Business analysis

The analysis helped identify:

* Top-performing categories
* Top customers
* Monthly sales trends
* Data quality issues
