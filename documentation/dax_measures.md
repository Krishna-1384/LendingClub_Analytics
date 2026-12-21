# DAX measures

Reference implementations reconstructed from the validated KPI definitions; not a verbatim export of the PBIX model. Create each measure separately if rebuilding. Format rates as percentages (interest rate source is assumed to use percentage points).

```dax
Total Loans = COUNTROWS(fact_loans)
Total Funded Amount = SUM(fact_loans[funded_amnt])
Total Payments = SUM(fact_loans[total_pymnt])
Outstanding Principal = SUM(fact_loans[out_prncp])
Average Interest Rate = DIVIDE(AVERAGE(fact_loans[int_rate]), 100)
Average DTI = AVERAGE(fact_loans[dti])
Average Credit Score = AVERAGE(fact_loans[credit_score])
Charged Off Loans = CALCULATE([Total Loans], KEEPFILTERS(dim_status[loan_status] = "Charged Off"))
Charge-off Rate = DIVIDE([Charged Off Loans], [Total Loans], 0)
Charged-off Funded Amount = CALCULATE([Total Funded Amount], KEEPFILTERS(dim_status[loan_status] = "Charged Off"))
Total Recoveries = CALCULATE(SUM(fact_loans[recoveries]), KEEPFILTERS(dim_status[loan_status] = "Charged Off"))
Collection Fees = CALCULATE(SUM(fact_loans[collection_recovery_fee]), KEEPFILTERS(dim_status[loan_status] = "Charged Off"))
Gross Principal Loss = CALCULATE(SUM(fact_loans[funded_amnt]) - SUM(fact_loans[total_rec_prncp]), KEEPFILTERS(dim_status[loan_status] = "Charged Off"))
Net Recovery = [Total Recoveries] - [Collection Fees]
Recovery Rate = DIVIDE([Total Recoveries], [Gross Principal Loss], 0)
Net Principal Loss = [Gross Principal Loss] - [Net Recovery]
```

## Reconciliation targets

Total loans 2,260,668; funded $34.00B; payments $27.31B; outstanding $9.51B; interest 13.09%; DTI 18.82; credit score 700.59; charged off approximately 269K; charge-off rate 11.88%; charged-off funded $4.18B; recoveries $324.81M; fees $54.12M; recovery rate 10.83%; net principal loss $2.73B.

These formulas retain slicer context and use exact Charged Off status. Verify measure names, formatting, blank handling and actual formulas against the PBIX before replacing existing measures.
