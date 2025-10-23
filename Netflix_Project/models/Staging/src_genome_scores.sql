with genome_scores as (
    select "movieId",
           "tagId",
           "relevance"
    from NETFLIX_DB.RAW.raw_genome_scores
)

select "movieId" as movie_id,
       "tagId" as tagId,
       "relevance" as relevance
from genome_scores
