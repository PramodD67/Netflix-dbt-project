{{
    config(
        materialized= 'incremental',
        on_schema_change = 'fail'
    )
}}

with src_ratings as (
    select * from  {{ref('src_ratings')}}
)

select userId,
movie_id,
rating,
rating_timestamp
from src_ratings
where rating is not null
{% if is_incremental() %}
and rating_timestamp> (select max(rating_timestamp) from {{ this}})
{% endif %}

--Here,  this = fct_ratings table
--src_ratings is base table = 5pm --> new row added at 6pm
--fct_ratings has  5pm so is_incremental will check and load latest data into fct_ratings 
