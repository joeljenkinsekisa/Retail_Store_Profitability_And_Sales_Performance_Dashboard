# Retail Store Profitability & Sales Performance Dashboard

<img width="1441" height="802" alt="retil dashborad" src="https://github.com/user-attachments/assets/bf8a3fef-e014-45fb-a194-2115f750fb7b" />


## Overview

This project is an end-to-end Business Intelligence solution built using SQL and Power BI to analyze retail sales operations across multiple stores, product categories, payment methods, and customer purchasing behaviors.

The dashboard transforms raw retail transaction data into actionable business insights that help management monitor profitability, optimize sales performance, evaluate customer behavior, and identify high-performing products and stores.

The solution was designed to simulate a real-world retail analytics environment commonly used by retail chains, supermarkets, e-commerce businesses, and commercial operations teams.

---

# Business Problem

Retail businesses generate massive volumes of transactional data daily. However, without structured reporting and analytics, it becomes difficult to:

- Track revenue performance
- Monitor profitability across stores
- Understand customer purchasing behavior
- Identify top-performing products
- Evaluate category contribution
- Analyze payment trends
- Monitor operational efficiency

This project addresses those challenges by building a centralized interactive dashboard for executive-level retail performance monitoring.

---

# Tools & Technologies Used

| Tool | Purpose |
|------|---------|
| SQL (MySQL) | Data cleaning, transformation, modeling, KPI creation |
| Power BI | Data visualization and dashboard development |
| Excel | Raw retail dataset storage |
| DAX | KPI calculations and business metrics |

---

# Dataset Information

The dataset contains retail transactional records capturing:

- Customer purchases
- Product sales
- Store transactions
- Payment methods
- Product categories
- Revenue and profitability metrics
- Discounts and order behavior

The data model was structured into multiple relational tables including:

- Customers
- Products
- Stores
- Transactions

A master SQL analytical view was then created to support dashboard reporting in Power BI.

---

# SQL Data Modeling Process

The project followed a structured SQL workflow:

## 1. Database Creation

A retail analytics database was created to store all transactional records.

## 2. Table Design

Separate tables were created for:

- Customers
- Products
- Stores
- Transactions

## 3. Data Transformation

SQL joins and calculated fields were used to generate:

- Net Revenue
- Gross Revenue
- Profit
- Profit Margin
- Discount Amount
- Revenue Trends
- Customer Metrics

## 4. Analytical Views

Custom SQL views were created specifically for Power BI reporting and dashboard optimization.

---

# Dashboard Sections

## Executive KPI Overview

Tracks overall retail business performance using key metrics such as:

- Total Revenue
- Total Profit
- Profit Margin
- Sales Volume
- Total Orders
- Total Customers

These KPIs provide quick visibility into overall business health.

---

## Revenue & Profit Trend Analysis

Analyzes monthly revenue and profit movement over time to identify:

- Growth patterns
- Revenue consistency
- Profit fluctuations
- Seasonal performance trends

---

## Store Performance Analysis

Evaluates store-level performance by comparing:

- Revenue generation
- Profitability
- Operational contribution
- Store ranking

This helps identify high-performing and underperforming locations.

---

## Category Performance Analysis

Breaks down sales contribution by product category to identify:

- Best-selling categories
- Revenue concentration
- Product mix effectiveness
- Category profitability

---

## Product Performance Analysis

Highlights top-performing products based on:

- Revenue generation
- Sales contribution
- Customer demand

This supports inventory and merchandising decisions.

---

## Payment Method Analysis

Analyzes customer payment preferences including:

- Credit card usage
- Mobile money transactions
- Cash payments
- Bank transfers

This helps businesses understand customer transaction behavior.

---

## Customer Insights

Customer-focused KPIs were developed including:

- Average Order Value
- Average Basket Size
- Profit per Order
- Average Customer Spend
- Retention Rate
- Discount Impact

These metrics help evaluate customer purchasing patterns and loyalty behavior.

---

# Key Business Insights

Some of the major insights identified from the dashboard include:

- Electronics generated the highest category revenue contribution.
- Certain stores significantly outperformed others in profitability.
- Mobile and digital payment methods contributed heavily to transactions.
- Customer retention rate remained exceptionally strong.
- Average basket size suggested opportunities for cross-selling strategies.
- Discounts had a measurable impact on overall revenue performance.

---

# Dashboard Features

- Interactive slicers
- Dynamic KPI cards
- Drill-down analysis
- Executive-level layout
- Clean retail-focused design
- Store and category filtering
- Responsive data storytelling

---

# Business Value

This dashboard enables retail management teams to:

- Monitor sales performance in real-time
- Improve profitability tracking
- Optimize store operations
- Enhance customer analytics
- Support inventory planning
- Improve strategic decision-making

---

# Project Architecture

```text
Excel Dataset
      ↓
SQL Database & Transformation
      ↓
SQL Analytical Views
      ↓
Power BI Data Modeling
      ↓
Interactive Executive Dashboard
```

---

# Files Included

- SQL Scripts
- Power BI Dashboard File (.pbix)
- Dashboard Screenshots
- README Documentation

---

# Author

## JENKINS EKISA JOEL

### Data Analyst | Business Intelligence Analyst | SQL & Power BI Developer

- Email: joeljenkinsekisa@gmail.com
- GitHub: https://github.com/joeljenkinsekisa
- Portfolio: https://joeljenkinsekisa.github.io/JENKINS-EKISA-JOE-PORTFORLIO/

---

# Project Preview

Retail Store Profitability & Sales Performance Dashboard

Built to simulate real-world retail business intelligence reporting and executive analytics workflows.
