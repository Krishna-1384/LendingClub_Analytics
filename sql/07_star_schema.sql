-- =====================================================
-- LendingClub Loan Portfolio & Recovery Analytics
-- Star Schema and Dimensional Modelling
-- =====================================================

BEGIN;

-- =====================================================
-- 1. GRADE DIMENSION
-- =====================================================

CREATE TABLE IF NOT EXISTS dim_grade (
    grade_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    grade VARCHAR(5) NOT NULL,
    sub_grade VARCHAR(5) NOT NULL,
    UNIQUE (grade, sub_grade)
);

INSERT INTO dim_grade (grade, sub_grade)
SELECT DISTINCT grade, sub_grade
FROM loans
ORDER BY grade, sub_grade
ON CONFLICT (grade, sub_grade) DO NOTHING;


-- =====================================================
-- 2. PURPOSE DIMENSION
-- =====================================================

CREATE TABLE IF NOT EXISTS dim_purpose (
    purpose_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    purpose VARCHAR(100) NOT NULL UNIQUE
);

INSERT INTO dim_purpose (purpose)
SELECT DISTINCT purpose
FROM loans
ORDER BY purpose
ON CONFLICT (purpose) DO NOTHING;


-- =====================================================
-- 3. STATE DIMENSION
-- =====================================================

CREATE TABLE IF NOT EXISTS dim_state (
    state_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    addr_state VARCHAR(10) NOT NULL UNIQUE
);

INSERT INTO dim_state (addr_state)
SELECT DISTINCT addr_state
FROM loans
ORDER BY addr_state
ON CONFLICT (addr_state) DO NOTHING;


-- =====================================================
-- 4. LOAN STATUS DIMENSION
-- =====================================================

CREATE TABLE IF NOT EXISTS dim_status (
    status_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    loan_status VARCHAR(100) NOT NULL UNIQUE
);

INSERT INTO dim_status (loan_status)
SELECT DISTINCT loan_status
FROM loans
ORDER BY loan_status
ON CONFLICT (loan_status) DO NOTHING;


-- =====================================================
-- 5. DATE DIMENSION
-- =====================================================

CREATE TABLE IF NOT EXISTS dim_date (
    date_id DATE PRIMARY KEY,
    loan_year INTEGER NOT NULL,
    loan_month INTEGER NOT NULL,
    month_name VARCHAR(15) NOT NULL,
    quarter INTEGER NOT NULL
);

INSERT INTO dim_date (
    date_id,
    loan_year,
    loan_month,
    month_name,
    quarter
)
SELECT calendar_date::DATE,
       EXTRACT(YEAR FROM calendar_date)::INTEGER,
       EXTRACT(MONTH FROM calendar_date)::INTEGER,
       TO_CHAR(calendar_date, 'FMMonth'),
       EXTRACT(QUARTER FROM calendar_date)::INTEGER
FROM (
    SELECT GENERATE_SERIES(
        DATE_TRUNC('year', MIN(issue_d)),
        DATE_TRUNC('year', MAX(issue_d))
            + INTERVAL '1 year' - INTERVAL '1 day',
        INTERVAL '1 day'
    ) AS calendar_date
    FROM loans
) AS calendar
ON CONFLICT (date_id) DO NOTHING;


-- =====================================================
-- 6. CREATE FACT TABLE
-- Grain: One row per loan
-- =====================================================

CREATE TABLE IF NOT EXISTS fact_loans (

    loan_id TEXT PRIMARY KEY,

    -- Foreign Keys
    grade_id INTEGER NOT NULL REFERENCES dim_grade(grade_id),
    purpose_id INTEGER NOT NULL REFERENCES dim_purpose(purpose_id),
    state_id INTEGER NOT NULL REFERENCES dim_state(state_id),
    status_id INTEGER NOT NULL REFERENCES dim_status(status_id),
    date_id DATE NOT NULL REFERENCES dim_date(date_id),

    -- Loan Details
    loan_amnt NUMERIC,
    funded_amnt NUMERIC,
    term INTEGER,
    int_rate NUMERIC,
    installment NUMERIC,

    -- Borrower Details
    emp_length VARCHAR(30),
    home_ownership VARCHAR(30),
    annual_inc NUMERIC,
    dti NUMERIC,
    delinq_2yrs NUMERIC,
    fico_range_low NUMERIC,
    fico_range_high NUMERIC,

    -- Repayment Details
    out_prncp NUMERIC,
    total_pymnt NUMERIC,
    total_rec_prncp NUMERIC,
    total_rec_int NUMERIC,
    last_pymnt_d DATE,
    last_pymnt_amnt NUMERIC,

    -- Recovery Details
    recoveries NUMERIC,
    collection_recovery_fee NUMERIC,

    -- Engineered Features
    income_category VARCHAR(30),
    credit_score NUMERIC,
    loan_income_ratio NUMERIC,
    loan_category VARCHAR(30),
    principal_repaid_pct NUMERIC,
    net_recovery NUMERIC
);


