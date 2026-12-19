import pandas as pd
from pathlib import Path


def extract_data(file_path):

    print("Extracting data...")

    df = pd.read_csv(file_path, low_memory=False)

    print("Extraction completed successfully!")

    print(f"Total rows: {df.shape[0]}")
    print(f"Total columns: {df.shape[1]}")

    return df


if __name__ == "__main__":

    file_path = (
        Path(__file__).resolve().parent.parent
        / "data"
        / "accepted_2007_to_2018Q4.csv"
    )

    df = extract_data(file_path)

    print(df.head())