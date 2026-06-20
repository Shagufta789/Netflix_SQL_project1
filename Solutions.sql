-- netflix project
drop table if exists netflix;
create table netflix
(
   show_id VARCHAR(6),
   type    VARCHAR(10), 
   title   VARCHAR(150),
   director VARCHAR(208),
   casts      VARCHAR(1000), 
   country    VARCHAR(150),
   date_added VARCHAR(50),
   release_year INT,
   rating     VARCHAR(10),
   duration  VARCHAR(15),
   listed_in   VARCHAR(100),
   description  VARCHAR(250)
   
   );
select* from netflix;
select count(*) as total_count from netflix;
select distinct type from netflix
select type from netflix
group by type;

-- 15 Business Problems

--1. count the  number of Movies vs Tv Shows
select type,count(*) as total_count from netflix
group by type;




--2. find the most common rating for movies and TV shows
select type, rating from
(
select
type,
rating,
count(*),
rank() over(Partition by type order by count(*) desc) as ranking
from netflix
group by 1,2
) as t1
where ranking =1

--3.list all the movies released in a specific year (e.g., 2020)
--filter 2020
--movies
select * from netflix
where
type = 'Movie'
and
release_year = 2020

--4.Find the top 5 countries with the most content on Netflix

select 
unnest(string_to_array(country, ',')) as new_country,
count(show_id) as total_content
from netflix
group by 1
order by 2 desc
limit 5

select 
country,
count(show_id) as total_content
from netflix
group by 1;



select
   unnest(string_to_array(country, ',')) as new_country -- used to split string present in same line
   from netflix;

-- 5. identify the longest movie?

select * from netflix
where 
  type = 'Movie'
  and
  duration = (select MAX(duration) from netflix)


  --6. Find content added in the last 5 years
  
  select * from netflix
  where
   date_added>= current_date - interval '5 years'
	
   select
   current_date - interval '5 years'
   

  -- 7.Find all the movies/TV shows by director 'Rajiv Chilaka'!

   select * from netflix
   where director like '%Rajiv Chilaka%'


   --8. list all the TV shows with more than 5 seasons
   select * from netflix
   where
   type ='TV Show'
   and
   split_part(duration, ' ',1)::numeric>5

   --select
   --split_part('Apple Banana Cherry',' ',1)

   
   
  -- 9. count the no. of content items in each genre

  select
    unnest(string_to_array(listed_in, ',')) as genre,-- for splitting purpose
	count(show_id) as total_content
from netflix
group by 1;

10. find each year and the average numbers of content release by India on netflix.
return top 5 year with highest avg content release
t
select
   extract(year from to_Date(date_added, 'Month DD, YYY')) as year,
   count(*) as yearly_content,
   Round(
   count(*):: numeric/(select count(*) from netflix where country = 'India')::numeric * 100
   ,2) as avg_content_per_year
 from netflix
 where country = 'India'
 group by 1;

 

-- 11. list all movies that are documentaries

 select * from netflix
 where
  listed_in like '%Documentaries%' -- we cant use operators here like(=,> etc.) because they are not numericals



  --12. find all content without a director

  select * from netflix
  where
  director is null

  -- 13. find how many movies actor 'salman khan' appeared in last 10 years!
  select * from netflix
  where
   casts ilike '%Salman Khan%'
   and
   release_year > extract(year from current_date) -10

  
  14. find the top 10 actors who have appeared in the highest number of movies produced in India

 select
 --show_id,
 --casts,
 unnest(String_to_array(casts, ',')) as actors,
 count(*) as total_content
 from netflix
 where country ilike '%India%'
 group by 1
 order by 2 desc

 15.
 categorize the content based on the presence of the keywords 'kill' and 'violence' in the
 description field. label content containng these keywords as 'bad' and all other
 content as 'good'. Count how many items fall into each category
 .
   --ILIKE" used for identify words even in case sensitive (small & captial letters).
  
with new_table
as(

select 
*,
   case
   when description ilike '%kill%' or
      description ilike '%violence%' then 'Bad_Content'
	  else 'Good Content'
    end category
	  from netflix
	  )
select
category,
count(*) as total_content
from new_table
group by 1




