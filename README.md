# Sales Performance & Customer Intelligence Analysis

**An End-to-End Data Analytics Case Study Using MySQL, Excel, Power BI & Python**

## 1. Business Case Study

### Business Scenario

This project is based on a fictional retail and e-commerce business that sells three major product categories:

- Bikes
- Accessories
- Clothing

The business generates a large volume of sales transactions but needs a clearer understanding of its sales performance, revenue drivers, product demand, and customer purchasing behaviour.

Management wants to use historical sales data to identify high-performing products and customer segments, understand sales trends, and uncover opportunities for better inventory planning, customer retention, and sustainable business growth.

### Business Objective

The objective of this project is to transform raw sales data into meaningful business insights using SQL, Excel, Power BI, and Python.

The analysis focuses on answering the following business questions:

1. How is the business performing in terms of revenue, orders, customers, and units sold?
2. How have sales changed over time?
3. Which product categories and individual products contribute the most to revenue and sales volume?
4. Which customer segments contribute the most to business performance?
5. What purchasing patterns and customer behaviours can be identified?
6. How does product demand vary over time?
7. Which products demonstrate relatively stable or highly variable demand?
8. How can the findings support better business and operational decisions?

---

## 2. Dataset Overview

The project uses historical sales, customer, and product data.

| Dataset Metric | Value |
|---|---:|
| Total Sales Records | 60,398 |
| Total Revenue | $29,356,250 |
| Total Units Sold | 60,423 |
| Distinct Orders | 27,659 |
| Purchasing Customers | 18,484 |
| Distinct Products | 130 |
| Historical Period | December 2010 – January 2014 |

**Data quality consideration:**

- 19 sales records contain missing order dates.
- These records are retained when calculating overall sales metrics and category or product totals.
- Records without valid order dates are excluded from time-based analysis because they cannot be reliably assigned to a month or year.

---

## 3. Tools & Technologies

| Tool | Purpose |
|---|---|
| MySQL | Data cleaning, validation, exploratory analysis, aggregations, customer and product analysis |
| Microsoft Excel | Data validation, XLOOKUP, PivotTables, summaries and visual analysis |
| Power BI | Data modelling, DAX measures, interactive dashboards and business reporting |
| Python | Data processing, exploratory analysis, statistical analysis and visualisation |
| Pandas | Data manipulation, grouping, aggregation and time-based analysis |
| Matplotlib | Data visualisation |
| Jupyter Notebook | Python analysis and documentation |
| GitHub | Version control, project documentation and portfolio presentation |

---

## 4. Project Workflow

The project follows an end-to-end analytical workflow:

1. **Business Understanding:** Defined the business scenario, objectives and analytical questions.
2. **Data Preparation:** Imported sales, customer and product datasets and examined their structure.
3. **SQL Analysis:** Cleaned, validated and analysed the data using MySQL.
4. **Customer & Product Reporting:** Developed customer-level and product-level analytical reports.
5. **Excel Analysis:** Used lookup functions, PivotTables and charts to validate and explore business performance.
6. **Power BI Development:** Built a data model, created DAX measures and developed interactive dashboards.
7. **Python Analysis:** Conducted additional data processing, monthly demand analysis, statistical exploration and visualisation.
8. **Business Interpretation:** Converted analytical findings into insights and recommendations.

---

## 5. SQL Analysis — MySQL

SQL was used as the foundation of the project to clean, validate, explore and analyse the sales data.

### A. Data Cleaning

- Checked missing and inconsistent values.
- Cleaned and standardised date fields.
- Created cleaned date columns for analytical use.
- Reviewed invalid and inconsistent records.
- Prepared the data for further analysis.

### B. Data Validation

- Checked duplicate records.
- Validated sales, quantity and customer/product keys.
- Examined date ranges and data consistency.
- Verified important sales metrics and aggregations.

### C. Exploratory Data Analysis

