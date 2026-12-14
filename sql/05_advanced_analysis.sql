-- Q24. Rank credit grades by funding

WITH summary AS (
    SELECT grade,
           SUM(funded_amnt) AS total_funded
    FROM loans
    GROUP BY grade
)

SELECT grade,
       total_funded,
       RANK() OVER (
           ORDER BY total_funded DESC
       ) AS rnk
FROM summary
ORDER BY rnk;


-- Q25. Year-over-year funding growth

WITH summary AS (
    SELECT loan_year,
           SUM(funded_amnt) AS total_funds
    FROM loans
    WHERE loan_year IS NOT NULL
    GROUP BY loan_year
),

summary2 AS (
    SELECT loan_year,
           total_funds,
           LAG(total_funds) OVER (
               ORDER BY loan_year
           ) AS previous_funds
    FROM summary
)

SELECT loan_year,
       total_funds,
       previous_funds,
       ROUND(
           100.0 * (total_funds - previous_funds)
           / NULLIF(previous_funds, 0), 2
       ) AS yoy_growth
FROM summary2
ORDER BY loan_year;

-- =====================================================
-- Q26: Top 3 loan purposes by funding within each grade
-- =====================================================

WITH summary AS (
    SELECT purpose,
           grade,
           SUM(funded_amnt) AS total,
           RANK() OVER (
               PARTITION BY grade
               ORDER BY SUM(funded_amnt) DESC
           ) AS rnk
    FROM loans
    GROUP BY grade, purpose
)
SELECT *
FROM summary
WHERE rnk <= 3
ORDER BY grade, rnk;


-- =====================================================
-- Q27: Percentage contribution of each loan grade
-- =====================================================

WITH summary AS (
    SELECT grade,
           SUM(funded_amnt) AS total
    FROM loans
    GROUP BY grade
),
sum2 AS (
    SELECT grade,
           total,
           SUM(total) OVER() AS overall
    FROM summary
)
SELECT grade,
       total,
       ROUND(100.0 * total / NULLIF(overall, 0), 2)
           AS contribution_pct
FROM sum2
ORDER BY contribution_pct DESC;


-- =====================================================
-- Q28: Cumulative yearly funding
-- =====================================================

WITH sum1 AS (
    SELECT loan_year,
           SUM(funded_amnt) AS annual_funding
    FROM loans
    GROUP BY loan_year
)
SELECT loan_year,
       annual_funding,
       SUM(annual_funding) OVER (
           ORDER BY loan_year
       ) AS cumulative_funding
FROM sum1
ORDER BY loan_year;


-- =====================================================
-- Q29: Charge-off rate among completed loans by grade
-- =====================================================

WITH summary AS (
    SELECT grade,
           COUNT(*) AS completed_loans,
           COUNT(*) FILTER (
               WHERE loan_status LIKE '%Charged Off'
           ) AS charged_off_loans
    FROM loans
    WHERE loan_status LIKE '%Fully Paid'
       OR loan_status LIKE '%Charged Off'
    GROUP BY grade
)
SELECT grade,
       completed_loans,
       charged_off_loans,
       ROUND(
           100.0 * charged_off_loans /
           NULLIF(completed_loans, 0), 2
       ) AS charge_off_rate
FROM summary
ORDER BY grade;