# atoti_app/model.py
import atoti as tt


def create_model(session: tt.Session, tables: dict[str, tt.Table]):
   """
   Tạo model olap cho Yelp.
    Tạo cube ở chế độ 'manual', sau đó thêm hierarchies và measures một cách tuần tự.)
   """


   # 1. Lấy bảng
   fact_table = tables['fact_review']
   dim_date = tables['dim_date']
   dim_business = tables['dim_business']
   dim_user = tables['dim_user']


   # 2. Tạo Joins (Bước này vẫn cần thực hiện trước khi tạo cube)
   print("Đang tạo joins...")
   fact_table.join(dim_business, fact_table["business_sk"] == dim_business["business_sk"])
   fact_table.join(dim_user, fact_table["user_sk"] == dim_user["user_sk"])
   fact_table.join(dim_date, fact_table["date_sk"] == dim_date["date_sk"])


   # 3. Tạo Cube ở chế độ 'manual'
   # Chế độ này không tự động tạo measures hay hierarchies,
   print("Đang tạo cube ở chế độ 'manual'...")
   cube = session.create_cube(fact_table, name="Yelp Reviews Cube", mode="manual")


   # ===================================================================
   # 4. LẤY CÁC ĐỐI TƯỢNG QUẢN LÝ TỪ CUBE
   # ===================================================================


   h = cube.hierarchies
   m = cube.measures
   print("Bắt đầu định nghĩa hierarchies và measures...")


   # ===================================================================
   # 5. TẠO CÁC HIERARCHIES
   # ===================================================================
   print("Đang tạo hierarchies...")


   # --- 5.1 Dimension: "Date" ---
   h["Calendar"] = [
       dim_date["year"],
       dim_date["quarter"],
       dim_date["month"],
       dim_date["day"]
   ]
   # Gán dimension cho các hierarchies vừa tạo
   h["Calendar"].dimension = "Date"


   # --- 5.2 Dimension: "Business" ---
   h["Geography"] = [
       dim_business["state"],
       dim_business["city"],
       dim_business["business_name"],
       dim_business["address"]
   ]
   h["Business Name"] = [dim_business["business_name"]]
   h["Category"] = [dim_business["category"]]
   h["Price Range"] = [dim_business["price_range"]]
   h["Is Open"] = [dim_business["is_open"]]


   # Gán dimension
   h["Geography"].dimension = "Business"
   h["Business Name"].dimension = "Business"
   h["Category"].dimension = "Business"
   h["Price Range"].dimension = "Business"
   h["Is Open"].dimension = "Business"


   # --- 5.3 Dimension: "User" ---
   h["User Name"] = [dim_user["user_name"]]
   h["User Name"].dimension = "User"
   h["Yelping Since Year"] = [dim_user["yelping_since"]]
   h["Yelping Since Year"].dimension = "User"
   h["Yelping Since Year"].formatter = "####"
   h["User Review Count"] = [dim_user["review_count"]]
   h["User Review Count"].dimension = "User"


   # ===================================================================
   # 6. TẠO CÁC MEASURES
   # ===================================================================
   print("Đang tạo base measures...")
   # --- 6.1 Base Measures ---
   m["Review Count"] = tt.agg.count_distinct(fact_table["review_sk"])
   m["Average Stars"] = tt.agg.mean(fact_table["review_stars"])
   m["Total Useful"] = tt.agg.sum(fact_table["useful"])
   m["Total Funny"] = tt.agg.sum(fact_table["funny"])
   m["Total Cool"] = tt.agg.sum(fact_table["cool"])


   print("Đang tạo calculated measures...")
   # --- 6.2 Calculated Measures ---
   m["Engagement Score"] = m["Total Useful"] + m["Total Funny"] + m["Total Cool"]
   m["Engagement Rate"] = tt.where(
       m["Review Count"] > 0, m["Engagement Score"] / m["Review Count"], 0
   )


   print("Đang tạo measures từ dimensions...")
   # --- 6.3 Measures từ Dimensions ---
   m["Business Avg Stars (Context)"] = tt.agg.single_value(
       dim_business["business_avg_stars"]
   )
   m["User Avg Stars (Context)"] = tt.agg.single_value(dim_user["user_avg_stars"])


   print("Đang tạo deviation measures...")
   # --- 6.4 Deviation Measures ---
   m["Review vs. Business Deviation"] = (
           m["Average Stars"] - m["Business Avg Stars (Context)"]
   )
   m["Review vs. User Deviation"] = m["Average Stars"] - m["User Avg Stars (Context)"]


   print("Đang tạo time-series measures...")
   # --- 6.5 Time-series Measures ---
   m["Review Count (PY)"] = tt.shift(
       m["Review Count"], h["Calendar"], offset=-1
   )
   m["Review Count (YoY Growth)"] = tt.where(
       m["Review Count (PY)"] > 0,
       (m["Review Count"] - m["Review Count (PY)"]) / m["Review Count (PY)"],
       None,
   )


   # ===================================================================
   # 7. ĐỊNH DẠNG CÁC MEASURES
   # ===================================================================
   print("Đang định dạng measures...")
   m["Average Stars"].formatter = "DOUBLE[#.00]"
   m["Engagement Score"].formatter = "INT[#,###]"
   m["Engagement Rate"].formatter = "DOUBLE[#.00]"
   m["Business Avg Stars (Context)"].formatter = "DOUBLE[#.00]"
   m["User Avg Stars (Context)"].formatter = "DOUBLE[#.00]"
   m["Review vs. Business Deviation"].formatter = "DOUBLE[+0.00;-0.00;0.00]"
   m["Review vs. User Deviation"].formatter = "DOUBLE[+0.00;-0.00;0.00]"
   m["Review Count (YoY Growth)"].formatter = "DOUBLE[#.0%]"


   print("\n--- Tạo model hoàn tất ---")
   return cube

