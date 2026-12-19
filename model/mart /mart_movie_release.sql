{{ config(materialized='table') }}

with fct_rating as (
    select * from {{ ref('fct_rating') }}
),
release_date as (
    select * from {{ ref('seed_release_dates') }}
)

select
    fct_rating.user_id,
    fct_rating.movie_id,
    fct_rating.rating,
    fct_rating.rating_timestamp,
    release_date.release_date,
    CASE 
        WHEN release_date.release_date IS NULL THEN 'Unknown'
        WHEN fct_rating.rating_timestamp < release_date.release_date THEN 'Before Release'
        ELSE 'After Release'
    END AS rating_timing,
    CASE 
        WHEN release_date.release_date IS NULL THEN 'Unknown'
        ELSE 'Known'
    END AS rating_release_status
from fct_rating
left join release_date on fct_rating.movie_id = release_date.movie_id
