-- ============================================
-- LENDINGCLUB CREDIT RISK ANALYSIS
-- ============================================

-- Q11. Overall charge-off rate
WITH loan_summary AS (
    SELECT COUNT(*) AS total_loans,
           SUM(CASE
               WHEN loan_status LIKE '%Charged Off' THEN 1
               ELSE 0
           END) AS charged_off_loans
    FROM loans
)
SELECT *,
       ROUND(100.0 * charged_off_loans / total_loans, 2)
           AS charge_off_rate
FROM loan_summary;


-- Q12. Total loans by credit grade
SELECT grade,
       COUNT(*) AS total_loans
FROM loans
GROUP BY grade
ORDER BY grade;


-- Q13. Average interest rate by credit grade
SELECT grade,
       ROUND(AVG(int_rate), 2) AS average_interest_rate,
       COUNT(*) AS total_loans
FROM loans
GROUP BY grade
ORDER BY grade;


-- Q14. Charge-off rate by credit grade
WITH loan_summary AS (
    SELECT grade,
           COUNT(*) AS total_loans,
           SUM(CASE
               WHEN loan_status LIKE '%Charged Off' THEN 1
               ELSE 0
           END) AS charged_off_loans
    FROM loans
    GROUP BY grade
)
SELECT *,
       ROUND(100.0 * charged_off_loans / total_loans, 2)
           AS charge_off_rate
FROM loan_summary
ORDER BY grade;


-- Q15. Charge-off rate by income category
WITH loan_summary AS (
    SELECT income_category,
           COUNT(*) AS total_loans,
           SUM(CASE
               WHEN loan_status LIKE '%Charged Off' THEN 1
               ELSE 0
           END) AS charged_off_loans
    FROM loans
    GROUP BY income_category
)
SELECT *,
       ROUND(100.0 * charged_off_loans / total_loans, 2)
           AS charge_off_rate
FROM loan_summary
ORDER BY charge_off_rate DESC;


-- Q16. Charge-off rate by loan term
WITH loan_summary AS (
    SELECT term,
           COUNT(*) AS total_loans,
           SUM(CASE
               WHEN loan_status LIKE '%Charged Off' THEN 1
               ELSE 0
           END) AS charged_off_loans
    FROM loans
    GROUP BY term
)
SELECT *,
       ROUND(100.0 * charged_off_loans / total_loans, 2)
           AS charge_off_rate
FROM loan_summary
ORDER BY term;


-- Q17. Charge-off rate by loan purpose
WITH loan_summary AS (
    SELECT purpose,
           COUNT(*) AS total_loans,
           SUM(CASE
               WHEN loan_status LIKE '%Charged Off' THEN 1
               ELSE 0
           END) AS charged_off_loans
    FROM loans
    GROUP BY purpose
)
SELECT *,
       ROUND(100.0 * charged_off_loans / total_loans, 2)
           AS charge_off_rate
FROM loan_summary
ORDER BY charge_off_rate DESC;


-- Q18. Charge-off rate by US state
WITH loan_summary AS (
    SELECT addr_state,
           COUNT(*) AS total_loans,
           SUM(CASE
               WHEN loan_status LIKE '%Charged Off' THEN 1
               ELSE 0
           END) AS charged_off_loans
    FROM loans
    GROUP BY addr_state
)
SELECT *,
       ROUND(100.0 * charged_off_loans / total_loans, 2)
           AS charge_off_rate
FROM loan_summary
ORDER BY charge_off_rate DESC;
