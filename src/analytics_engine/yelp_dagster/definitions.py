from dagster import Definitions, load_assets_from_modules
from dotenv import load_dotenv


# Tải các biến từ file .env
load_dotenv()


# Import các module chứa assets của bạn
from .assets import bronze, dbt_models


# Load tất cả các assets từ cả hai file
all_assets = load_assets_from_modules([bronze, dbt_models])


# Tạo định nghĩa cuối cùng
defs = Definitions(
   assets=all_assets,
   # Đăng ký dbt resource đã được tạo trong file dbt_models.py
   resources={
       "dbt": dbt_models.dbt_resource,
   },
)

