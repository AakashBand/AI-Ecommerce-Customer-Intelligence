# AI-Powered E-Commerce Customer Intelligence

## Project Overview

This project demonstrates an end-to-end Data Analytics and Business Intelligence workflow using a simulated e-commerce dataset containing customer interactions, sessions, purchases, products, and reviews.

The objective was to transform raw transactional and behavioral data into actionable business insights using Python, SQL, Machine Learning, Natural Language Processing (NLP), and Power BI.

The project covers the complete analytics lifecycle including data auditing, data quality validation, exploratory data analysis, customer intelligence, marketing analytics, sentiment analysis, predictive modeling, and dashboard development.

---

## Business Problem

E-commerce companies generate large volumes of customer behavior data every day. However, raw data alone does not provide actionable insights.

This project aims to answer key business questions:

* Which product categories generate the highest revenue?
* Which customer segments contribute the most value?
* Which traffic sources produce the highest conversion rates?
* What characteristics influence purchase behavior?
* What customer sentiments are expressed in product reviews?
* How can data be leveraged to support business decisions?

---

## Dataset Description

The dataset consists of six interconnected tables:

| Table        | Description                           |
| ------------ | ------------------------------------- |
| users        | Customer demographic information      |
| products     | Product catalog and inventory details |
| sessions     | Website visit information             |
| interactions | Customer browsing behavior            |
| purchases    | Transaction records                   |
| reviews      | Customer product reviews              |

### Dataset Summary

* 10,000 Customers
* 1,000 Products
* 19,315 Sessions
* 100,000 Customer Interactions
* 1,440 Orders
* $129,511 Total Revenue

---

## Technology Stack

### Programming & Analytics

* Python
* Pandas
* NumPy
* Scikit-Learn
* NLTK

### Data Visualization

* Matplotlib
* Power BI

### Database

* SQLite
* SQL

### Machine Learning

* Random Forest Classifier

### Development Environment

* VS Code
* Jupyter Notebook
* GitHub

---

## Project Workflow

### Phase 1: Data Audit

* Dataset profiling
* Missing value analysis
* Duplicate record detection
* Dataset structure assessment

### Phase 2: Data Integrity Validation

* Primary key validation
* Foreign key relationship checks
* Referential integrity testing

### Phase 3: Data Cleaning

* Missing value treatment
* Feature engineering
* Dataset standardization
* Export of cleaned datasets

### Phase 4: Exploratory Data Analysis

* Revenue analysis
* Customer segmentation
* Product performance analysis
* Conversion analysis
* Marketing channel performance

### Phase 5: AI Review Intelligence

Natural Language Processing was applied to customer reviews to classify sentiment and identify recurring themes.

Outputs included:

* Positive sentiment analysis
* Negative sentiment analysis
* Review word clouds
* Customer feedback trends

### Phase 6: Purchase Prediction

A machine learning model was developed to predict purchase likelihood using customer interaction behavior.

Model:

* Random Forest Classifier

Performance:

* Accuracy: ~90%

### Phase 7: SQL Analytics

Business-focused SQL queries were developed to analyze:

* Revenue by category
* Revenue by brand
* Customer segmentation
* Traffic source performance
* Conversion funnel analysis
* Product performance

### Phase 8: Power BI Dashboard Development

An interactive dashboard was created consisting of:

#### Executive Overview

* Revenue KPIs
* Customer KPIs
* Conversion metrics
* Revenue by category
* Revenue by brand

![visuals\Powerbi_ss\Screenshot 2026-06-09 202309.png](<visuals/Powerbi_ss/Screenshot 2026-06-09 202330.png>)

#### Customer Intelligence

* Revenue by age group
* Revenue by income level
* Revenue per loyalty tier
* Average order value

![visuals\Powerbi_ss\Screenshot 2026-06-09 202320.png](<visuals/Powerbi_ss/Screenshot 2026-06-09 202330.png>)

#### Marketing & Product Performance

* Conversion by traffic source
* Conversion by device
* Product engagement analysis
* Product revenue analysis

![alt text](image.png)

---

## Key Business Insights

### Revenue Drivers

* Electronics generated the highest revenue.
* Sports & Outdoors was the second-largest revenue contributor.

### Customer Segments

* Customers aged 36–50 generated the highest revenue.
* High-income customers contributed the largest share of revenue.
* Platinum loyalty customers delivered the highest revenue per customer.

### Marketing Performance

* Display advertising generated the highest conversion rate.
* Mobile devices slightly outperformed desktop and tablet users.

### Product Performance

* Significant differences were observed between product views and product revenue, highlighting opportunities for conversion optimization.

---

## Project Structure

AI-Ecommerce-Customer-Intelligence/

├── data/

├── database/

├── notebooks/

│ ├── 01_data_audit.ipynb

│ ├── 02_data_integrity.ipynb

│ ├── 03_data_cleaning.ipynb

│ ├── 04_eda.ipynb

│ ├── 05_ai_review_intelligence.ipynb

│ ├── 06_purchase_prediction.ipynb

│ └── 07_create_database.ipynb

├── sql/

├── powerbi/

├── visuals/

├── README.md

└── requirements.txt

---

## Future Enhancements

* Recommendation engine development
* Customer churn prediction
* Product demand forecasting
* Real-time dashboard integration
* Deployment using Streamlit
* Cloud-based data pipeline implementation

---

## Author

Aakash Band

Data Analyst | SQL | Python | Power BI | Machine Learning
