SELECT id, rating FROM bronze.ratings WHERE id = '1';

UPDATE bronze.ratings
SET rating = '6'
WHERE id = '1'; 


UPDATE bronze.ratings
SET rating = '5'
WHERE id = '1'; 


UPDATE bronze.users
SET occupation_id = '5'
WHERE id = '3'; 



SELECT
    s.user_id,
    s.age,
    s.occupation_id,
    o.occupation_name,
    s.zip_code,
    s.dbt_scd_id,
    s.dbt_valid_from,
    s.dbt_valid_to
FROM dbt_history.snap_users s
LEFT JOIN dbt_silver.stg_occupations o
    ON o.occupation_id = s.occupation_id
WHERE s.user_id = 3
ORDER BY s.dbt_valid_from;