{{
  config(
    schema='gold',
    materialized='table',
    pre_hook="DROP INDEX IF EXISTS pk_dim_business CASCADE;",
    post_hook=[
      "ALTER TABLE {{ this }} ADD CONSTRAINT pk_dim_business PRIMARY KEY (business_sk);"
    ]
  )
}}

with stg_business as (
    select * from {{ ref("silver_business") }}
),

deduplicated as (
    select
        *,
        -- Đánh số thứ tự cho mỗi business_id, ưu tiên giữ lại hàng mới nhất (nếu có trường ngày tháng)
        -- Nếu không có, nó sẽ giữ lại một hàng ngẫu nhiên.
        row_number() over (partition by business_id order by business_id) as rn
    from stg_business
)

select
    {{ dbt_utils.generate_surrogate_key(['business_id']) }} as business_sk,
    business_id,
    business_name,
    state,
    city,
    address,
    business_avg_stars,
    is_open,
    category,
    price_range
from deduplicated
-- Chỉ giữ lại hàng đầu tiên cho mỗi business_id
where rn = 1