- Analysed total revenue, orders, customers and quantity sold.
- Examined product category and subcategory performance.
- Identified high-performing and low-performing products.
- Explored customer purchasing behaviour.
- Analysed sales distribution across different business dimensions.

### D. Sales Trend Analysis

- Year-wise and month-wise sales analysis.
- Quarterly sales trends.
- Year-over-year growth.
- Running total revenue.
- Historical sales performance comparisons.

### E. Product Analysis

Developed product-level analytical reports to evaluate:

- Total revenue and quantity sold.
- Total orders and unique customers.
- Average order revenue.
- Average monthly revenue.
- Product recency.
- Product performance and contribution.
- Category and subcategory performance.

### F. Customer Analysis

Developed customer-level reports to understand:

- Total customer orders and revenue.
- Quantity purchased.
- Customer lifespan and recency.
- Average order value.
- Average monthly spending.
- Customer segmentation into New, Regular and VIP groups.

Customer segments were defined using customer lifespan and spending criteria to distinguish newer customers from established and higher-value customers.

---

## 6. Excel Analysis

Excel was used for additional data validation, reporting and visual exploration.

### Key Activities

- Used **XLOOKUP** to retrieve and combine information across datasets.
- Created PivotTables for summarising sales and business metrics.
- Analysed category-wise and product-wise performance.
- Reviewed customer and product-level summaries.
- Created charts to communicate sales patterns.
- Validated important metrics against the SQL analysis.

The Excel analysis provided an additional layer of verification and helped organise analytical results into business-friendly summaries.

---

## 7. Power BI — Interactive Dashboard

An interactive three-page Power BI report was developed to present business performance and customer insights.

### Data Modelling

The Power BI model includes:

- Fact Sales
- Dimension Customers
- Dimension Products
- Date Table

Relationships were established between the fact and dimension tables to support consistent filtering and reporting.

### DAX Measures

Key measures include:

- Total Sales
- Total Orders
- Total Customers
- Total Quantity
- Average Order Value
- Sales Previous Year
- Year-over-Year Growth %
- Running Total Sales
- VIP Customers
- Average Customer Recency
- Average Customer Lifespan

### Dashboard 1: Executive Sales Overview

Provides a high-level view of overall business performance.

**Key elements:**

- Total revenue, orders and customers.
- Total quantity sold.
- Average order value.
- Monthly sales trend.
- Top 10 products by sales.
- Sales by product category.
- Sales by customer segment.
- Sales by product segment.

### Dashboard 2: Product & Order Deep Dive

Focuses on product performance and order patterns.

**Key elements:**

- Orders by day of the week.
- Quantity sold by day of the week.
- Order trend drill-down.
- Category-to-subcategory sales drill-down.
- Product-level sales, quantity and order analysis.

### Dashboard 3: Customer Analysis

Focuses on customer value, behaviour and segmentation.

**Key elements:**

- Total customers and VIP customers.
- Average monthly spending.
- Average order value.
- Average customer recency.
- Average customer lifespan.
- Customer segment distribution.
- Customer distribution by age group.
- Average monthly spending by customer segment.
- Average lifespan by customer segment.
- Top 10 customers by sales.
- Customer segment quality analysis.

---

## 8. Python Analysis — Pandas & Matplotlib

Python extends the analysis beyond the SQL, Excel and Power BI work by exploring product-level demand patterns, statistical distributions and time-based sales behaviour.

The analysis is performed in Jupyter Notebook using Pandas and Matplotlib.

### A. Data Preparation & Processing

- Inspected dataset structure, columns and data types.
- Prepared product-enriched sales data for analysis.
- Cleaned and converted date fields.
- Identified records with missing order dates.
- Created a date-valid dataset for time-based analysis.
- Retained records with missing dates for overall sales calculations.

### B. Monthly Product Demand Analysis

- Aggregated product-level sales into monthly units sold.
- Created product-month observations.
- Examined monthly demand across individual products.
- Identified products with active and zero-sales months.
- Compared product-level demand patterns.

