import pandas as pd
import json
from dagster import asset, AssetKey, get_dagster_logger
from pathlib import Path
from sqlalchemy import create_engine
import os

# --- Định nghĩa đường dẫn file ---
BASE_PATH = Path(__file__).resolve().parent.parent.parent
BUSINESS_DATA_PATH = BASE_PATH / "data" / "yelp_academic_dataset_business_2020.json"
REVIEW_DATA_PATH = BASE_PATH / "data" / "yelp_academic_dataset_review_2020.json"
USER_DATA_PATH = BASE_PATH / "data" / "yelp_academic_dataset_user_2020.json"


def _load_json_to_postgres_in_batches(
        file_path: Path,
        table_name: str,
        chunk_size: int = 50000
):
    logger = get_dagster_logger()
    logger.info(f"Starting to load data from {file_path.name} into bronze.{table_name}...")

    db_host = os.getenv("DAGSTER_POSTGRES_HOSTNAME", "localhost")
    logger.info(f"Connecting to PostgreSQL host: {db_host}")

    db_uri = (
        f"postgresql://{os.getenv('POSTGRES_USER')}:{os.getenv('POSTGRES_PASSWORD')}"
        f"@{db_host}:5432/{os.getenv('POSTGRES_DB')}"
    )
    engine = create_engine(db_uri)

    json_iterator = pd.read_json(file_path, lines=True, chunksize=chunk_size, dtype=False)

    total_rows_loaded = 0
    is_first_chunk = True

    for chunk_df in json_iterator:

        # 1. Ép kiểu các cột...
        columns_to_stringify = ['postal_code', 'elite']
        for col in columns_to_stringify:
            if col in chunk_df.columns:
                chunk_df[col] = chunk_df[col].fillna('').astype(str)
        # 2. Xử lý NaN...
        for col in chunk_df.select_dtypes(include=['number']).columns:
            chunk_df[col] = chunk_df[col].fillna(0)
        for col in chunk_df.select_dtypes(include=['object']).columns:
            if col not in columns_to_stringify:
                chunk_df[col] = chunk_df[col].fillna('')
        # 3. Xử lý các cột JSON...
        for col in ['attributes', 'hours']:
            if col in chunk_df.columns:
                chunk_df[col] = chunk_df[col].apply(
                    lambda x: json.dumps(x) if isinstance(x, dict) else ''
                )
        # 4. Đổi tên cột...
        if 'stars' in chunk_df.columns and 'review_id' in chunk_df.columns:
            chunk_df.rename(columns={'stars': 'review_stars'}, inplace=True)

        # Ở chunk đầu tiên, chúng ta sẽ TRUNCATE (xóa sạch) bảng trước khi append
        write_mode = 'replace' if is_first_chunk else 'append'

        if is_first_chunk:
            logger.info(f"First chunk. Writing with mode '{write_mode}' to create/replace table.")

        chunk_df.to_sql(
            name=table_name,
            con=engine,
            schema='bronze',
            if_exists=write_mode,
            index=False,
            chunksize=10000
        )

        chunk_df.to_sql(
            name=table_name,
            con=engine,
            schema='bronze',
            if_exists='append',
            index=False,
            chunksize=10000
        )

        total_rows_loaded += len(chunk_df)
        logger.info(f"  ... Loaded batch of {len(chunk_df)}. Total loaded: {total_rows_loaded}")

        is_first_chunk = False

    logger.info(f"Finished loading {total_rows_loaded} records into bronze.{table_name}.")
    return total_rows_loaded


# --- ĐỊNH NGHĨA CÁC ASSETS VỚI AssetKey ĐÃ ĐƯỢC CHUẨN HÓA ---
# Dagster-dbt sẽ tự động khớp AssetKey("bronze_business") với source('yelp_bronze', 'bronze_business')
@asset(
    group_name="bronze",
    compute_kind="python",
    key=AssetKey("bronze_business")
)
def bronze_business_asset() -> None:
    _load_json_to_postgres_in_batches(
        file_path=BUSINESS_DATA_PATH,
        table_name="bronze_business"
    )


@asset(
    group_name="bronze",
    compute_kind="python",
    key=AssetKey("bronze_review")
)
def bronze_reviews_asset() -> None:
    _load_json_to_postgres_in_batches(
        file_path=REVIEW_DATA_PATH,
        table_name="bronze_review"
    )


@asset(
    group_name="bronze",
    compute_kind="python",
    key=AssetKey("bronze_user")
)
def bronze_users_asset() -> None:
    _load_json_to_postgres_in_batches(
        file_path=USER_DATA_PATH,
        table_name="bronze_user"
    )


