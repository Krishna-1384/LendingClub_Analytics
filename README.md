
# LendingClub – Loan Portfolio & Recovery Analytics

## Project Overview

An end-to-end financial data analytics project analyzing over 
2.26 million historical LendingClub loan records to evaluate 
loan portfolio performance, credit risk, borrower behavior, 
repayment patterns, and debt recovery effectiveness.

The project demonstrates a complete data analytics workflow, 
including data cleaning, feature engineering, automated ETL, 
relational data modelling, advanced SQL analysis, and business 
intelligence reporting.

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

The dataset contains historical accepted loan applications,
borrower characteristics, credit information, loan performance,
repayment history, and recovery-related financial information.

## Tools and Technologies

| Technology | Purpose |
|---|---|
| Python | Data processing and ETL automation |
| Pandas | Data cleaning and feature engineering |
| Jupyter Notebook | Exploratory data analysis |
| PostgreSQL | Database management and SQL analysis |
| SQLAlchemy | Python–PostgreSQL integration |
| Psycopg2 | PostgreSQL database driver |
| Python-dotenv | Secure credential management |
| Power BI | Business intelligence reporting (planned) |
| Git and GitHub | Version control |
| VS Code | Development environment |

## Project Architecture

```mermaid
flowchart TD
    A[Raw LendingClub Dataset] --> B[Python Extraction]
    B --> C[Data Cleaning and Transformation]
    C --> D[Feature Engineering]
    D --> E[PostgreSQL Staging Table]
    E --> F[Data Reconciliation]
    G[Existing Analytical Loans Table] --> F
    G --> H[Star Schema]
    H --> I[SQL Analysis and Views]
    I --> J[Power BI - Planned]
    J --> K[Business Recommendations - Planned]
```

## Project Structure

```text
LendingClub_Analytics/
│
├── data/
│   ├── accepted_2007_to_2018Q4.csv
│   └── loans_cleaned.csv
│
├── notebooks/
│   └── 01_data_exploration.ipynb
│
├── ETL/
│   ├── extract.py
│   ├── transform.py
│   ├── load.py
│   └── pipeline.py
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
├── dashboard/
├── report/
├── .env
├── .gitignore
└── README.md
```

Raw datasets and database credentials are excluded from
version control.

## 1. Exploratory Data Analysis

Performed initial dataset exploration using Python and Pandas.

Key activities:

- Dataset structure and dimensionality analysis.
- Missing value identification.
- Duplicate record detection.
- Data type inspection.
- Loan status distribution analysis.
- Relevant financial attribute selection.

## 2. Data Cleaning and Transformation

Transformed the raw dataset into an analysis-ready dataset.

Key operations:

- Selected 27 relevant source columns from 151 columns.
- Removed records with missing critical loan information.
- Handled missing employment information.
- Checked and removed duplicate records.
- Converted loan terms into numerical values.
- Standardized date formats.
- Validated loan ID uniqueness.
- Retained 2,260,668 cleaned loan records.

## 3. Feature Engineering

Created eight analytical features to support financial
and credit risk analysis.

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

## 4. PostgreSQL Integration

Loaded the cleaned dataset into PostgreSQL to support
structured financial analysis.

Implemented:

- Relational database tables.
- Appropriate column data types.
- SQL-based financial aggregations.
- Reusable analytical views.
- Fact and dimension tables.
- Star schema data modelling.

Database name: `lendingclub_analytics`

## 5. Loan Portfolio Analysis

Analyzed overall lending activity and financial performance.

Key metrics:

- Total loan count.
- Total funded amount.
- Average loan amount.
- Average interest rate.
- Total principal repaid.
- Total interest received.
- Outstanding principal.
- Loan distribution by grade, purpose, and status.

## 6. Credit Risk Analysis

Evaluated borrower characteristics and loan performance
to identify potential credit risk patterns.

Analysis includes:

- Charge-off rates by loan grade.
- Charge-off rates by income category.
- Credit score segmentation.
- Loan performance by borrower characteristics.
- Risk distribution across loan purposes.
- Relationship between lending characteristics and loan outcomes.

Charge-off rates represent observed historical loan outcomes,
not predictive probabilities of default.

## 7. Recovery Analysis

Evaluated post-charge-off recovery and collection performance.

Key metrics:

- Total recoveries.
- Collection recovery fees.
- Net recoveries.
- Charged-off loan counts.
- Recovery performance by loan grade.

Net recovery calculation:

    Net Recovery = Recoveries - Collection Recovery Fees

## 8. Advanced SQL Analysis

Applied advanced SQL techniques to solve financial and
business analytics problems.

