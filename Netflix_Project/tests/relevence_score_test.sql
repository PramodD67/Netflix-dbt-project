select 
movie_id,
tagid,
relevance_score
from {{ ref('fct_genome_scores')}}
where relevance_score <= 0