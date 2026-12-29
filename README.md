# olist-business-performance-diagnosis


# Project Overview

Olist Business Performance Diagnosis is an end-to-end data analysis project based on a Brazilian e-commerce marketplace. The project uses Python, SQL and Power BI to analyse business performance, understand customer behaviour, identify delivery and shipping issues, and find opportunities for improvement.

The main goal is to understand how the business is performing, identify areas that need attention, and suggest practical improvements based on data.

## My Thinking Process

I approached this project from a business point of view. Instead of just analysing numbers and creating charts, I wanted to understand what was happening in the business and why.

I focused on five main areas: revenue growth, customer behaviour, product performance, delivery experience and shipping costs. Based on the findings, I identified the main problems and suggested practical ways the business could improve.

## Business Problems

The analysis focuses on a few important business challenges:

- **Revenue Growth:** Understanding whether business growth comes from more orders or higher spending per order.
- **Customer Retention:** Finding out why very few customers return to make another purchase.
- **Delivery Performance:** Identifying areas where late deliveries affect customer satisfaction.
- **Shipping Costs:** Understanding why customers in some states pay a higher share of shipping costs.
- **Regional Performance:** Finding out whether the business depends too much on a few states for revenue.

## Business Questions

To investigate these problems, I focused on five questions:

1. How has revenue changed over time?
2. Which states and product categories generate the most revenue?
3. How does late delivery affect customer review scores?
4. How do shipping costs differ across states?
5. How many customers return to place another order?

## Key Findings

- **Revenue Growth:** Revenue grew by 141%, mainly due to an increase in orders.
- **Regional Sales:** SP, RJ and MG contribute around 63% of total revenue.
- **Late Deliveries:** Late orders have much lower review scores (2.27 vs 4.29).
- **Shipping Costs:** Cross-state orders have higher shipping costs (18.3% vs 13%).
- **Customer Retention:** Only 3% of customers placed another order.

**Overall Insight:** The business is growing, but low repeat purchases, late deliveries and high shipping costs need attention.

## Challenges Faced

- Handling missing values and duplicate records across multiple datasets.
- Avoiding duplicate revenue calculations while joining payment data.
- Managing different customer IDs for orders and unique customers.
- Correctly identifying late deliveries.
- Handling multiple reviews for the same order.

## Data Source

The project uses the **Brazilian E-Commerce Public Dataset by Olist**, available on Kaggle.

- **Source:** [Olist Brazilian E-Commerce Dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)
- **Tables:** 9 CSV files.
- **Orders:** Approximately 99,000.
- **Time Period:** September 2016 – October 2018.
- **Currency:** Brazilian Real (BRL).

The dataset contains information about orders, customers, products, payments, sellers, deliveries and customer reviews.

## Tools and Tech Stack

| **Tool** | **Purpose in this project** |
|---|---|
| Python (pandas) | Data cleaning, handling missing values, removing duplicates and data analysis |
| Matplotlib | Creating charts to explore trends and understand data patterns |
| Jupyter Notebook | Step-by-step development and execution of Python analysis |
| MySQL | Data storage, table joins, data validation and SQL-based analysis |
| MySQL Workbench | Importing datasets, managing tables and running SQL queries |
| Power BI Desktop | Three-page interactive dashboard for business performance, customer insights and delivery analysis |
| DAX | Creating measures for revenue, orders, customers, delivery performance and other KPIs |

## Core Concepts Demonstrated

- **Data Cleaning:** Handling missing values, duplicates and incorrect data.
- **Data Transformation:** Combining multiple datasets into one master table.
- **Exploratory Data Analysis (EDA):** Understanding trends, patterns and business performance.
- **SQL Analysis:** Using joins, aggregations, subqueries and filtering to analyse data.
- **KPI Analysis:** Measuring revenue, orders, customers, delivery performance and repeat purchases.
- **Data Visualization:** Creating charts and an interactive Power BI dashboard.
- **Business Insights:** Identifying problems and suggesting practical improvements based on the findings.

## Project Workflow

**Step 1: Data Collection**  
Collected the Olist Brazilian E-Commerce dataset from Kaggle (9 CSV files).

**Step 2: Data Cleaning and Preparation**  
Used Python and pandas to clean the data, handle missing values, remove duplicates and prepare the datasets.

**Step 3: Database Management**  
Imported the cleaned data into MySQL and organised the tables for further analysis.

**Step 4: SQL Analysis**  
Performed data validation, table joins and business-related queries using MySQL.

**Step 5: Exploratory Data Analysis (EDA)**  
Analysed revenue trends, customer behaviour, product performance, delivery delays and shipping costs using Python.

**Step 6: Dashboard Development**  
Created a three-page interactive Power BI dashboard using DAX measures and visualisations.

**Step 7: Business Insights and Recommendations**  
Identified key business issues and provided practical recommendations based on the analysis.

## Dashboard Structure

The Power BI dashboard is divided into three pages:

1. **Business Performance Overview**-(Dashboard_Screenshot/Dashboard_Overview.png)
   - Revenue, orders, customers and overall business growth.
   - Monthly revenue trends and key business KPIs.

2. **Customer and Regional Insights**-(Dashboard_Screenshot/Dashboard_Geographical.png)
   - Revenue contribution by state and city.
   - Customer spending patterns and regional performance.

3. **Delivery and Shipping Analysis**-(Dashboard_Screenshot/Dashboard_Customers_Freight.png)
   - Late delivery performance across states.
   - Shipping costs and their impact on order value.
   - Relationship between delivery delays and customer reviews.

### Key Findings
- Revenue increased by 141%, mainly due to more orders.
- SP, RJ and MG contribute around 63% of revenue.
- Late deliveries receive lower review scores.
- Cross-state orders have higher shipping costs.
- Only 3% of customers made repeat purchases.

### Business Recommendations
- Improve customer retention through repeat-purchase offers.
- Focus on reducing delivery delays in poor-performing states.
- Review shipping costs for long-distance orders.
- Encourage higher spending through product bundles.

### Project Limitations
- The dataset does not contain cost or profit information.
- The analysis covers January 2017 to August 2018.
- Business impact figures are estimates, not forecasts.

### Project Structure
The repository contains Python notebooks, SQL queries, Power BI dashboard files, screenshots.

### How to Use
- Open the notebooks using Jupyter Notebook.
- Run the SQL file in MySQL Workbench.
- Open the `.pbix` file using Power BI Desktop.
