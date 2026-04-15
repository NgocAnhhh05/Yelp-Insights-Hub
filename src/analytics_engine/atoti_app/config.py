# config.py
import atoti as tt
from pathlib import Path


# 1. Thông tin kết nối PostgreSQL
POSTGRES = {
   "host": "localhost",
   "port": 5432,
   "db": "yelp_db",
   "user": "warrior",
   "password": "2warriorsyelp",
}


# 2. Chuỗi kết nối


# Chuỗi kết nối JDBC (cho Atoti load dữ liệu)
POSTGRES_URL = (
   f"jdbc:postgresql://{POSTGRES['host']}:{POSTGRES['port']}/{POSTGRES['db']}?"
   f"user={POSTGRES['user']}&password={POSTGRES['password']}"
)


# Chuỗi kết nối SQLAlchemy (để đọc metadata)
SQLALCHEMY_URL = (
   f"postgresql+psycopg2://{POSTGRES['user']}:{POSTGRES['password']}"
   f"@{POSTGRES['host']}:{POSTGRES['port']}/{POSTGRES['db']}"
)


# 3. Cấu hình Atoti Session
SESSION_CONFIG = tt.SessionConfig(
   user_content_storage=Path("../atoti_content").resolve() # Trỏ ra ngoài thư mục atoti_app
)

