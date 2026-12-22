# 🚲 Cyclistic Bike-Share Analysis: Converting Casual Riders into Annual Members

## 📌 Project Overview & Business Task
**Cyclistic** is a bike-share program in Chicago featuring over 5,800 bicycles and 600 docking stations. While annual memberships generate significantly higher financial stability than single-ride or full-day passes, **35.22%** of total trips are still taken by casual riders.

**Business Objective:** Analyze 12 months of historical trip data (**December 2025 – November 2026**) to uncover behavioral differences between **casual riders** and **annual members**, providing data-driven marketing recommendations to Director of Marketing **Lily Moreno** to convert casual riders into annual subscribers.

---
## 📊 Interactive Dashboard, Reports & Code
* 🔗 **[Explore the Interactive Tableau Public Story](https://public.tableau.com/views/CyclisticBike-ShareAnalysisCasualRidersvs_AnnualMembers/Story1?:language=pt-BR&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)**
* 📄 **[Full Case Study Report (English - PDF)](Cyclistic_Analysis_Report_EN.pdf)**
* 📄 **[Relatório Completo do Estudo de Caso (Português - PDF)](Cyclistic_Analysis_Report_PT.pdf)**
* 🧹 **[SQL Data Cleaning & Transformation (01_data_cleaning.sql)](sql/01_data_cleaning.sql)**
* 🔍 **[SQL Exploratory Analysis Queries (02_analysis_queries.sql)](sql/02_analysis_queries.sql)**
  * 📓 **[Kaggle Case Study Notebook](https://www.kaggle.com/code/zepandrade/cyclisticanalysis-casual-vs-annual)**
---

## 🗂️ Data Source & Preparation (SQLite)
* **Source:** Publicly available historical trip data provided by Motivate International Inc. via [**Divvy System Data** ](https://divvybikes.com/system-data) under the Divvy Data License Agreement (ROCCC compliant, zero PII).
* **Data Cleaning (`01_data_cleaning.sql`):**
  * Consolidated 12 monthly CSV files into a SQLite database (`6,386,317` initial records).
  * Removed **35** duplicate `ride_id` entries.
  * Filtered out **159,283** trips lasting under 1 minute (false starts/docking errors) and **5,053** trips exceeding 24 hours (unreturned/anomalous bikes).
  * **Final Clean Dataset:** **`6,221,953`** valid trips (**97.43%** retention rate), enriched with derived temporal columns (`ride_length_mins`, `day_of_week`, `year_month`, and `hour_of_day`).

---

## 🔍 Key Analytical Findings

| Metric | Annual Members (`member`) | Casual Riders (`casual`) | Key Takeaway |
| :--- | :---: | :---: | :--- |
| **Total Trips** | **4,030,575** (64.78%) | **2,191,378** (35.22%) | Members drive nearly two-thirds of total volume. |
| **Avg. Ride Duration** | **12.05 mins** | **17.87 mins** | Casual rides last **48% longer** on average. |
| **Peak Days** | Tue (663K) & Wed (639K) | Sat (465K) & Sun (358K) | Weekday commuting vs. weekend leisure. |
| **Peak Hours** | 08:00 (293K) & 17:00 (432K) | 12:00 – 18:00 (Peak 17:00) | Bimodal work rush vs. steady afternoon rides. |
| **Seasonality** | Resilient year-round | **14.5x surge** (Jan → Jul) | Extreme summer sensitivity (May–Oct peak). |
| **Fleet & Top Hub** | 69.73% Electric Bike | 75.89% Electric Bike | 100% of Top 10 casual hubs are along the Lakefront (*Navy Pier*: 49,683 trips). |

---

## 🖼️ Visual Story Preview

### 1. Overview & Temporal Patterns
![Overview and Temporal Patterns](dashboard_1_overview.png)

### 2. Seasonality, Fleet & Locations
![Seasonality Fleet and Locations](dashboard_2_seasonality.png)

### 3. Strategic Recommendations (Phase 6: Act)
![Strategic Recommendations](dashboard_3_recommendations.png)

---

## 💡 Strategic Recommendations (Act)
1. **Weekend & Leisure Pass with Upgrade Path:** Launch a flexible weekend-focused subscription tier offering a progressive 20% discount toward an annual membership after two weekend rides.
2. **In-App Long-Ride Savings Alerts:** Trigger automated notifications immediately after casual trips exceeding 15 minutes, displaying the exact dollar amount saved under an annual plan.
3. **Geo-Targeted Spring Campaigns:** Deploy dockside QR codes and bonus electric bike credits at the Top 10 Lakefront stations (*Navy Pier*, *DuSable Lake Shore Dr*, *Millennium Park*) starting in April/May.

---

## 📁 Repository Structure
* `README.md` — Project documentation, key findings, and dashboard previews
* `01_data_cleaning.sql` — SQLite script for data cleaning, deduplication, and feature engineering
* `02_analysis_queries.sql` — Aggregated SQL queries answering the core business questions
* `dashboard_1_overview.png` — Overview & Temporal Patterns dashboard preview
* `dashboard_2_seasonality.png` — Seasonality, Fleet & Locations dashboard preview
* `dashboard_3_recommendations.png` — Strategic Recommendations dashboard preview