### C. Statistical Analysis

Applied descriptive statistics to understand the distribution and variability of monthly product demand.

Key measures included:

- Mean monthly units sold.
- Median monthly units sold.
- Standard deviation.
- Coefficient of variation.
- Active sales months.
- Zero-sales months.
- Skewness.

**Selected statistical findings:**

| Metric | Result |
|---|---:|
| Product-month observations | 4,940 |
| Mean monthly units sold | 12.23 |
| Median monthly units sold | 0 |
| Standard deviation | 37.07 |
| Zero-sales observations | 2,967 |
| Positive-sales observations | 1,973 |
| Zero-sales percentage | 60.06% |
| Positive-sales percentage | 39.94% |
| Distribution skewness | 5.40 |

The results indicate that monthly product demand is highly uneven. More than half of the product-month observations recorded zero sales, while a smaller number of high-volume observations increased the average.

### D. Product Demand Variability

Used standard deviation and coefficient of variation to compare the consistency of demand across products.

- Identified products with relatively high demand variability.
- Identified products with relatively lower demand variability.
- Compared active months and zero-sales percentages.
- Examined average demand patterns across product categories.

The analysis highlights why both absolute and relative variability matter when evaluating product demand.

### E. Matplotlib Visualisations

The following visualisations have been developed as part of the Python analysis:

**1. Monthly Sales Trend — Line Chart**

Visualises total monthly units sold over time to identify growth, peaks, declines and changes in sales activity.

**2. Category-wise Sales Comparison — Bar Chart**

Compares total units sold across Bikes, Accessories and Clothing.

**3. Product-wise Sales Comparison — Horizontal Bar Chart**

Identifies the top 10 products based on total units sold.

**4. Monthly Sales Trend by Product Category — Multi-line Chart**

Compares monthly sales volume across the three product categories to understand how each category contributes to changes in overall sales.

*The Python visualisation section is currently being expanded.*

---

## 9. Key Business Findings

The combined analysis across SQL, Excel, Power BI and Python highlights several important findings.

### A. Overall Sales Performance

- The business generated approximately **$29.36 million in revenue**.
- A total of **27,659 distinct orders** were recorded.
- The dataset contains **18,484 purchasing customers**.
- Total sales quantity reached **60,423 units**.

### B. Category Performance

- Bikes contributed approximately **96.46% of total revenue**, making them the dominant revenue-generating category.
- Accessories contributed approximately **2.39% of revenue**.
- Accessories recorded the highest sales volume, with **36,112 units sold**, approximately 59.76% of total quantity.
- Bikes recorded 15,205 units, while Clothing recorded 9,106 units.

This demonstrates an important distinction between revenue contribution and sales volume: the category selling the most units is not necessarily the category generating the most revenue.

### C. Product Performance

- Mountain-200 product variants were among the leading products in terms of revenue contribution.
- Water Bottle - 30 oz. was the highest-selling individual product by quantity, with **4,249 units sold**.
- All 10 products in the top 10 quantity ranking belonged to Accessories.
- The top 10 products collectively accounted for approximately **42.52% of total units sold**.

### D. Customer Behaviour

- New customers formed the largest customer segment.
- Customer segmentation helped distinguish newer customers from established and higher-value customers.
- VIP and Regular customers showed higher average customer lifespan than New customers.
- Customer-level reporting helped identify differences in spending patterns and customer value.

### E. Historical Sales Trends

- Sales activity increased substantially during 2013 compared with the earlier period.
- The year 2013 was the strongest year in the historical sales analysis.
- Monthly trend analysis highlighted significant changes in sales volume that warrant further investigation.

### F. Product Demand Patterns

- The median monthly units sold was zero, while the mean was 12.23.
- Approximately 60.06% of product-month observations recorded zero sales.
- A skewness value of 5.40 indicates a strongly right-skewed distribution.
- Product demand varies considerably across products, making it important to evaluate individual demand patterns rather than relying only on overall averages.

