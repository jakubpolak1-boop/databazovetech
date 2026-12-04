SELECT rating_month::DATE, rating_count
FROM dbt_reporting.rpt_ratings_by_month
ORDER BY rating_month; 



SELECT title, avg_rating
FROM dbt_reporting.rpt_movie_ratings
ORDER BY avg_rating DESC, rating_count DESC;



SELECT age_group, rating_count
FROM dbt_reporting.rpt_ratings_by_age_group
ORDER BY rating_count DESC;
