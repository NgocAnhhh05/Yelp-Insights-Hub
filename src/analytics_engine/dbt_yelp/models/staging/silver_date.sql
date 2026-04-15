-- File: dbt_yelp/models/staging/silver_date.sql

{{ config(schema='silver', materialized='table', alias='silver_date' ) }}

-- Lấy tất cả các ngày duy nhất từ bảng review đã được làm sạch
select
    distinct cast(review_timestamp as date) as review_date
from
    {{ ref("silver_review") }}
where
    review_timestamp is not null