SQL concepts demonstrated:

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

## 9. SQL Views

Created reusable analytical views to simplify reporting
and reduce repetitive SQL query logic.

These views support portfolio, credit risk, and recovery
analysis and provide a foundation for business intelligence
reporting.

## 10. Star Schema Data Modelling

Implemented a dimensional data model using fact and
dimension tables.

The star schema separates quantitative loan performance
metrics from descriptive analytical attributes.

Benefits:

- Simplified analytical queries.
- Structured table relationships.
- Reduced repetition of descriptive attributes.
- Consistent filtering and aggregation.
- Improved compatibility with Power BI data modelling.

## 11. Automated ETL Pipeline

Developed a modular Python-based Extract, Transform,
and Load pipeline to automate data processing and
PostgreSQL integration.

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

Orchestrates extraction, transformation, and loading
through a single Python command.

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

The pipeline loads data into a separate staging table
to protect the existing analytical tables, SQL views,
and star schema.

## 12. Data Quality and Reconciliation

Performed basic data quality checks to validate the
automated ETL pipeline.

- Total record count comparison.
- Financial KPI reconciliation.
- Duplicate loan ID detection.
- Missing critical value checks.
- Loan status distribution comparison.
- Staging table row count validation.

These checks help verify consistency between the original
analytical dataset and the automated ETL output.

Full record-level reconciliation remains a potential
future enhancement.

## 13. How to Run the Project

### Clone the Repository

```bash
git clone https://github.com/Krishna-1384/LendingClub_Analytics.git
cd LendingClub_Analytics
```

### Install Python Dependencies

```bash
pip install pandas sqlalchemy psycopg2-binary python-dotenv jupyter
```

### Prepare the Dataset

Download the LendingClub accepted loans dataset covering
2007 through 2018 Q4.

Create a `data` directory and place the following file
inside it:

```text
data/accepted_2007_to_2018Q4.csv
```

### Configure PostgreSQL

Create a PostgreSQL database named:

```text
lendingclub_analytics
```

Create a `.env` file in the project root directory.

```env
DB_HOST=localhost
DB_PORT=5432
DB_NAME=lendingclub_analytics
DB_USER=postgres
DB_PASSWORD=your_password
```

Never commit actual database credentials to GitHub.

### Run the ETL Pipeline

```bash
python ETL/pipeline.py
```

### Verify the Loaded Data

```sql
SELECT COUNT(*)
FROM public.loans_staging;
```

Expected result for the original dataset:

```text
2260668
```

### Run the SQL Analysis

The ETL pipeline creates the staging table only.

To reproduce the existing analytical database, first
prepare the cleaned dataset using the notebook and
initialize the original `loans` table using the SQL
setup script and the appropriate data import process.

Execute the remaining SQL scripts in numerical order
after their required tables have been populated.

## 14. Power BI Dashboard

Status: Planned

The dashboard will consist of four analytical pages:

### Portfolio Overview

- Total loans and funded amount.
- Interest and principal repayment.
- Loan status distribution.
- Portfolio performance indicators.

### Credit Risk Analysis

- Charge-off rates.
- Risk by loan grade.
- Borrower income segmentation.
- Credit score analysis.

### Recovery Analysis

- Gross recoveries.
- Collection fees.
- Net recoveries.
- Recovery performance by loan grade.

### Lending Trends

- Annual and monthly lending trends.
- Year-over-year funding growth.
- Cumulative loan funding.

## 15. Project Status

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
- [ ] Power BI dashboard
- [ ] Final business insights
- [ ] Business recommendations
- [ ] Final analytical report

## 16. Future Enhancements

- Complete interactive Power BI dashboards.
- Optimize extraction using selective column loading.
- Implement structured ETL logging.
- Add automated data quality tests.
- Perform full record-level reconciliation.
- Implement incremental data loading.
- Add reproducible dependency management.
- Develop vintage-based credit risk analysis.

## Skills Demonstrated

`Python` `Pandas` `SQL` `PostgreSQL` `ETL`
`Data Cleaning` `Feature Engineering`
`Exploratory Data Analysis` `Financial Analytics`
`Credit Risk Analysis` `Recovery Analytics`
`Window Functions` `Data Modelling` `Star Schema`
`Data Validation` `Git` `GitHub`

## Author

**Krishna Gond**

Aspiring Data Analyst | Python | SQL | Power BI

GitHub: https://github.com/Krishna-1384

## Disclaimer

This project is developed for educational and portfolio
purposes using historical LendingClub loan data.

The analysis does not represent current LendingClub
financial performance or constitute financial advice.
