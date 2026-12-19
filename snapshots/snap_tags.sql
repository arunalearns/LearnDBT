{% snapshot snap_tags %}

{{
     config(
         target_schema='snapshots',
           unique_key='surrogate_key',
         strategy='timestamp',
         updated_at='tag_timestamp',
         invalidate_hard_deletes=True)
}}

select 
     {{dbt_utils.generate_surrogate_key(['user_id','movie_id','tag'])}} as surrogate_key,
       user_id,
       movie_id,
       tag,
       cast(tag_timestamp as timestampntz) as tag_timestamp 
from {{ ref('src_tags') }} 
LIMIT 100

{% endsnapshot %}