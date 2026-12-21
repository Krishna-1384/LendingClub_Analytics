# Data dictionary

Selected analytical fields, not an exhaustive physical schema. Grain: one loan per fact row. Historical originations: 2007–2018. Cleaned portfolio: 2,260,668 loans.

## fact_loans

| Field | Meaning | Logical type / unit |
|---|---|---|
| funded_amnt | Funded loan principal | Numeric, USD |
| total_pymnt | Cumulative payments received | Numeric, USD |
| out_prncp | Outstanding principal | Numeric, USD |
| total_rec_prncp | Principal received | Numeric, USD |
| total_rec_int | Interest received | Numeric, USD |
| int_rate | Loan interest rate | Numeric, percentage points |
| dti | Debt-to-income ratio | Numeric, percentage points |
| credit_score | Borrower credit score | Numeric, score points |
| recoveries | Post-charge-off recoveries | Numeric, USD |
| collection_recovery_fee | Recovery collection fees | Numeric, USD |
| net_recovery | Recoveries less collection fees | Numeric, USD |
| status_id | Loan status dimension key | Identifier |
| grade_id | Loan grade dimension key | Identifier |

## Dimensions

| Table | Purpose | Selected fields |
|---|---|---|
| dim_status | Loan lifecycle status | status_id, loan_status |
| dim_grade | Credit grade classification | grade_id, grade |
| dim_date | Origination time analysis | Date and year attributes |
| dim_state | Geographic analysis | State attributes |

Physical SQL types, full column inventory and key constraints should be checked against the database schema before treating this as an exhaustive dictionary.
