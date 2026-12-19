
import pandas as pd


def transform_data(df):

    print("Transforming data...")

    # 1. Select relevant columns
    selected_columns = [
        'id',
        'loan_amnt',
        'funded_amnt',
        'term',
        'int_rate',
        'installment',
        'grade',
        'sub_grade',
        'emp_length',
        'home_ownership',
        'annual_inc',
        'issue_d',
        'loan_status',
        'purpose',
        'addr_state',
        'dti',
        'delinq_2yrs',
        'fico_range_low',
        'fico_range_high',
        'out_prncp',
        'total_pymnt',
        'total_rec_prncp',
        'total_rec_int',
        'recoveries',
        'collection_recovery_fee',
        'last_pymnt_d',
        'last_pymnt_amnt'
    ]

    df = df[selected_columns].copy()

    rows_before = len(df)

    # 2. Remove rows with missing critical values
    df = df.dropna(
        subset=['id', 'loan_amnt', 'loan_status']
    ).copy()

    print("Invalid rows removed:", rows_before - len(df))

    # 3. Handle missing employment information
    df['emp_length'] = df['emp_length'].fillna('Unknown')

    # 4. Remove duplicate rows
    rows_before = len(df)

    df = df.drop_duplicates()

    print("Duplicates removed:", rows_before - len(df))

    # 5. Convert loan term into integers
    df['term'] = (
        df['term']
        .str.strip()
        .str.replace(' months', '', regex=False)
        .astype('Int64')
    )

    # 6. Convert date columns
    df['issue_d'] = pd.to_datetime(
        df['issue_d'],
        format='%b-%Y',
        errors='coerce'
    )

    df['last_pymnt_d'] = pd.to_datetime(
        df['last_pymnt_d'],
        format='%b-%Y',
        errors='coerce'
    )

    # 7. Extract loan year and month
    df['loan_year'] = df['issue_d'].dt.year.astype('Int64')

    df['loan_month'] = df['issue_d'].dt.month.astype('Int64')

    # 8. Create income categories
    df['income_category'] = pd.cut(
        df['annual_inc'],
        bins=[0, 30000, 60000, 100000, float('inf')],
        labels=['Low', 'Medium', 'High', 'Very High'],
        include_lowest=True
    )

    # 9. Calculate credit score
    df['credit_score'] = (
        df['fico_range_low'] +
        df['fico_range_high']
    ) / 2

    # 10. Calculate loan-to-income ratio
    df['loan_income_ratio'] = (
        df['loan_amnt'] /
        df['annual_inc'].where(df['annual_inc'] > 0)
    ).round(4)

    # 11. Categorize loan status
    status_mapping = {
        'Fully Paid': 'Paid',
        'Charged Off': 'Charged Off',
        'Default': 'Default',
        'Current': 'Active',
        'In Grace Period': 'Grace Period',
        'Late (16-30 days)': 'Overdue',
        'Late (31-120 days)': 'Overdue'
    }

    df['loan_category'] = (
        df['loan_status']
        .map(status_mapping)
        .fillna('Other')
    )

    # 12. Calculate principal repayment percentage
    df['principal_repaid_pct'] = (
        df['total_rec_prncp'] /
        df['funded_amnt'].where(df['funded_amnt'] > 0)
        * 100
    ).round(2)

    # 13. Calculate net recovery
    df['net_recovery'] = (
        df['recoveries'] -
        df['collection_recovery_fee']
    ).round(2)

    # 14. Validate data
    assert df['id'].notna().all(), "Missing loan IDs"

    assert df['id'].is_unique, "Duplicate loan IDs"

    print("Data validation successful!")
    print("Transformation completed successfully!")
    print("Final rows:", len(df))
    print("Final columns:", len(df.columns))

    return df
