{{ config(schema='silver', materialized='table', alias='silver_business' ) }}

with source as (
    select * from {{ source('yelp_bronze', 'bronze_business') }}
),

transformed as (
    select
        business_id,
        name as business_name,
        address,
        city,
        state,
        stars as business_avg_stars,

        -- Logic chuyển đổi is_open
        case
            when is_open = 1 then true
            when is_open = 0 then false
            else null
        end as is_open,

        -- Logic tách 'category'
        -- split_part(categories, ', ', 1) tương đương splitByString(', ', categories)[1]
        split_part(categories, ', ', 1) as category,

        -- Logic trích xuất 'price_range' (tạm thời vẫn là text)
        -- position() trong PostgreSQL tương đương với position() trong ClickHouse
        case
            when position('Restaurants' in categories) > 0
            then jsonb_extract_path_text(
                -- Chỉ cast thành jsonb nếu chuỗi hợp lệ
                case when left(attributes, 1) = '{' then attributes::jsonb else '{}'::jsonb end,
                'RestaurantsPriceRange2'
            )
            else '0' -- Giữ nguyên logic trả về 0 nếu không phải nhà hàng
        end as price_range_str,

        -- Giữ lại các cột gốc để dùng trong mệnh đề WHERE
        categories,
        attributes

    from source
)

select
    business_id,
    business_name,
    address,
    city,
    state,
    business_avg_stars,
    is_open,
    category,

    -- Chuyển đổi price_range sang integer ở bước cuối cùng
    -- Xử lý các chuỗi rỗng và 'None' có thể xuất hiện sau khi trích xuất
    cast(nullif(nullif(price_range_str, ''), 'None') as integer) as price_range

from transformed
where
    -- 1. Lọc các thông tin định danh cơ bản
    business_id is not null and business_id != ''
    and business_name is not null and business_name != ''

    -- 3. Xóa các hàng mà 'categories' bị NULL
    and categories is not null and categories != ''

    -- 4. Logic phức tạp cho 'price_range' được "dịch" sang cú pháp PostgreSQL
    and (
        (
            -- a) Giữ lại nếu nó KHÔNG PHẢI là nhà hàng
            position('Restaurants' in categories) = 0
        )
        or
        (
            -- b) Hoặc giữ lại nếu nó LÀ nhà hàng VÀ có thông tin về giá
            position('Restaurants' in categories) > 0
            and (attributes is not null and left(attributes, 1) = '{') -- Kiểm tra JSON hợp lệ một cách tương đối
            and jsonb_extract_path_text(attributes::jsonb, 'RestaurantsPriceRange2') is not null
            and jsonb_extract_path_text(attributes::jsonb, 'RestaurantsPriceRange2') != ''
            and jsonb_extract_path_text(attributes::jsonb, 'RestaurantsPriceRange2') != 'None'
        )
    )