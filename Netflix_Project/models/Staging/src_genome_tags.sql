with genome_tags as (
    select "tagId" , "tag" from NETFLIX_DB.RAW.raw_genome_tags
)

select "tagId" as tagId , "tag" as tag from genome_tags