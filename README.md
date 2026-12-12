# mobile-sales-performance-analysis
An end-to-end data analytics project using Python, MySQL, and Power BI to analyze mobile sales performance, identify business trends, and generate actionable insights.

## Project Overview

This project analyzes mobile sales data containing 3,835 transactions. The analysis covers overall sales performance, brand performance, mobile model performance, city-wise sales, monthly trends, customer age groups, payment methods, and day-wise sales.
The project follows an end-to-end analytics workflow, from data cleaning and SQL analysis to interactive dashboard development.

## Business Objectives

- Analyze overall revenue and sales performance.
- Identify top-performing mobile brands and models.
- Understand city-wise sales distribution.
- Track monthly sales and revenue trends.
- Analyze customer age groups.
- Evaluate payment method preferences.
- Identify day-wise sales trends.

## Tools & Technologies

- **Python:** Data cleaning and preprocessing
- **Pandas:** Data manipulation and analysis
- **MySQL:** Database management and SQL analysis
- **SQL:** Aggregations, subqueries, CTEs, and window functions
- **Power BI:** Interactive dashboards and data visualization
- **Power Query:** Data transformation

## Project Workflow

### 1. Data Cleaning & Preparation – Python

- Loaded the raw Excel dataset using Pandas.
- Checked for missing values and duplicate records.
- Prepared date-related columns.
- Created a total sales column.
- Created customer age categories.
- Exported the cleaned dataset for further analysis.

### 2. SQL Analysis – MySQL

Performed 34 business analysis queries across the following areas:

1. Overall Sales Performance
2. Brand Performance Analysis
3. Mobile Model Performance
4. City Performance
5. Monthly Sales Trends
6. Customer Insights
7. Payment Analysis
8. Day-wise Sales Analysis
9. Advanced SQL Analysis

**SQL concepts demonstrated:**
- Aggregate functions
- GROUP BY and ORDER BY
- Subqueries
- Common Table Expressions (CTEs)
- ROW_NUMBER()
- DENSE_RANK()
- LAG()

### 3. Power BI Dashboard

Developed an interactive dashboard to monitor key sales performance indicators and explore business trends.

**Key Performance Indicators:**
- Total Sales: 769.20 Million
- Total Units Sold: 19,150
- Total Transactions: 3,835
- Average Transaction Value: 200,574.96

**Dashboard Analysis:**
- Sales performance by brand
- Monthly sales trends
- Top 10 mobile models by revenue
- City-wise sales performance
- Payment method distribution
- Day-wise sales analysis

### Dashboard Preview

![Mobile Sales Dashboard](dashboard_preview.png)

## Dataset Information

- **Dataset:** Mobile Sales Data
- **Source:** [Kaggle – Mobile Sales Data](https://www.kaggle.com/datasets/sakshidekate/mobile-sales-data)
- **License:** CC0 – Public Domain
- **Records:** 3,835 transactions

The uploaded raw dataset has been prepared for this project, with the customer name column removed.

## Repository Structure

| File | Description |
|---|---|
| `Mobile Sales Raw Data.xlsx` | Prepared raw dataset |
| `mobile_sales_clean.csv` | Cleaned dataset |
| `mobile_sales.ipynb` | Python data cleaning notebook |
| `mobile_sales_analysis.sql` | SQL analysis queries |
| `mobile_sales_analysis_dashboards.pbix` | Power BI dashboard |
| `dashboard_preview.png` | Dashboard preview |

## Key Learnings

- Data cleaning and preprocessing using Python.
- Writing SQL queries to solve business questions.
- Applying CTEs and window functions for advanced analysis.
- Building interactive dashboards in Power BI.
- Translating sales data into meaningful business insights.

---

**Project Type:** End-to-End Data Analytics

**Tools:** Python | Pandas | MySQL | Power BI
