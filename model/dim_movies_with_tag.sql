{{
    config(
        materialized='ephemeral'
    )
}}

with movies AS (
    SELECT * FROM {{ ref('dim_movies') }}
),

tags AS (
    SELECT * FROM {{ ref('dim_genome_tags') }}
), 
scores AS (
    SELECT * FROM {{ ref('fct_genome_scores') }}
)

SELECT
    m.movie_id,
    m.movie_title,
    m.genre_array,
    m.genres,
    t.tag_id,
    t.tag_name,
    s.relevance_score
FROM movies m
LEFT JOIN scores s on s.movie_id = m.movie_id 
left join tags t on t.tag_id = s.tag_id
