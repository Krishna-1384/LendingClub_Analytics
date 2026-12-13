-- Q19. Total post-charge-off recoveries

SELECT SUM(recoveries) AS total_recoveries
FROM loans
WHERE loan_status LIKE '%Charged Off';


-- Q20. Total collection recovery fees

SELECT SUM(collection_recovery_fee) AS recovery_fees
FROM loans
WHERE loan_status LIKE '%Charged Off';


-- Q21. Total net recovery

SELECT SUM(recoveries) - SUM(collection_recovery_fee)
       AS net_recovery
FROM loans
WHERE loan_status LIKE '%Charged Off';


-- Q22. Estimated unpaid principal

SELECT SUM(funded_amnt - total_rec_prncp)
       AS estimated_unpaid_principal
FROM loans
WHERE loan_status LIKE '%Charged Off';


-- Q23. Recovery analysis by credit grade

SELECT grade,
       COUNT(*) AS charged_off_loans,
       SUM(recoveries) AS total_recoveries,
       SUM(collection_recovery_fee) AS recovery_fees,
       SUM(recoveries) - SUM(collection_recovery_fee)
           AS net_recovery
FROM loans
WHERE loan_status LIKE '%Charged Off'
GROUP BY grade
ORDER BY grade;