-- =====================================================
-- 7. POPULATE FACT TABLE
-- =====================================================

INSERT INTO fact_loans (
    loan_id,
    grade_id,
    purpose_id,
    state_id,
    status_id,
    date_id,
    loan_amnt,
    funded_amnt,
    term,
    int_rate,
    installment,
    emp_length,
    home_ownership,
    annual_inc,
    dti,
    delinq_2yrs,
    fico_range_low,
    fico_range_high,
    out_prncp,
    total_pymnt,
    total_rec_prncp,
    total_rec_int,
    last_pymnt_d,
    last_pymnt_amnt,
    recoveries,
    collection_recovery_fee,
    income_category,
    credit_score,
    loan_income_ratio,
    loan_category,
    principal_repaid_pct,
    net_recovery
)
SELECT
    l.id,
    g.grade_id,
    p.purpose_id,
    s.state_id,
    st.status_id,
    d.date_id,
    l.loan_amnt,
    l.funded_amnt,
    l.term,
    l.int_rate,
    l.installment,
    l.emp_length,
    l.home_ownership,
    l.annual_inc,
    l.dti,
    l.delinq_2yrs,
    l.fico_range_low,
    l.fico_range_high,
    l.out_prncp,
    l.total_pymnt,
    l.total_rec_prncp,
    l.total_rec_int,
    l.last_pymnt_d,
    l.last_pymnt_amnt,
    l.recoveries,
    l.collection_recovery_fee,
    l.income_category,
    l.credit_score,
    l.loan_income_ratio,
    l.loan_category,
    l.principal_repaid_pct,
    l.net_recovery

FROM loans AS l

LEFT JOIN dim_grade AS g
    ON l.grade = g.grade
    AND l.sub_grade = g.sub_grade

LEFT JOIN dim_purpose AS p
    ON l.purpose = p.purpose

LEFT JOIN dim_state AS s
    ON l.addr_state = s.addr_state

LEFT JOIN dim_status AS st
    ON l.loan_status = st.loan_status

LEFT JOIN dim_date AS d
    ON l.issue_d = d.date_id

ON CONFLICT (loan_id) DO NOTHING;

COMMIT;


-- =====================================================
-- 8. DATA VALIDATION
-- =====================================================

-- Verify dimension tables

SELECT * FROM dim_grade ORDER BY grade, sub_grade;

SELECT * FROM dim_purpose ORDER BY purpose_id;

SELECT * FROM dim_state ORDER BY state_id;

SELECT * FROM dim_status ORDER BY status_id;

SELECT * FROM dim_date ORDER BY date_id;


-- Compare record counts

SELECT
    (SELECT COUNT(*) FROM loans) AS original_rows,
    (SELECT COUNT(*) FROM fact_loans) AS fact_rows;


-- Compare total funded amount

SELECT
    (SELECT SUM(funded_amnt) FROM loans) AS original_funding,
    (SELECT SUM(funded_amnt) FROM fact_loans) AS fact_funding;


-- Check for duplicate loan IDs

SELECT loan_id, COUNT(*)
FROM fact_loans
GROUP BY loan_id
HAVING COUNT(*) > 1;


-- =====================================================
-- 9. STAR SCHEMA ANALYSIS
-- =====================================================

-- Grade-wise loan portfolio

SELECT g.grade,
       COUNT(*) AS total_loans,
       SUM(f.funded_amnt) AS total_funding,
       ROUND(AVG(f.int_rate), 2) AS avg_interest_rate
FROM fact_loans AS f
JOIN dim_grade AS g
    ON f.grade_id = g.grade_id
GROUP BY g.grade
ORDER BY g.grade;


-- Purpose-wise funding

SELECT p.purpose,
       COUNT(*) AS total_loans,
       SUM(f.funded_amnt) AS total_funding
FROM fact_loans AS f
JOIN dim_purpose AS p
    ON f.purpose_id = p.purpose_id
GROUP BY p.purpose
ORDER BY total_funding DESC;


-- Year-wise portfolio analysis

SELECT d.loan_year,
       COUNT(*) AS total_loans,
       SUM(f.funded_amnt) AS total_funding
FROM fact_loans AS f
JOIN dim_date AS d
    ON f.date_id = d.date_id
GROUP BY d.loan_year
ORDER BY d.loan_year;