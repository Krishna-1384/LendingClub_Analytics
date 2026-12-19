
import os
from pathlib import Path
from dotenv import load_dotenv
from sqlalchemy import create_engine, text, URL

load_dotenv(
    Path(__file__).resolve().parent.parent / ".env"
)


def get_engine():

    url = URL.create(
        drivername="postgresql+psycopg2",
        username=os.getenv("DB_USER"),
        password=os.getenv("DB_PASSWORD"),
        host=os.getenv("DB_HOST"),
        port=int(os.getenv("DB_PORT", "5432")),
        database=os.getenv("DB_NAME")
    )

    return create_engine(url)


def load_data(df):

    print("Loading data into PostgreSQL...")

    engine = get_engine()

    try:
        with engine.begin() as connection:

            df.to_sql(
                name="loans_staging",
                con=connection,
                schema="public",
                if_exists="replace",
                index=False,
                chunksize=10000
            )

            result = connection.execute(
                text("SELECT COUNT(*) FROM public.loans_staging")
            )

            total_rows = result.scalar()

            if total_rows != len(df):
                raise ValueError("Row count mismatch")

        print("Data loaded successfully!")
        print("Total rows loaded:", total_rows)

    finally:
        engine.dispose()
