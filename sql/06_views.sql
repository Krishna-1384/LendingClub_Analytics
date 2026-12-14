-- =====================================================
-- LendingClub Loan Portfolio & Recovery Analytics
-- Q30: Reusable SQL Views
-- =====================================================


-- 1. Portfolio Summary View

CREATE OR REPLACE VIEW vw_portfolio_summary AS
SELECT COUNT(*) AS total_loans,
       SUM(funded_amnt) AS total_funded_amount,
       ROUND(AVG(funded_amnt), 2) AS avg_loan_amount,
       ROUND(AVG(int_rate), 2) AS avg_interest_rate,
       SUM(out_prncp) AS outstanding_principal,
       SUM(total_rec_prncp) AS total_principal_repaid,
       SUM(total_rec_int) AS total_interest_received
FROM loans;


-- 2. Credit Risk Analysis View

CREATE OR REPLACE VIEW vw_credit_risk AS
SELECT grade,
       COUNT(*) AS total_loans,
       SUM(funded_amnt) AS total_funded_amount,
       ROUND(AVG(int_rate), 2) AS avg_interest_rate,
       COUNT(*) FILTER (
           WHERE loan_status LIKE '%Charged Off'
       ) AS charged_off_loans,
       ROUND(
           100.0 * COUNT(*) FILTER (
               WHERE loan_status LIKE '%Charged Off'
           ) / NULLIF(COUNT(*), 0), 2
       ) AS charge_off_rate
FROM loans
GROUP BY grade;


-- 3. Recovery Analysis View

CREATE OR REPLACE VIEW vw_recovery_analysis AS
SELECT grade,
       COUNT(*) AS charged_off_loans,
       ROUND(SUM(funded_amnt), 2)
           AS total_funded_amount,
       ROUND(SUM(funded_amnt - total_rec_prncp), 2)
           AS estimated_unpaid_principal,
       ROUND(SUM(recoveries), 2)
           AS total_recoveries,
       ROUND(SUM(collection_recovery_fee), 2)
           AS total_recovery_fees,
       ROUND(
           SUM(recoveries) - SUM(collection_recovery_fee), 2
       ) AS net_recovery
FROM loans
WHERE loan_status LIKE '%Charged Off'
GROUP BY grade;


-- 4. Yearly Performance View

CREATE OR REPLACE VIEW vw_yearly_performance AS
SELECT loan_year,
       COUNT(*) AS total_loans,
       SUM(funded_amnt) AS total_funded_amount,
       ROUND(AVG(funded_amnt), 2) AS avg_loan_amount,
       ROUND(AVG(int_rate), 2) AS avg_interest_rate,
       COUNT(*) FILTER (
           WHERE loan_status LIKE '%Charged Off'
       ) AS charged_off_loans,
       ROUND(
           100.0 * COUNT(*) FILTER (
               WHERE loan_status LIKE '%Charged Off'
           ) / NULLIF(COUNT(*), 0), 2
       ) AS charge_off_rate
FROM loans
GROUP BY loan_year;


-- =====================================================
-- Verify Created Views
-- =====================================================

SELECT * FROM vw_portfolio_summary;

SELECT * FROM vw_credit_risk
ORDER BY grade;

SELECT * FROM vw_recovery_analysis
ORDER BY grade;

SELECT * FROM vw_yearly_performance
ORDER BY loan_year;