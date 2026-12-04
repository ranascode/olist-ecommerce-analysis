# Brazilian E-Commerce Analysis | Olist

## Project Overview

This project analyzes the Brazilian E-Commerce Public Dataset by Olist using SQL to evaluate sales performance, product categories, customer behavior, and data quality.

The objective is to transform raw transactional data into actionable business insights that support data-driven decision-making.

## Dataset

The dataset contains anonymized commercial data from Brazilian e-commerce marketplaces between 2016 and 2018.

- 99,441 orders
- 96,096 unique customers
- 112,650 order items
- Multiple relational tables covering orders, customers, products, payments, sellers, and geographical information.

**Source:** [Olist Brazilian E-Commerce Public Dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

## Tools and Technologies

- SQL
- SQLite
- DB Browser for SQLite
- GitHub

## Business Questions

1. How does sales performance change over time?
2. Which product categories generate the highest sales?
3. What is the average order value?
4. How do order statuses affect sales performance?
5. Which geographical regions generate the highest sales?
6. What percentage of customers make repeat purchases?
7. How can customers be segmented based on purchasing frequency and spending?
8. What data quality issues should be considered before reporting?

## Key Performance Indicators

| KPI | Result |
|---|---:|
| Total Orders | 99,441 |
| Delivered Orders | 96,478 |
| Canceled Orders | 625 |
| Cancellation Rate | 0.63% |
| Delivered Product Sales | R$13,221,498.11 |
| Average Order Value | R$137.04 |
| Unique Customers with Delivered Orders | 93,358 |
| Repeat Customers | 2,801 |
| Repeat Purchase Rate | 3.00% |

## Key Findings

### Sales Performance

- Delivered product sales exceeded R$13.2 million.
- November 2017 recorded a 52.37% increase in sales compared to the previous month.
- Sales declined by 26.50% in December 2017.

### Product Analysis

- Health and Beauty generated the highest product sales.
- Watches and Gifts achieved the highest category-level average order value among the ten leading categories by sales.
- Bed, Bath and Table recorded the highest order volume among these categories.

### Geographical Analysis

- São Paulo was the leading city by sales, generating approximately R$1.86 million.
- Rio de Janeiro ranked second, generating approximately R$956 thousand.
- Customer demand was geographically concentrated, particularly in southeastern Brazil.

### Customer Behavior

- Approximately 97% of customers with delivered orders purchased only once during the observed period.
- Only 3% made repeat purchases.
- High-value one-time customers represent a potential opportunity for customer retention strategies.

## Customer Segmentation

Customers were classified according to purchasing frequency and total product spending.

| Customer Segment | Customers | Share |
|---|---:|---:|
| One-Time Customers | 87,204 | 93.41% |
| High-Value One-Time Customers | 3,353 | 3.59% |
| Regular Customers | 2,520 | 2.70% |
| VIP Customers | 281 | 0.30% |

## Business Recommendations

- Develop targeted retention campaigns for high-value one-time customers.
- Introduce loyalty programs to encourage repeat purchases.
- Investigate seasonal sales patterns to improve inventory and promotional planning.
- Prioritize high-performing product categories while monitoring regional demand.
- Explore growth opportunities in less concentrated geographical markets.

## Data Quality and Limitations

- Missing delivery dates were identified during data exploration.
- Eight orders marked as delivered had missing delivery dates.
- Delivered orders were used for completed-sales and customer purchase analyses.
- Product sales exclude freight charges and do not represent Olist's net corporate revenue or profit.
- The repeat purchase rate reflects purchasing behavior within the available historical observation period.

## Repository Structure

- `sql/01_data_exploration.sql` — Data exploration and quality checks
- `sql/02_sales_performance.sql` — Sales performance and monthly trends
- `sql/03_product_analysis.sql` — Product category performance
- `sql/04_customer_analysis.sql` — Customer behavior, geographical analysis, and segmentation

## Skills Demonstrated

- Relational database management
- Data cleaning and validation
- SQL joins and aggregations
- Common Table Expressions (CTEs)
- Window functions
- KPI development
- Customer segmentation
- Business-oriented data interpretation

## Next Steps

- Develop an interactive Tableau dashboard.
- Visualize sales trends, product performance, and customer segments.
- Prepare a final business analysis report.

## Project Status

SQL analysis completed. Data visualization and dashboard development planned.

This project is part of my data analytics portfolio, combining technical SQL skills with business analysis and industrial engineering perspectives.
