# main.py
import atoti as tt


from sqlalchemy import create_engine
import config
import data_load
import model




def main():
   """
   Hàm chính để khởi chạy ứng dụng Atoti.
   """
   print("Đang khởi tạo Atoti session...")
   session = tt.Session.start(config.SESSION_CONFIG)


   # Khởi tạo kết nối SQLAlchemy
   print(f"Đang kết nối tới DB: {config.POSTGRES['db']}...")
   engine = create_engine(config.SQLALCHEMY_URL)


   print("Đang tải dữ liệu...")
   tables = data_load.load_tables(
       session,
       postgres_url=config.POSTGRES_URL,
       engine=engine
   )


   # Tạo mô hình
   print("Đang tạo mô hình cube...")
   cube = model.create_model(session, tables)


   # In URL và giữ cho session chạy
   print(f"\n Ứng dụng Atoti đã sẵn sàng tại: {session.url}")
   print("Nhấn Ctrl+C để dừng ứng dụng.")


   session.wait()




if __name__ == "__main__":
   main()

