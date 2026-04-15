{{
  config(
    schema='gold',
    materialized='table',
    pre_hook="DROP INDEX IF EXISTS pk_dim_date CASCADE;",
    post_hook=[
      "ALTER TABLE {{ this }} ADD CONSTRAINT pk_dim_user PRIMARY KEY (user_sk);"
    ]
  )
}}

with stg_users as (
    select * from {{ ref("silver_user") }}
),

deduplicated as (
    select
        *,
        row_number() over (partition by user_id order by yelping_since desc) as rn
    from stg_users
)

select
    {{ dbt_utils.generate_surrogate_key(['user_id']) }} as user_sk,
    user_id,
    user_name,
    review_count,
    yelping_since,
    user_avg_stars
from deduplicated
where rn = 1