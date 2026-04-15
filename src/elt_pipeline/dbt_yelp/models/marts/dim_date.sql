-- File: dbt_yelp/models/marts/dim_date.sql


{{
 config(
   schema='gold',
   materialized='table',
   pre_hook="DROP INDEX IF EXISTS pk_dim_user CASCADE;",
   post_hook=[
     "ALTER TABLE {{ this }} ADD CONSTRAINT pk_dim_date PRIMARY KEY (date_sk);"
   ]
 )
}}


-- Tạo CTE để tìm ngày bắt đầu và kết thúc từ bảng staging dates
with date_range as (
   select
       min(review_date) as start_date,
       max(review_date) as end_date
   from {{ ref("silver_date") }}
),


-- Sử dụng hàm generate_series của PostgreSQL để tạo chuỗi ngày liên tục
date_spine as (
   select
       cast(d.date_day as date) as date_day
   from
       date_range, -- Tham chiếu chéo (cross join) với CTE trên
       generate_series(
           date_range.start_date,
           date_range.end_date,
           '1 day'::interval
       ) as d(date_day)
)


-- Từ chuỗi ngày liên tục, tạo ra các thuộc tính cho bảng dimension
select
   cast(to_char(date_day, 'YYYYMMDD') as integer) as date_sk,
   date_day as "date",
   extract(year from date_day) as "year",
   extract(quarter from date_day) as quarter,
   extract(month from date_day) as "month",
   extract(day from date_day) as "day"



from date_spine
order by date_sk