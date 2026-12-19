
{{
config(
    materialized='table'
)
}}

with eph_example as (
    select * from {{ ref('dim_movies_with_tag') }}
)

select * from eph_example