# 🛒 E-Commerce Sales Analytics Dashboard

## 📌 Project Overview

The **E-Commerce Sales Analytics Dashboard** is an end-to-end data analytics project built using **Microsoft Excel, MySQL, and Power BI**.

The project analyzes 5,000 e-commerce sales records to identify sales trends, customer purchasing behaviour, product category performance, regional revenue, payment preferences, delivery performance, and customer satisfaction.

The objective is to transform raw sales data into meaningful business insights through data cleaning, SQL analysis, and interactive Power BI dashboards.

## 🛠️ Tools & Technologies

- **Microsoft Excel** – Data Cleaning and Preprocessing
- **MySQL** – SQL Data Analysis
- **Power BI** – Dashboard Development and Data Visualization
- **DAX** – Measures and KPI Calculations
- **Power Query** – Data Transformation

## 📂 Dataset Information

- Total Records: 5,000 Rows
- Main Table: `sales`
- Dataset Type: E-Commerce Sales Transaction Data

### Key Columns

`order_id`, `order_date`, `customer_id`, `product_category`, `region`, `quantity`, `unit_price`, `discount`, `payment_method`, `delivery_days`, `customer_rating`, `revenue`

## 🔄 Project Workflow

### 1. Data Cleaning – Microsoft Excel

- Imported and reviewed the raw dataset.
- Checked data quality and consistency.
- Cleaned and formatted the data.
- Prepared the cleaned dataset for SQL analysis and Power BI visualization.

### 2. SQL Analysis – MySQL

Performed business analysis using SQL queries, aggregate functions, GROUP BY, ORDER BY, CASE statements, subqueries, and CTEs.

**Analysis includes:**

- Total Revenue, Total Orders, Total Quantity, Total Customers and Average Order Value.
- Monthly and Yearly Revenue Trends.
- Top Product Categories by Revenue.
- Category-wise Sales Performance.
- Highest and Lowest Revenue-generating Months.
- Regional Sales Performance.
- Product Category Performance Across Regions.
- Category-wise Revenue Contribution.
- Average Selling Price and Discount Analysis.
- Top 10 Customers by Revenue.
- One-Time and Repeat Customer Analysis.
- Customer-wise Revenue and Order Analysis.
- Payment Method Performance.
- Discount vs Revenue Analysis.
- Delivery Days vs Revenue and Customer Ratings.
- Customer Ratings vs Revenue Analysis.

### 3. Dashboard Development – Power BI

Developed three interactive dashboard pages to analyze business performance.

## 📊 Dashboard Screenshots

### Dashboard 1 – Sales Overview

![Sales Overview](Screenshots/Dashboard_1_Sales_Overview.png)

**Key Insights:**
- Total Orders: 5,000
- Total Revenue: 5.11M
- Average Order Value: 1.02K
- Total Customers: 989
- Total Quantity: 20K
- Revenue Trends and Payment Method Analysis.
- Regional and Category-wise Revenue Analysis.

### Dashboard 2 – Category & Regional Analysis

![Category and Regional Analysis](Screenshots/Dashboard_2_Category_Regional_Analysis.png)

**Key Insights:**
- Category-wise Revenue and Quantity Sold.
- Regional Revenue Comparison.
- Average Selling Price by Category.
- Average Discount Analysis.
- Category Performance Across Different Regions.

### Dashboard 3 – Customer & Delivery Analysis

![Customer and Delivery Analysis](Screenshots/Dashboard_3_Customer_Delivery_Analysis.png)

**Key Insights:**
- Customer-wise Revenue Analysis.
- Customer Order Count Analysis.
- Average Delivery Days by Region.
- Average Customer Rating by Region.
- Discount vs Revenue Analysis.
- Customer Rating and Delivery Performance.

## 📈 Key Business Insights

- Electronics generated the highest revenue of approximately 1.83M.
- Clothing generated approximately 1.53M in revenue.
- West was the highest revenue-generating region with approximately 1.35M.
- Card was the most frequently used payment method in the payment analysis.
- Customer-level analysis helps identify high-value customers.
- Delivery and customer rating analysis provides insights into customer experience.

## 📁 Project Structure

```text
E-Commerce-Sales-Analytics/
│
├── README.md
│
├── Data/
│   └── Cleaned_E_Commerce_Sales_Data.xlsx
│
├── SQL/
│   └── E_Commerce_Sales_Analytics.sql
│
├── PowerBI/
│   └── E_Commerce_Sales_Analytics_Dashboard.pbix
│
└── Screenshots/
    ├── Dashboard_1_Sales_Overview.png
    ├── Dashboard_2_Category_Regional_Analysis.png
    └── Dashboard_3_Customer_Delivery_Analysis.png
```

## 🎯 Skills Demonstrated

- Data Cleaning and Preprocessing
- SQL Query Writing and Data Analysis
- Business Intelligence
- Power BI Dashboard Development
- DAX and KPI Calculations
- Data Visualization
- Customer Behaviour Analysis
- Sales and Revenue Analysis
- Business Insights Generation

## 📝 Conclusion

This project demonstrates an end-to-end data analytics workflow, starting with data cleaning in Microsoft Excel, followed by SQL-based business analysis in MySQL, and interactive dashboard development in Power BI.

It showcases the ability to work with real-world analytical concepts and convert raw e-commerce sales data into meaningful business insights to support data-driven decision-making.

---

**Project Name:** E-Commerce Sales Analytics Dashboard

**Tools:** Excel | MySQL | Power BI | DAX | Power Query
