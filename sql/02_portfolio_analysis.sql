
-- ============================================
-- LENDINGCLUB LOAN PORTFOLIO ANALYSIS
-- Dataset: 2,260,668 historical loan records
-- ============================================

-- Q1. Total number of loans
SELECT COUNT(*) AS total_loans
FROM loans;


-- Q2. Total funded loan amount
SELECT SUM(funded_amnt) AS total_funded_amount
FROM loans;


-- Q3. Average funded loan amount
SELECT ROUND(AVG(funded_amnt), 2) AS average_funded_amount
FROM loans;


-- Q4. Average interest rate
SELECT ROUND(AVG(int_rate), 2) AS average_interest_rate
FROM loans;


-- Q5. Total outstanding principal
SELECT ROUND(SUM(out_prncp), 2) AS total_outstanding_principal
FROM loans;


-- Q6. Total principal repaid
SELECT ROUND(SUM(total_rec_prncp), 2) AS total_principal_repaid
FROM loans;


-- Q7. Loan status distribution
SELECT loan_status,
       COUNT(*) AS total_loans
FROM loans
GROUP BY loan_status
ORDER BY total_loans DESC;


-- Q8. Top five states by funded amount
SELECT addr_state,
       SUM(funded_amnt) AS total_funded_amount
FROM loans
GROUP BY addr_state
ORDER BY total_funded_amount DESC
LIMIT 5;


-- Q9. Yearly lending trends
SELECT loan_year,
       SUM(funded_amnt) AS total_funded_amount
FROM loans
GROUP BY loan_year
ORDER BY loan_year ASC;


-- Q10. Top five loan purposes
SELECT purpose,
       COUNT(*) AS total_loans
FROM loans
GROUP BY purpose
ORDER BY total_loans DESC
LIMIT 5;