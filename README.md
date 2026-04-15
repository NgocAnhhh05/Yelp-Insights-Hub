
# 🚀 Yelp Insights Hub: A Modern ELT & OLAP Analytics Project


## 📖 Project Context

In the wake of the global pandemic, understanding customer behavior and business resilience is crucial for the service industry. This project analyzes the **Yelp Open Dataset**, focusing on a high-velocity 2-year window (**2020-2022**) in North America. By processing millions of reviews and business interactions, **Yelp Insights Hub** aims to evaluate business recovery and service quality trends post-pandemic.

-----

## 🛠 Modern Data Stack

The platform is built on a high-performance stack designed for scalability and analytical depth:

  * **Orchestration:** **Dagster** – Manages the end-to-end data lineage and schedules complex dependencies between ingestion and transformation tasks.
  * **Transformation:** **dbt (data build tool)** – Implements the core business logic using SQL, transforming raw data into a structured **Medallion Architecture**.
  * **Storage:** **PostgreSQL (Dockerized)** – Serving as the primary Data Warehouse for structured storage.
  * **OLAP Engine:** **Atoti** – A powerful in-memory analytical engine used to build multi-dimensional cubes, enabling real-time slicing-and-dicing via **MDX (Multi-Dimensional Expressions)**.

-----

## 🏗 The Medallion Journey

We implement a **Medallion Architecture** to ensure data reliability and high quality:

1.  **Bronze Layer:** Raw data ingestion from Yelp JSON files into Postgres.
2.  **Silver Layer:** Data cleaning, deduplication, and schema enforcement using **dbt**. This is where we normalize users, businesses, and check-ins.
3.  **Gold Layer:** Business-level aggregates and high-performance **Fact & Dimension tables**, optimized for OLAP cube consumption.

-----

## 📊 Analytics Highlights

By leveraging the **Atoti OLAP Cube**, we solved complex analytical queries that are often inefficient in standard SQL:

  * **Year-over-Year (YoY) Growth:** Advanced MDX calculations to compare business interaction growth across different North American states.
  * **User Reputation vs. Activity Matrix:** Multi-dimensional analysis to identify "Influential" vs. "Active" users based on review counts and compliment ratios.
  * **Sentiment vs. Price Range Dynamics:** Analyzing how service quality ratings correlate with business price tiers across specific categories like "Restaurants" or "Nightlife".


-----
## 🎨 Business Intelligence Dashboards

To provide actionable insights for stakeholders, the processed data is visualized through two industry-leading BI platforms:

### Power BI (Executive Health Report):

- Focus: "Philadelphia Business Health" – A comprehensive look at regional business performance.

- Features: Interactive maps, trend lines for review growth, and sector-wise performance benchmarking.

- Insight: Deep dive into the correlation between service quality and customer retention in the Philadelphia area.

![alt text](reports/figures/biz_health_overview.png)

### Google Looker Studio (Category Explorer):

- Focus: "Top 10 Categories in Philadelphia" – Granular analysis of business domains.

- Features: Real-time filtering, category heatmaps, and top-performing business listings.
![alt text](reports/figures/phila_category_analysis.png)

-----

## 🤖 Advanced Data Mining

Beyond traditional analytics, we integrated **Machine Learning** to provide predictive capabilities:

  * **Clustering (K-Means):** Segmenting business regions based on competition density and community engagement.
  * **Success Prediction (Random Forest & KNN):** A binary classification model to predict the "Success Probability" of a business based on historical metadata and early-stage review patterns.


-----

## 🚀 Getting Started

### 1\. Prerequisites

  * Docker & Docker Compose
  * Python 3.11+ (managed by Poetry)

### 2\. Quick Start

```bash
# Start PostgreSQL container
./manage.sh start

# Run the ELT Pipeline (Dagster & dbt)
./manage.sh run-dbt run

# Launch the Analytics Engine (Atoti)
python src/analytics_engine/main.py
```

-----

*Developed as a capstone project for IS217 - Data Warehouse & OLAP at UIT.*

