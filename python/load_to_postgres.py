import pandas as pd
import os
from dotenv import load_dotenv
from urllib.parse import quote_plus
from pathlib import Path
from sqlalchemy import create_engine
from urllib.parse import quote_plus

DB_HOST = "localhost"
DB_PORT = "5432"
DB_NAME = "commodity_energy_market_db"
DB_USER = "postgres"
load_dotenv()
DB_PASSWORD = quote_plus(os.getenv("DB_PASSWORD", ""))

DATABASE_URL = (
    f"postgresql+psycopg2://{DB_USER}:{DB_PASSWORD}"
    f"@{DB_HOST}:{DB_PORT}/{DB_NAME}"
)

engine = create_engine(DATABASE_URL)

try:
    with engine.connect():
        print("Database connection established successfully.")

except Exception as error:
    print("Connection failed!")
    print(error)

DATASET_PATH = Path(__file__).parent.parent / "data" / "Data set (2).xlsx"

dataset = pd.read_excel(DATASET_PATH)

print("Dataset loaded successfully.")
print(f"Dataset Shape: {dataset.shape}")

TABLE_NAME = "commodity_energy_prices"

dataset.to_sql(
    name=TABLE_NAME,
    con=engine,
    if_exists="replace",
    index=False
)

print(f"Data loaded successfully into '{TABLE_NAME}' table.")
