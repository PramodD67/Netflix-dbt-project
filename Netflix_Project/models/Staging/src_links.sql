with links as (
    select "movieId",
"imdbId",
"tmdbId" from NETFLIX_DB.RAW.raw_links
)

select "movieId" as movie_id,
"imdbId" as imdbId,
"tmdbId" as tmdbId from links