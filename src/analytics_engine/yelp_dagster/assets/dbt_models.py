from dagster import AssetExecutionContext, AssetKey
from dagster_dbt import DbtCliResource, dbt_assets, DagsterDbtTranslator
from pathlib import Path
import os
from typing import Any, Mapping


# --- ĐỊNH NGHĨA CÁC ĐƯỜNG DẪN VÀ RESOURCES ---
dbt_project_dir = Path(__file__).joinpath("..", "..", "..", "dbt_yelp").resolve()
dbt_manifest_path = dbt_project_dir.joinpath("target", "manifest.json")
dbt_resource = DbtCliResource(project_dir=os.fspath(dbt_project_dir))




# --- CUSTOM TRANSLATOR ĐỂ KẾT NỐI PYTHON ASSETS VÀ DBT SOURCES ---
# Chúng ta "dạy" cho Dagster cách dịch tên một source trong dbt
# thành AssetKey tương ứng của một asset Python.
class CustomDagsterDbtTranslator(DagsterDbtTranslator):
   """
   Tùy chỉnh cách Dagster-dbt dịch các thành phần của dbt thành assets của Dagster.
   """


   def get_asset_key(self, dbt_resource_props: Mapping[str, Any]) -> AssetKey:
       """
       Ghi đè phương thức này để kiểm soát việc tạo AssetKey.
       """
       # Nếu tài nguyên dbt là một 'source'
       if dbt_resource_props["resource_type"] == "source":
           # Trả về một AssetKey chỉ chứa TÊN của source đó.
           # Ví dụ: source('yelp_bronze', 'bronze_business') -> AssetKey(['bronze_business'])
           # Dagster sẽ dùng AssetKey này để tìm một asset Python tương ứng.
           return AssetKey(dbt_resource_props["name"])


       # Đối với các 'model', chúng ta giữ nguyên hành vi mặc định của Dagster.
       return super().get_asset_key(dbt_resource_props)




# --- ĐỊNH NGHĨA DBT ASSETS (CHO CẢ SILVER VÀ GOLD) ---
# Decorator này bây giờ sẽ sử dụng CustomDagsterDbtTranslator
@dbt_assets(
   manifest=dbt_manifest_path,
   dagster_dbt_translator=CustomDagsterDbtTranslator()
)
def yelp_dbt_assets(context: AssetExecutionContext, dbt: DbtCliResource):
   """
   Asset này đại diện cho toàn bộ project dbt và chạy 'dbt build'.
   Nó dựa vào việc file profiles.yml tự đọc các biến môi trường
   được cung cấp bởi môi trường chạy của Dagster.
   """
   context.log.info("Executing dbt build command...")


   yield from dbt.cli(["build"], context=context).stream()
