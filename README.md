# 🛒 E-Commerce Sales Analytics Dashboard

## 📌 Project Overview

The **E-Commerce Sales Analytics Dashboard** is an end-to-end data analytics project developed using Microsoft Excel, MySQL, and Power BI.

This project analyzes 5,000 e-commerce sales records to understand sales performance, customer purchasing behaviour, product category performance, regional revenue, payment preferences, delivery performance, and customer satisfaction.

The project follows an end-to-end analytics workflow, starting with data cleaning in Excel, followed by SQL-based data analysis in MySQL, and interactive dashboard development in Power BI.

## 🛠️ Tools & Technologies

- **Microsoft Excel** – Data Cleaning and Preprocessing
- **MySQL** – SQL Queries and Data Analysis
- **Power BI** – Interactive Dashboard Development
- **DAX** – KPI Calculations and Measures
- **Power Query** – Data Transformation

## 📂 Dataset Information

- **Total Records:** 5,000 Rows
- **Main Table:** `sales`
- **Dataset Type:** E-Commerce Sales Transaction Data

### Dataset Columns

| Column Name | Description |
|---|---|
| order_id | Unique Order Identifier |
| order_date | Order Date |
| customer_id | Customer Identifier |
| product_category | Product Category |
| region | Sales Region |
| quantity | Quantity Sold |
| unit_price | Product Selling Price |
| discount | Discount Percentage |
| payment_method | Payment Method |
| delivery_days | Delivery Duration |
| customer_rating | Customer Rating |
| revenue | Revenue Generated |

## 🔄 Project Workflow

### 1. Data Cleaning – Microsoft Excel

- Imported and explored the raw e-commerce dataset.
- Checked data quality and consistency.
- Cleaned and formatted the dataset.
- Handled data preparation for further analysis.
- Prepared the cleaned dataset for MySQL and Power BI.

### 2. SQL Analysis – MySQL

Performed SQL-based business analysis using aggregate functions, GROUP BY, ORDER BY, CASE statements, subqueries, and Common Table Expressions (CTEs).

**Key SQL Analysis:**

1. Calculate Total Revenue, Total Orders, Total Quantity Sold, Total Customers and Average Order Value.
2. Analyze Monthly and Yearly Revenue Trends.
3. Identify Top 5 Product Categories Based on Revenue.
4. Calculate Category-wise Orders, Revenue, Quantity and AOV.
5. Identify Highest and Lowest Revenue-generating Months.
6. Identify Top-performing Regions Based on Revenue and Order Volume.
7. Compare Product Category Performance Across Regions.
8. Calculate Each Category's Percentage Contribution to Total Revenue.
9. Analyze Average Selling Price and Average Discount Across Categories.
10. Identify Top 10 Customers Based on Total Revenue.
11. Segment Customers into One-Time and Repeat Customers.
12. Calculate Customer-wise Orders, Revenue and AOV.
13. Analyze Revenue and Order Distribution by Payment Method.
14. Analyze the Relationship Between Discount, Delivery Days, Customer Ratings and Revenue.

### 3. Power BI – Dashboard Development

Developed three interactive dashboard pages to visualize key business metrics and generate meaningful insights.

# 📊 Power BI Dashboard Screenshots

## Dashboard 1 – Sales Overview

![E-Commerce Sales Overview](Sales_Overview.png)

**Key Performance Indicators:**
- Total Orders: 5,000
- Average Order Value: 1.02K
- Total Customers: 989
- Total Quantity: 20K
- Total Revenue: 5.11M

**Visualizations:**
- Orders by Payment Method
- Revenue by Region
- Monthly and Yearly Revenue Trends
- Revenue by Product Category
- Date Filter
- Region Filter
- Product Category Filter

## Dashboard 2 – Category & Regional Analysis

![E-Commerce Category and Regional Analysis](Category_Regional_Analysis.png)

**Visualizations:**
- Category-wise Revenue and Quantity Sold
- Revenue Comparison Across Regions
- Average Selling Price by Product Category
- Average Discount by Product Category
- Regional Revenue Performance
- Category-wise Revenue Distribution
- Region and Product Category Slicers

## Dashboard 3 – Customer & Delivery Analysis

![E-Commerce Customer and Delivery Analysis](Customer_Delivery_Analysis.png)

**Visualizations:**
- Customer-wise Revenue Analysis
- Customer Order Count
- Average Delivery Days by Region
- Average Customer Rating by Region
- Discount vs Revenue Analysis
- Customer Rating and Revenue Analysis
- Customer-level Sales Details
- Payment Method and Customer Rating Filters

## 📈 Key Business Insights

- **Electronics** generated the highest revenue of approximately 1.83M.
- **Clothing** ranked second, generating approximately 1.53M.
- **West Region** generated the highest regional revenue of approximately 1.35M.
- **Card Payment** recorded the highest order count among payment methods.
- Customer-level analysis helps identify high-value customers based on revenue.
- Delivery performance analysis helps compare average delivery days across regions.
- Discount and customer rating analysis provides additional insights into sales performance and customer experience.

## 📊 Overall Dashboard Metrics

| KPI | Value |
|---|---:|
| Total Orders | 5,000 |
| Total Revenue | 5.11M |
| Average Order Value | 1.02K |
| Total Customers | 989 |
| Total Quantity Sold | 20K |
| Average Customer Rating | 2.97 |

## 📁 Repository Structure

```text
E-Commerce-Sales-Analytics/
│
├── README.md
│
├── sales_data.csv
│
├── E_Commerce_Sales_Analytics.sql
│
├── E_Commerce_Sales_Analytics.pbix
│
├── Sales_Overview.png
│
├── Category_Regional_Analysis.png
│
└── Customer_Delivery_Analysis.png
```

## 🎯 Skills Demonstrated

- Data Cleaning and Preprocessing
- Microsoft Excel
- MySQL and SQL Query Writing
- Data Aggregation and Analysis
- Power BI Dashboard Development
- DAX and KPI Calculations
- Data Visualization
- Sales and Revenue Analysis
- Customer Behaviour Analysis
- Regional Performance Analysis
- Business Intelligence

## 📝 Conclusion

This project demonstrates an end-to-end data analytics workflow using Microsoft Excel, MySQL, and Power BI.

By combining data cleaning, SQL-based analysis, and interactive dashboard development, the project transforms raw e-commerce transaction data into meaningful business insights.

The dashboards provide a clear understanding of sales trends, customer behaviour, product category performance, regional revenue, payment preferences, and delivery performance to support data-driven business decisions.

---

**Project Name:** E-Commerce Sales Analytics Dashboard

**Technologies:** Microsoft Excel | MySQL | Power BI | DAX | Power Query
