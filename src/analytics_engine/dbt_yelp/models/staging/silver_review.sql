{{ config(schema='silver', materialized='table', alias='silver_review' ) }}

select
    -- Lấy các cột cần thiết và đảm bảo không trùng lặp
    distinct
    review_id,
    user_id,
    business_id,
    review_stars, -- Tên cột đã được đổi trong lớp bronze
    useful,
    funny,
    cool,
    cast(date as timestamp) as review_timestamp -- Đảm bảo kiểu dữ liệu là timestamp

from {{ source('yelp_bronze', 'bronze_review') }}
where
    review_id is not null