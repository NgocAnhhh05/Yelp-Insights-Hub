

{{
 config(
   schema='gold',
   materialized='table',
   pre_hook="DROP TABLE IF EXISTS {{ this }} CASCADE;",
   post_hook=[
     "ALTER TABLE {{ this }} ADD CONSTRAINT pk_fact_reviews PRIMARY KEY (review_sk);",
     "ALTER TABLE {{ this }} ADD CONSTRAINT fk_reviews_date FOREIGN KEY (date_sk) REFERENCES {{ ref('dim_date') }} (date_sk);",
     "ALTER TABLE {{ this }} ADD CONSTRAINT fk_reviews_user FOREIGN KEY (user_sk) REFERENCES {{ ref('dim_user') }} (user_sk);",
     "ALTER TABLE {{ this }} ADD CONSTRAINT fk_reviews_business FOREIGN KEY (business_sk) REFERENCES {{ ref('dim_business') }} (business_sk);"
   ]
 )
}}


-- Tạo các CTE để tham chiếu đến các bảng dim và fact đã được xử lý
with reviews as (
   select * from {{ ref("silver_review") }}
),


dim_date as (
   select * from {{ ref('dim_date') }}
),


dim_user as (
   select * from {{ ref('dim_user') }}
),


dim_business as (
   select * from {{ ref('dim_business') }}
)


-- Bắt đầu câu lệnh SELECT chính để xây dựng bảng Fact
select
   -- Tạo Surrogate Key cho bảng Fact bằng dbt_utils
   {{ dbt_utils.generate_surrogate_key(['r.review_id']) }} as review_sk,
   r.review_id,


   -- Lấy các Foreign Key bằng cách JOIN
   dd.date_sk,
   du.user_sk,
   db.business_sk,


   -- Các số liệu (Measures)
   r.review_stars,
   r.useful,
   r.funny,
   r.cool


from reviews as r
-- Join với dim_date
inner join dim_date as dd on cast(r.review_timestamp as date) = dd.date
-- Join với dim_user
inner join dim_user as du on r.user_id = du.user_id
-- Join với dim_business
inner join dim_business as db on r.business_id = db.business_id