with ratings as (
    select distinct userId
    from {{ref('src_ratings')}}
)
,
tags as (
    select distinct userId 
    from {{ref('src_tags')}}
)

select distinct userId
from (
    select * from ratings
    union
    select * from tags
)