with movies as (
    select "movieId" , "title" , 
    "genres"  from NETFLIX_DB.RAW.RAW_MOVIES
)

select 
"movieId" as movie_id,
 "title" as title, 
 "genres" as genres
 from movies