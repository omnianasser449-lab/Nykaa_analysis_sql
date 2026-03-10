# Nykaa Marketing Campaign Analysis

## 📌 Project Overview
This project analyzes **55,555 marketing campaign records** for Nykaa to determine the efficiency of various digital channels. The goal is to identify which platforms drive the highest conversion rates and provide data-backed recommendations for budget optimization.

## 🛠️ Data Stack & Skills
- **Tool:** Google BigQuery (SQL)
- **Skills:** Data Cleaning, Funnel Analysis, CTEs, Window Functions.
- **Dataset:** `nykaa_campaign_data.csv` (55k rows).

---

## 🚀 Analysis Workflow

### 1. Data Cleaning (The "View")
Standardized dates from `DD-MM-YYYY` format and handled `NULL` values in financial columns to ensure accurate ROI calculations.

### 2. Funnel Analysis
Calculated the efficiency of the customer journey from **Click → Lead → Conversion** across all marketing channels.

### 3. Campaign Ranking
Used **Window Functions** to identify the #1 performing campaign within each channel category.

---

## 📈 Key Insights (KPIs)
The analysis revealed a highly consistent funnel performance across all channels:

| Channel | Click-to-Lead % | Lead-to-Conv % | Total Conversions |
| :--- | :--- | :--- | :--- |
| **Social Media** | 40.13% | 55.02% | 11.59M |
| **Influencer** | 39.95% | **55.19%** | 11.56M |
| **SEO** | **40.23%** | 54.76% | 11.36M |
| **Email** | 40.11% | 55.14% | 11.42M |

### 💡 Top Findings:
* **SEO** is the strongest "interest generator" with the highest **Click-to-Lead** rate.
* **Influencer Marketing** is the best "closer" with the highest **Lead-to-Conversion** rate.
* **Social Media** provides the highest overall volume of customers.

---

## 📂 Repository Structure
- `Nykaa_analysis.sql`: Full SQL scripts for cleaning and analysis.
- `nykaa_campaign_data.csv`: The raw dataset used for this project.
- `Nykaa_analysis_results.csv`: The final exported metrics for reporting.
