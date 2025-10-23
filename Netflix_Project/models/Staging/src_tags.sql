with tags as (
    select "USERID",
"MOVIEID",
"TAG",
"TIMESTAMP" from NETFLIX_DB.RAW.raw_tags
)

select 
"USERID" as userId,
"MOVIEID" as movie_id,
"TAG" as tag,
"TIMESTAMP" as tag_timestamp 
 from tags