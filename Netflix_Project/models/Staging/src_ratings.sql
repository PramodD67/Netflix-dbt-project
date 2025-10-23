with ratings as (
    select "userId",
"movieId",
"rating",
"timestamp"
from NETFLIX_DB.RAW.raw_ratings
)

select 
"userId" as userId,
"movieId" as movie_id,
"rating" as rating,
"timestamp" as rating_timestamp
 from ratings