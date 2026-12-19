
from pathlib import Path
from extract import extract_data
from transform import transform_data
from load import load_data


def run_pipeline():

    print("Starting LendingClub ETL Pipeline...")

    file_path = (
        Path(__file__).resolve().parent.parent
        / "data"
        / "accepted_2007_to_2018Q4.csv"
    )

    # Extract
    df = extract_data(file_path)

    # Transform
    df_clean = transform_data(df)

    del df

    # Load
    load_data(df_clean)

    print("ETL Pipeline completed successfully!")


if __name__ == "__main__":

    run_pipeline()