---

## 10. Business Recommendations

Based on the findings, the following actions could help the business improve operational and commercial decision-making.

### 1. Strengthen Inventory Planning

Monitor high-volume products, particularly frequently purchased accessories, to reduce the risk of stockouts.

### 2. Evaluate Product Profitability

Consider revenue, cost and profit margins alongside unit sales when prioritising products and categories.

### 3. Develop Customer Retention Strategies

Use customer segmentation to identify valuable existing customers and design appropriate engagement and retention strategies.

### 4. Monitor Demand Variability

Products with highly variable demand may require different inventory policies from products with more consistent sales patterns.

### 5. Investigate Sales Growth Drivers

Examine the products, categories and customer groups responsible for significant changes in sales performance.

### 6. Improve Business Reporting

Use SQL reports and Power BI dashboards to monitor key performance indicators and support regular business reviews.

*These are analytical recommendations based on historical data; they are not claimed as implemented business outcomes.*

---

## 11. Data Limitations & Analytical Considerations

- The dataset covers December 2010 to January 2014, so the first and last calendar years are incomplete.
- 19 sales records have missing order dates. They are included in overall sales calculations but excluded from date-dependent analysis.
- Monthly and yearly comparisons should account for incomplete periods.
- Historical patterns do not automatically establish recurring seasonality.
- Product demand statistics describe historical observations and should not be treated as guaranteed future demand.
- Processing and transit durations in the source data are constant. Actual delivery dates are not available, so reliable delivery-delay analysis cannot be established from these fields.

---

## 12. Repository Structure

The repository contains the following analytical resources:

```text
Sales-Analysis-Project/
│
├── Dataset/
│   ├── raw/
│   └── processed/
│
├── SQL/
│   ├── 01_data_cleaning.sql
│   ├── 02_data_validation.sql
│   ├── 03_eda.sql
│   ├── 04_time_trend_analysis.sql
│   ├── 05_performance_analysis.sql
│   ├── 06_data_segmentation.sql
│   ├── 07_part_to_whole_proportion_analysis.sql
│   ├── 08_product_report.sql
│   ├── 09_customer_report.sql
│   └── 10_customer_behaviour.sql
│
├── Excel/
│   ├── sales_analysis_excel_workbook.xlsx
│   └── excel_dashboard_screenshot.png
│
├── PowerBI/
│   ├── sales_analysis_dashboard.pbix
│   ├── executive_sales_overview.png
│   ├── product_order_deep_dive.png
│   └── customer_analysis_dashboard.png
│
├── data_dictionary.md
│
└── README.md
```

*The Python notebook and its supporting files can be added to a dedicated `Python/` folder as that part of the project is finalised.*

---

## 13. How to Explore the Project

1. Explore the `Dataset/` folder to understand the source data.
2. Review the SQL scripts in the `SQL/` folder to follow the data cleaning, validation and analytical queries.
3. Open the Excel workbook in the `Excel/` folder to explore the spreadsheet-based analysis.
4. Open the `.pbix` file in Power BI Desktop to interact with the three dashboard pages.
5. Review the `Insights/` folder for documented business findings.
6. Explore the Python notebook once it has been added to the repository.

---

## 14. Project Outcome

This project demonstrates an end-to-end data analytics workflow, from understanding a business problem and preparing raw data to performing analysis, building dashboards and communicating actionable findings.

By combining SQL, Excel, Power BI and Python, the project explores sales performance, revenue contribution, customer behaviour, product performance and monthly demand patterns.

The overall objective is to demonstrate how data analysis can help businesses understand their performance, identify opportunities and make more informed decisions.

---

**Author:** Garima Arora

**Project:** Sales Performance & Customer Intelligence Analysis

**Tools:** MySQL | Microsoft Excel | Power BI | Python | Pandas | Matplotlib
