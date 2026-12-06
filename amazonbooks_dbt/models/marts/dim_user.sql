SELECT
    u.user_id,
    u.first_name,
    u.last_name,
    u.age,
    u.gender,
    o.occupation_name,
    e.education_name AS education_level
FROM {{ ref('stg_users') }} u
LEFT JOIN {{ ref('stg_occupations') }} o
    ON u.occupation_id = o.occupation_id
LEFT JOIN {{ ref('stg_education_levels') }} e
    ON u.education_id = e.education_id