# atoti_app/data_load.py
import atoti as tt
from atoti_jdbc import JdbcLoad
from sqlalchemy import MetaData




def load_tables(session: tt.Session, postgres_url: str, engine) -> dict[str, tt.Table]:
   """
   Đọc metadata từ schema 'gold' của PostgreSQL và load vào Atoti.
   """
   print("Đang đọc metadata từ PostgreSQL (schema: gold)...")
   metadata = MetaData()
   metadata.reflect(engine, schema="gold")


   tables_pk = {
       "fact_review": "review_sk",
       "dim_business": "business_sk",
       "dim_user": "user_sk",
       "dim_date": "date_sk",
   }


   tables = {}
   for table_fullname, table in metadata.tables.items():
       clean_name = table_fullname.split(".")[-1]


       if clean_name not in tables_pk:
           print(f"⚠️  Bỏ qua bảng {clean_name}, không có primary key được gán.")
           continue


       pk = tables_pk[clean_name]
       query = f"SELECT * FROM {table_fullname}"
       jdbc_load = JdbcLoad(query=query, url=postgres_url, driver="org.postgresql.Driver")


       print(f"Đang đọc schema cho bảng: {clean_name}...")
       data_types = session.tables.infer_data_types(jdbc_load)


       print(f"Đang tạo bảng Atoti: {clean_name}...")
       tables[clean_name] = session.create_table(
           clean_name,
           data_types=data_types,
           keys={pk} if pk else set(),
           default_values={
               **{col_name: 0 for col_name in data_types
                  if data_types[col_name] in ["int", "long"]},
               **{col_name: 0.0 for col_name in data_types
                  if data_types[col_name] in ["float", "double"]},
           }
       )


       print(f"Đang load dữ liệu vào bảng: {clean_name}...")
       tables[clean_name].load(jdbc_load)
       print(f"✅ Đã load xong: {clean_name} | PK: {pk}")


   print("\n--- Load dữ liệu hoàn tất ---")
   return tables

