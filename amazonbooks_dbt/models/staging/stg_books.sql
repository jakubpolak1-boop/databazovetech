SELECT DISTINCT ON (TRIM(isbn))
    TRIM(isbn) AS isbn,
    TRIM(title) AS title,
    TRIM(author) AS author,
    CASE
        WHEN TRIM(year) ~ '^\d{4}$'
             AND CAST(TRIM(year) AS INT) BETWEEN 1450 AND 2026
        THEN CAST(TRIM(year) AS INT)
        ELSE NULL
    END AS release_year,
    TRIM(publisher) AS publisher
FROM {{ source('bronze', 'books') }}
WHERE isbn IS NOT NULL
  AND TRIM(isbn) <> ''
ORDER BY TRIM(isbn)