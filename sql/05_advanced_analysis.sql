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