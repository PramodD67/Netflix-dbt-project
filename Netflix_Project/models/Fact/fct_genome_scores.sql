with src_scores as (
    select * from {{ ref('src_genome_scores')}}
)

select 
movie_id,
tagid,
round(relevance, 4) as relevance_score
from src_scores
where relevance>0