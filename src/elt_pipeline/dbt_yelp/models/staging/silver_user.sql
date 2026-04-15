{{ config(schema='silver', materialized='table', alias='silver_user' ) }}

select
    distinct
    user_id,
    name as user_name,
    review_count,

    -- Chuyển đổi chuỗi ngày tháng sang kiểu timestamp
    extract(year from cast(yelping_since as timestamp)) as yelping_since,

    average_stars as user_avg_stars,
    fans,
    elite,

    -- Xử lý 'friends': Logic đếm dấu phẩy được chuyển đổi sang cú pháp PostgreSQL
    case
        -- Nếu friends là NULL, chuỗi rỗng, hoặc chuỗi 'None'
        when friends is null or friends = '' or friends = 'None' then 0
        -- Ngược lại, đếm số dấu phẩy và cộng 1
        else array_length(string_to_array(friends, ','), 1)
    end as friend_count

from {{ source('yelp_bronze', 'bronze_user') }}
where
    user_id is not null



