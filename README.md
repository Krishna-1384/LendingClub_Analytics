# LendingClub – Loan Portfolio & Recovery Analytics

![Python](https://img.shields.io/badge/Python-3776AB?logo=python&logoColor=white)
![Pandas](https://img.shields.io/badge/Pandas-150458?logo=pandas&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?logo=postgresql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?logo=powerbi&logoColor=black)
![SQL](https://img.shields.io/badge/SQL-Analytics-blue)
![Status](https://img.shields.io/badge/Project-Completed-success)

## Project Overview

An end-to-end financial data analytics project analyzing over 2.26 million historical LendingClub loan records to evaluate loan portfolio performance, credit risk, borrower behavior, repayment patterns, and debt recovery effectiveness.

The project demonstrates a complete data analytics workflow, from raw data extraction and cleaning to automated ETL, PostgreSQL integration, advanced SQL analysis, dimensional data modelling, interactive Power BI dashboards, and actionable business recommendations.

## Project Highlights

| Metric | Result |
|---|---:|
| Loans Analyzed | 2,260,668 |
| Total Funded Amount | $34.00 Billion |
| Total Payments | $27.31 Billion |
| Outstanding Principal | $9.51 Billion |
| Average Interest Rate | 13.09% |
| Charge-off Rate | 11.88% |
| Total Recoveries | $324.81 Million |
| Net Principal Loss | $2.73 Billion |
| Interactive Dashboard Pages | 3 |
| Data Retention | 99.9985% |

## Table of Contents

- [Business Objectives](#business-objectives)
- [Dataset Information](#dataset-information)
- [Tools and Technologies](#tools-and-technologies)
- [Project Architecture](#project-architecture)
- [Project Structure](#project-structure)
- [Data Processing](#data-processing)
- [Automated ETL Pipeline](#automated-etl-pipeline)
- [PostgreSQL and SQL Analysis](#postgresql-and-sql-analysis)
- [Star Schema Data Modelling](#star-schema-data-modelling)
- [Power BI Dashboards](#power-bi-dashboards)
- [Data Validation](#data-validation)
- [Key Business Insights](#key-business-insights)
- [Business Recommendations](#business-recommendations)
- [How to Run the Project](#how-to-run-the-project)
- [Documentation](#documentation)
- [Project Status](#project-status)
- [Limitations](#limitations)
- [Future Enhancements](#future-enhancements)

## Business Objectives

- Evaluate overall loan portfolio performance.
- Identify high-risk borrower segments.
- Analyze charge-off rates across loan grades.
- Understand borrower income and credit score patterns.
- Evaluate debt recovery and collection effectiveness.
- Analyze historical lending and funding trends.
- Develop actionable, data-driven business recommendations.

## Dataset Information

| Attribute | Details |
|---|---|
| Source | LendingClub Historical Loan Dataset |
| Dataset Name | accepted_2007_to_2018Q4 |
| Period | 2007–2018 Q4 |
| Raw Records | 2,260,701 |
| Raw Columns | 151 |
| Cleaned Records | 2,260,668 |
| Final Columns | 35 |
| Selected Source Columns | 27 |
| Engineered Features | 8 |
| Invalid Records Removed | 33 |
| Duplicate Rows Removed | 0 |
| Column Reduction | 76.82% |
| Data Retention | 99.9985% |

The dataset contains historical accepted loan applications, borrower characteristics, credit information, loan performance, repayment history, and recovery-related financial information.

The raw dataset is excluded from this repository due to its size. Users must obtain the dataset separately and comply with its applicable usage and redistribution terms.

## Tools and Technologies

| Technology | Purpose |
|---|---|
| Python | Data processing and ETL automation |
| Pandas | Data cleaning and feature engineering |
| Jupyter Notebook | Exploratory data analysis |
| PostgreSQL | Relational database management |
| SQL | Financial and credit risk analysis |
| SQLAlchemy | Python–PostgreSQL integration |
| Psycopg2 | PostgreSQL database driver |
| Python-dotenv | Environment-based credential management |
| Power BI | Interactive business intelligence dashboards |
| DAX | Calculated measures and financial KPIs |
| Git and GitHub | Version control |
| Git LFS | Large Power BI file management |
| VS Code | Development environment |

## Project Architecture

```mermaid
flowchart TD
    A[Raw LendingClub Dataset] --> B[Python Extraction]
    B --> C[Data Cleaning and Transformation]
    C --> D[Feature Engineering]
    D --> E[PostgreSQL Staging Table]
    D --> F[Analytical Loans Table]
    E --> G[Data Reconciliation]
    F --> G
    F --> H[Star Schema]
    H --> I[SQL Analysis and Views]
    H --> J[Power BI Data Model]
    J --> K[DAX Measures]
    K --> L[Interactive Dashboards]
    I --> M[KPI Validation]
    L --> M
    M --> N[Business Insights and Recommendations]
```

## Project Structure

```text
LendingClub_Analytics/
│
├── ETL/
│   ├── extract.py
│   ├── transform.py
│   ├── load.py
│   └── pipeline.py
│
├── notebooks/
│   └── 01_data_exploration.ipynb
│
├── sql/
│   ├── 01_create_table.sql
│   ├── 02_portfolio_analysis.sql
│   ├── 03_credit_risk_analysis.sql
│   ├── 04_recovery_analysis.sql
│   ├── 05_advanced_analysis.sql
│   ├── 06_views.sql
│   └── 07_star_schema.sql
│
├── powerbi/
│   └── LendingClub_Analytics_Recovered.pbix
│
├── screenshots/
│   ├── 01_portfolio_overview.png
│   ├── 02_credit_risk_analysis.png
│   └── 03_recovery_loss_analysis.png
│
├── documentation/
│   ├── business_insights.md
│   ├── data_dictionary.md
│   └── dax_measures.md
│
├── .gitattributes
├── .gitignore
├── requirements.txt
└── README.md
```

Raw datasets and local database credentials are excluded from version control.

## Data Processing

### 1. Exploratory Data Analysis

Performed initial dataset exploration using Python and Pandas.

Key activities:

- Dataset structure and dimensionality analysis.
- Missing value identification.
- Duplicate record detection.
- Data type inspection.
- Loan status distribution analysis.
- Relevant financial attribute selection.

### 2. Data Cleaning and Transformation

Transformed the raw dataset into an analysis-ready dataset.

- Selected 27 relevant source columns from 151 columns.
- Removed 33 records with missing critical loan information.
- Handled missing employment information.
- Checked duplicate records.
- Converted loan terms into numerical values.
- Standardized date formats.
- Validated loan ID uniqueness.
- Retained 2,260,668 cleaned loan records.

### 3. Feature Engineering

Created eight analytical features to support financial and credit risk analysis.

| Feature | Description |
|---|---|
| loan_year | Loan issuance year |
| loan_month | Loan issuance month |
| income_category | Borrower income segmentation |
| credit_score | Average of lower and upper FICO scores |
| loan_income_ratio | Loan amount relative to annual income |
| loan_category | Grouped loan performance status |
| principal_repaid_pct | Percentage of funded principal repaid |
| net_recovery | Gross recoveries minus collection fees |

## Automated ETL Pipeline

Developed a modular Python-based Extract, Transform, and Load pipeline to automate data processing and PostgreSQL integration.

### Extract — extract.py

- Reads the historical LendingClub CSV dataset.
- Reports raw dataset dimensions.
- Returns a Pandas DataFrame.

### Transform — transform.py

- Selects relevant source columns.
- Handles missing critical values.
- Checks duplicate records.
- Converts data types and dates.
- Generates eight analytical features.
- Validates loan ID uniqueness.

### Load — load.py

- Establishes a PostgreSQL connection using SQLAlchemy.
- Retrieves credentials from environment variables.
- Loads data in batches of 10,000 records.
- Uses database transactions.
- Validates the number of loaded records.
- Releases database connection resources.

### Pipeline — pipeline.py

Orchestrates extraction, transformation, and loading through a single Python command.

### ETL Results

| Metric | Result |
|---|---|
| Extracted Records | 2,260,701 |
| Transformed Records | 2,260,668 |
| Final Columns | 35 |
| Loading Method | Batch Loading |
| Batch Size | 10,000 |
| Destination Table | public.loans_staging |
| Pipeline Status | Completed |

The automated pipeline loads data into a separate staging table to protect the existing analytical tables, SQL views, and star schema.

## PostgreSQL and SQL Analysis

Loaded the cleaned dataset into PostgreSQL to support structured financial analysis.

Database name: `lendingclub_analytics`

### Loan Portfolio Analysis

- Total loan count and funded amount.
- Average loan amount and interest rate.
- Total principal repaid.
- Total interest received.
- Outstanding principal.
- Loan distribution by grade, purpose, and status.
- Historical lending trends.

### Credit Risk Analysis

- Charge-off rates by loan grade.
- Charge-off rates by income category.
- Credit score segmentation.
- Loan performance by borrower characteristics.
- Risk distribution across loan purposes.
- Debt-to-income ratio analysis.

### Recovery and Loss Analysis

- Total recoveries.
- Collection recovery fees.
- Net recoveries.
- Charged-off loan counts.
- Gross principal loss.
- Net principal loss.
- Recovery performance by loan grade.

### Advanced SQL Techniques

- Aggregate functions.
- CASE expressions.
- Conditional aggregation.
- GROUP BY and HAVING.
- Common Table Expressions (CTEs).
- Subqueries.
- Joins.
- Window functions.
- RANK().
- LAG().
- PARTITION BY.
- Running totals.
- Percentage contribution.
- Year-over-year growth analysis.

### SQL Views

Created reusable analytical views to simplify reporting and reduce repetitive SQL query logic.

These views support portfolio, credit risk, and recovery analysis.

## Star Schema Data Modelling

Implemented a dimensional data model using fact and dimension tables.

The central fact table stores quantitative loan performance metrics, while dimension tables provide descriptive attributes for analytical filtering.

Key model components include:

- fact_loans
- dim_grade
- dim_status
- dim_date
- dim_state

### Benefits

- Simplified analytical queries.
- Structured table relationships.
- Reduced repetition of descriptive attributes.
- Consistent filtering and aggregation.
- Improved compatibility with Power BI.
- Reusable DAX measures across dashboard pages.

## Power BI Dashboards

Developed three interactive Power BI dashboard pages to visualize financial performance, credit risk, and recovery effectiveness.

The dashboards use dimensional data modelling, DAX measures, interactive slicers, and cross-filtering.

### Dashboard 1 — Portfolio Overview

![Portfolio Overview](screenshots/01_portfolio_overview.png)

Provides a high-level overview of lending activity, repayment performance, and portfolio exposure.

| KPI | Result |
|---|---:|
| Total Loans | 2,260,668 |
| Total Funded Amount | $34.00B |
| Total Payments | $27.31B |
| Average Interest Rate | 13.09% |
| Charge-off Rate | 11.88% |
| Outstanding Principal | $9.51B |

### Dashboard 2 — Credit Risk Analysis

![Credit Risk Analysis](screenshots/02_credit_risk_analysis.png)

Evaluates historical loan performance and borrower risk characteristics.

| KPI | Result |
|---|---:|
| Total Loans | 2,260,668 |
| Charged Off Loans | Approximately 269K |
| Average DTI | 18.82 |
| Average Credit Score | 700.59 |
| Charge-off Rate | 11.88% |
| Average Interest Rate | 13.09% |

#### Charge-off Rate by Loan Grade

| Loan Grade | Charge-off Rate |
|---|---:|
| A | 3.28% |
| B | 7.92% |
| C | 13.18% |
| D | 18.82% |
| E | 26.57% |
| F | 34.67% |
| G | 37.48% |

The observed charge-off rate increases substantially as loan grades deteriorate.

### Dashboard 3 — Recovery & Loss Analysis

![Recovery and Loss Analysis](screenshots/03_recovery_loss_analysis.png)

Evaluates post-charge-off recovery performance, collection expenses, and principal losses.

| KPI | Result |
|---|---:|
| Charged Off Loans | Approximately 269K |
| Charged Off Funded Amount | $4.18B |
| Total Recoveries | $324.81M |
| Collection Fees | $54.12M |
| Recovery Rate | 10.83% |
| Net Principal Loss | $2.73B |

#### Recovery Rate by Loan Grade

| Loan Grade | Recovery Rate |
|---|---:|
| A | 10.03% |
| B | 10.41% |
| C | 10.66% |
| D | 10.79% |
| E | 11.30% |
| F | 11.59% |
| G | 11.32% |

### Financial Metric Definitions

**Charge-off Rate**

```text
Charged Off Loans / Total Loans × 100
```

**Gross Principal Loss**

```text
Charged Off Funded Amount - Principal Repaid
```

**Net Recovery**

```text
Total Recoveries - Collection Recovery Fees
```

**Recovery Rate**

```text
Total Recoveries / Gross Principal Loss × 100
```

**Net Principal Loss**

```text
Gross Principal Loss - Net Recovery
```

Recovery and principal loss calculations are evaluated for charged-off loans.

The charge-off rate represents the observed proportion of loans with the exact Charged Off status, rather than a predictive probability of default.

## Data Validation

### ETL Data Quality Checks

Performed data quality and reconciliation checks to evaluate consistency between the analytical dataset and automated ETL output.

- Total record count comparison.
- Financial KPI reconciliation.
- Duplicate loan ID detection.
- Missing critical value checks.
- Loan status distribution comparison.
- Staging table row count validation.

### SQL–Power BI Reconciliation

Validated dashboard KPIs against independent PostgreSQL queries.

| Validation Area | Result |
|---|---|
| Portfolio Overview — 6 KPI cards | Passed |
| Credit Risk Analysis — 6 KPI cards | Passed |
| Recovery & Loss Analysis — 6 KPI cards | Passed |
| Charge-off Rates by Grade | Passed |
| Recovery Rates by Grade | Passed |
| Dashboard Slicer Functionality | Passed |

All 18 dashboard KPI cards were reconciled at their displayed precision, including repeated metrics across dashboard pages.

Full record-level reconciliation and automated regression testing remain potential future enhancements.

## Key Business Insights

### 1. Significant Outstanding Credit Exposure

Approximately $9.51 billion of the original $34 billion funded amount remains outstanding at the dataset snapshot.

This represents approximately 28% of the original funded amount.

### 2. Lower Loan Grades Exhibit Higher Credit Risk

The observed charge-off rate increases from 3.28% for Grade A loans to 37.48% for Grade G loans.

Grade G exhibits approximately 11.43 times the charge-off rate of Grade A.

### 3. Limited Post-Charge-off Recovery

The overall recovery rate is approximately 10.83%, while net principal losses amount to approximately $2.73 billion.

This highlights the importance of managing credit risk before loans reach charge-off status.

### 4. Collection Costs Reduce Recovery Effectiveness

Total recoveries amount to $324.81 million, while collection fees amount to $54.12 million.

Net recovery after collection fees is approximately $270.69 million.

Collection fees consume approximately 16.66% of gross recovered funds.

### 5. Recovery Rates Remain Relatively Stable Across Grades

While charge-off rates increase substantially from Grade A to Grade G, recovery rates remain within a relatively narrow range of approximately 10% to 12%.

Higher-risk loan grades do not demonstrate proportionally higher recovery rates.

## Business Recommendations

| Business Area | Recommendation |
|---|---|
| Credit Underwriting | Review underwriting criteria for higher-risk loan grades. |
| Risk Monitoring | Monitor outstanding balances by grade, delinquency status, and origination cohort. |
| Risk-Based Pricing | Evaluate whether interest income adequately compensates for credit losses. |
| Early Intervention | Investigate early delinquency detection and proactive borrower communication. |
| Collection Strategy | Evaluate collection effectiveness using net recovery rather than gross recovery alone. |
| Portfolio Management | Monitor concentration and exposure across borrower risk segments. |
| Performance Reporting | Track credit risk, recovery performance, and principal losses through consistent KPIs. |

These recommendations are based on descriptive historical analysis and require further evaluation before operational implementation.

## How to Run the Project

### 1. Clone the Repository

```bash
git clone https://github.com/Krishna-1384/LendingClub_Analytics.git
cd LendingClub_Analytics
```

### 2. Create a Python Virtual Environment

```bash
python -m venv .venv
```

Activate the environment on Windows:

```cmd
.venv\Scripts\activate
```

### 3. Install Dependencies

```bash
python -m pip install -r requirements.txt
```

The core Python dependencies include:

- pandas
- sqlalchemy
- psycopg2-binary
- python-dotenv
- jupyter

### 4. Prepare the Dataset

Obtain the historical LendingClub accepted loans dataset covering 2007 through 2018 Q4.

Create a local `data` directory and place the dataset inside it.

```text
data/accepted_2007_to_2018Q4.csv
```

The raw dataset is not included in this repository.

### 5. Configure PostgreSQL

Create a PostgreSQL database named:

```text
lendingclub_analytics
```

Create a local `.env` file in the project root directory.

```env
DB_HOST=localhost
DB_PORT=5432
DB_NAME=lendingclub_analytics
DB_USER=postgres
DB_PASSWORD=your_password
```

Never commit actual database credentials to GitHub.

### 6. Run the ETL Pipeline

```bash
python ETL/pipeline.py
```

### 7. Verify the Loaded Data

```sql
SELECT COUNT(*)
FROM public.loans_staging;
```

Expected result for the original dataset:

```text
2260668
```

### 8. Initialize the Analytical Database

The automated ETL pipeline creates the staging table only.

To reproduce the existing analytical database:

- Prepare the cleaned dataset using the notebook.
- Initialize the original loans table using the SQL setup script.
- Import the cleaned dataset into the analytical table.
- Execute the remaining SQL scripts in numerical order after their required tables have been populated.
- Create the SQL views and star schema.

### 9. Open the Power BI Dashboard

The Power BI project file is managed using Git Large File Storage (Git LFS).

Install Git LFS if required:

```bash
git lfs install
git lfs pull
```

Open the following file using Microsoft Power BI Desktop:

```text
powerbi/LendingClub_Analytics_Recovered.pbix
```

Update the PostgreSQL connection settings and credentials if required before refreshing the data.

The dashboard screenshots are available in the screenshots directory for viewing without Power BI Desktop.

## Documentation

Additional project documentation is available below:

- [Business Insights and Recommendations](documentation/business_insights.md)
- [Data Dictionary](documentation/data_dictionary.md)
- [DAX Measures](documentation/dax_measures.md)

## Project Status

- [x] Dataset exploration
- [x] Data cleaning and preprocessing
- [x] Feature engineering
- [x] PostgreSQL integration
- [x] Loan portfolio analysis
- [x] Credit risk analysis
- [x] Recovery analysis
- [x] Advanced SQL analysis
- [x] SQL views
- [x] Star schema data modelling
- [x] Automated ETL pipeline
- [x] Basic data reconciliation
- [x] Power BI Portfolio Overview dashboard
- [x] Power BI Credit Risk Analysis dashboard
- [x] Power BI Recovery and Loss Analysis dashboard
- [x] DAX measures and financial KPIs
- [x] Dashboard functional testing
- [x] SQL–Power BI KPI validation
- [x] Business insights and recommendations
- [x] Project documentation

## Limitations

- The analysis uses historical accepted loan data covering 2007–2018 Q4.
- The dataset does not represent LendingClub's current financial position.
- Observed charge-off rates are not predictive probabilities of default.
- Active loans and differences in loan maturity may influence observed charge-off rates.
- The exact Charged Off status excludes legacy non-policy charge-off categories.
- Historical relationships do not establish causation.
- Higher charge-off rates do not independently establish lower profitability.
- Net principal loss does not represent total business profitability.
- KPI reconciliation is performed at dashboard display precision.
- Full record-level reconciliation has not been implemented.

## Future Enhancements

- Implement incremental ETL data loading.
- Optimize extraction using selective column loading.
- Implement structured ETL logging.
- Add automated data quality tests.
- Perform full record-level reconciliation.
- Develop vintage-based credit risk analysis.
- Analyze risk-adjusted profitability.
- Implement loan default prediction models.
- Develop automated dashboard refresh workflows.
- Improve dependency reproducibility and environment configuration.

## Skills Demonstrated

`Python` `Pandas` `SQL` `PostgreSQL` `Power BI` `DAX`
`ETL` `Data Cleaning` `Feature Engineering`
`Exploratory Data Analysis` `Financial Analytics`
`Credit Risk Analysis` `Recovery Analytics`
`Window Functions` `Data Modelling` `Star Schema`
`Data Validation` `Dashboard Development`
`Business Intelligence` `Data Visualization`
`Business Recommendations` `Git` `GitHub` `Git LFS`

## Author

**Krishna Gond**

Aspiring Data Analyst | Python | SQL | PostgreSQL | Power BI

GitHub: [Krishna-1384](https://github.com/Krishna-1384)

## Disclaimer

This project is developed for educational and portfolio purposes using historical LendingClub loan data.

The analysis does not represent current LendingClub financial performance or constitute financial advice.
